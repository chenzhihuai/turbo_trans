import { ClassDeclaration, Decorator, ModuleKind, Project,
  PropertyDeclaration, ScriptTarget, SourceFile, SyntaxKind} from 'ts-morph';
import { Logger } from '..';
import { DecoratorConstants } from '../constants';
import { TypeAnalyzer } from './CodeGenerationService';
import { AnalysisResult, PropertyInfo, InheritanceInfo, SerializableOptions } from '../Types';
import SerializationPathUtil from '../utils/SerializationPathUtil';

export class CodeAnalysisService {
  private readonly project: Project
  private readonly typeAnalyzer: TypeAnalyzer

  constructor() {
    // 初始化TypeScript项目，使用标准的编译选项
    this.project = new Project({
      compilerOptions: {
        target: ScriptTarget.ES2021,
        module: ModuleKind.ES2022,
        strict: true
      }
    })
    this.typeAnalyzer = new TypeAnalyzer(this.project)
  }

  analyzeFile(filePath: string): AnalysisResult[] {
    Logger.debug(`开始分析文件: ${filePath}`)

    const sourceFile = this.project.addSourceFileAtPath(filePath)
    const classes = sourceFile.getClasses()
    const results: AnalysisResult[] = []

    for (const cls of classes) {
      const analysisResult = this.analyzeClass(cls)
      if (analysisResult) {
        results.push(analysisResult)
      } else {
        Logger.debug(`${cls.getName()}无@Serializable装饰器，跳过分析`)
      }
    }

    Logger.debug(`文件分析完成: ${filePath}, 发现 ${results.length} 个@Serializable类`)

    return results
  }

  private analyzeClass(cls: ClassDeclaration): AnalysisResult | null {
    const decorators = cls.getDecorators()

    for (const decorator of decorators) {
      if (decorator.getName() === DecoratorConstants.SERIALIZABLE) {
        // 找到@Serializable装饰器，开始分析
        const analysisResult = this.createAnalysisResult(cls)

        // 解析@Serializable注解的参数
        analysisResult.serializableOptions = this.parseSerializableOptions(decorator);

        // 分析类的属性
        this.analyzeClassProperties(cls, analysisResult)

        return analysisResult
      }
    }

    // 没有@Serializable装饰器，跳过
    return null
  }

  private createAnalysisResult(cls: ClassDeclaration): AnalysisResult {
    const className = cls.getNameOrThrow(`Class name is undefined in ${cls.getSourceFile().getFilePath()}`)

    // 分析构造函数
    const constructorParams = this.typeAnalyzer.analyzeConstructorParameters(cls);

    // 分析继承信息
    const inheritanceInfo = this.analyzeInheritanceInfo(cls);

    return {
      className: className,
      requiredNames: [],
      transientNames: [],
      serialNameMap: new Map(),
      sourceFilePathAbs: cls.getSourceFile().getFilePath(),
      properties: [],
      hasConstructor: constructorParams.length > 0,
      constructorParams,
      originalClass: cls, // 保存原始类声明引用
      inheritanceInfo: inheritanceInfo, // 添加继承信息

      isGenericClass(): boolean {
        if (!this.originalClass) {
          return false;
        }
        const typeParameters = this.originalClass.getTypeParameters();
        return typeParameters.length > 0;
      },

      getGenericParameters(): string[] {
        if (!this.originalClass) {
          return [];
        }
        return this.originalClass.getTypeParameters().map(tp => tp.getName());
      }
    }
  }

  private analyzeClassProperties(cls: ClassDeclaration, analysisResult: AnalysisResult): void {
    // 1. 首先分析父类属性（如果有继承）
    if (analysisResult.inheritanceInfo?.isInherited) {
      this.analyzeAndMergeParentProperties(analysisResult);
    }

    // 2. 设置泛型参数上下文
    const genericParams = analysisResult.getGenericParameters();
    this.typeAnalyzer.setGenericParameters(genericParams);

    // 3. 分析当前类的属性
    const props = cls.getProperties()

    // 使用TypeAnalyzer分析当前类的所有属性
    const currentClassProperties = this.typeAnalyzer.analyzeClassProperties(cls);

    // 分析装饰器并更新当前类属性信息
    for (const prop of props) {
      const propertyInfo = currentClassProperties.find(p => p.name === prop.getName());
      if (propertyInfo) {
        // 解析装饰器并更新属性信息
        this.analyzePropertyDecorators(prop, analysisResult, propertyInfo);

        // 添加到结果中
        analysisResult.properties.push(propertyInfo);
      }
    }
  }

  private analyzePropertyDecorators(prop: PropertyDeclaration, analysisResult: AnalysisResult, propertyInfo: PropertyInfo): void {
    const decorators = prop.getDecorators()

    decorators.forEach(decorator => {
      const name = decorator.getName()
      const propName = prop.getName()!

      switch (name) {
        case DecoratorConstants.SERIAL_NAME:
          const serialName = this.parseSerialNameOptions(decorator)
          if (serialName) {
            analysisResult.serialNameMap.set(propName, serialName)
            propertyInfo.serialName = serialName
          }
          break

        case DecoratorConstants.REQUIRED:
          analysisResult.requiredNames.push(propName)
          propertyInfo.isRequired = true
          break

        case DecoratorConstants.TRANSIENT:
          analysisResult.transientNames.push(propName)
          propertyInfo.isTransient = true
          break

        default:
          // 忽略未知装饰器
          break
      }
    })
  }

  private parseSerialNameOptions(decorator: Decorator): string | null {
    try {
      const args = decorator.getArguments()
      if (args.length === 0) {
        return null
      }

      const firstArg = args[0]

      // 处理对象形式：@SerialName({ name: 'xxx' })
      if (firstArg.getKind() === SyntaxKind.ObjectLiteralExpression) {
        const properties = firstArg.asKindOrThrow(SyntaxKind.ObjectLiteralExpression).getProperties()

        for (const prop of properties) {
          if (prop.getKind() === SyntaxKind.PropertyAssignment) {
            const propAssignment = prop.asKindOrThrow(SyntaxKind.PropertyAssignment)
            const name = propAssignment.getName()

            if (name === 'name') {
              const initializer = propAssignment.getInitializer()
              if (initializer && initializer.getKind() === SyntaxKind.StringLiteral) {
                const stringLiteral = initializer.asKindOrThrow(SyntaxKind.StringLiteral)
                return stringLiteral.getLiteralValue()
              }
            }
          }
        }
      }

      return null
    } catch (error) {
      Logger.warn(`解析@SerialName装饰器失败: ${error}`)
      return null
    }
  }

  private parseSerializableOptions(decorator: Decorator): SerializableOptions | undefined {
    const args = decorator.getArguments()
    if (args.length === 0) {
      return undefined
    }

    const firstArg = args[0]

    // 处理对象形式：@Serializable({ generateSendable: true })
    if (firstArg.getKind() === SyntaxKind.ObjectLiteralExpression) {
      const options: SerializableOptions = {}
      const properties = firstArg.asKindOrThrow(SyntaxKind.ObjectLiteralExpression).getProperties()

      for (const prop of properties) {
        if (prop.getKind() === SyntaxKind.PropertyAssignment) {
          const propAssignment = prop.asKindOrThrow(SyntaxKind.PropertyAssignment)
          const propertyName = propAssignment.getName()
          const initializer = propAssignment.getInitializer()

          if (propertyName === 'generateSendable' && initializer) {
            if (initializer.getKind() === SyntaxKind.TrueKeyword) {
              options.generateSendable = true
            } else if (initializer.getKind() === SyntaxKind.FalseKeyword) {
              options.generateSendable = false
            }
          } else if (propertyName === 'with' && initializer) {
            // 处理 with 参数，存储完整的表达式文本
            options.with = initializer.getText();
          }
        }
      }

      return Object.keys(options).length > 0 ? options : undefined
    }

    return undefined
  }

  private analyzeInheritanceInfo(cls: ClassDeclaration): InheritanceInfo {
    const baseClass = cls.getExtends();

    if (!baseClass) {
      return {
        isInherited: false
      };
    }

    const baseClassFullText = baseClass.getText(); // 可能包含泛型参数，如 "ChildWithAdditionalGenericParameter<Person>"
    
    // 提取不带泛型参数的基类名称
    const baseClassName = this.extractBaseClassName(baseClassFullText);
    const currentSourceFile = cls.getSourceFile();

    // 三步走查找父类源文件路径
    let baseClassSourceFile: string | undefined;

    // 步骤1: 在当前文件中查找父类定义
    baseClassSourceFile = this.findBaseClassInCurrentFile(baseClassName, currentSourceFile);

    if (!baseClassSourceFile) {
      // 步骤2: 根据导入语句查找本模块内的父类定义
      baseClassSourceFile = this.findBaseClassInImports(baseClassName, currentSourceFile);
    }

    if (!baseClassSourceFile) {
      // 步骤3: 查找oh_modules中的跨模块父类定义
      // TODO: 实现跨模块父类查找逻辑
      Logger.warn(`跨模块父类查找暂未实现: ${baseClassName}`);
    }

    return {
      baseClassName,
      baseClassSourceFile,
      isInherited: true,
      inheritanceChain: [baseClassName]
    };
  }

  /**
   * 从泛型类型文本中提取基础类名
   * 例如: "ChildWithAdditionalGenericParameter<Person>" => "ChildWithAdditionalGenericParameter"
   */
  private extractBaseClassName(baseClassText: string): string {
    const genericStart = baseClassText.indexOf('<');
    if (genericStart !== -1) {
      return baseClassText.substring(0, genericStart);
    }
    return baseClassText;
  }

  /**
   * 步骤1: 在当前文件中查找父类定义
   */
  private findBaseClassInCurrentFile(baseClassName: string, sourceFile: SourceFile): string | undefined {
    const classes = sourceFile.getClasses();
    for (const classDecl of classes) {
      if (classDecl.getName() === baseClassName) {
        return sourceFile.getFilePath();
      }
    }
    return undefined;
  }

  /**
   * 步骤2: 根据导入语句查找本模块内的父类定义
   */
  private findBaseClassInImports(baseClassName: string, sourceFile: SourceFile): string | undefined {
    const imports = sourceFile.getImportDeclarations();
    
    for (const importDecl of imports) {
      const namedImports = importDecl.getNamedImports();
      
      // 检查是否在命名导入中找到了父类
      for (const namedImport of namedImports) {
        const importName = namedImport.getName();
        if (importName === baseClassName) {
          // 找到了导入的父类，现在需要解析文件路径
          const moduleSpecifier = importDecl.getModuleSpecifierValue();
          const resolvedPath = this.resolveImportPathForBaseClass(moduleSpecifier, sourceFile);
          
          if (resolvedPath && SerializationPathUtil.exist(resolvedPath)) {
            // 验证目标文件中确实存在该父类
            if (this.verifyBaseClassInFile(resolvedPath, baseClassName)) {
              return resolvedPath;
            }
          }
        }
      }
    }
    
    return undefined;
  }

  /**
   * 解析导入路径为绝对路径（用于父类查找）
   */
  private resolveImportPathForBaseClass(moduleSpecifier: string, sourceFile: SourceFile): string | null {
    const currentFilePath = sourceFile.getFilePath();
    const currentDir = SerializationPathUtil.dirname(currentFilePath);
    
    // 处理相对路径导入
    if (moduleSpecifier.startsWith('./') || moduleSpecifier.startsWith('../')) {
      const resolvedPath = SerializationPathUtil.pathResolve(currentDir, moduleSpecifier);
      
      // 尝试不同的文件扩展名
      const extensions = ['.ets', '.d.ets'];
      for (const ext of extensions) {
        const fullPath = resolvedPath + ext;
        if (SerializationPathUtil.exist(fullPath)) {
          return fullPath;
        }
      }
      
      // 尝试index文件
      for (const ext of extensions) {
        const indexPath = SerializationPathUtil.join(resolvedPath, 'index' + ext);
        if (SerializationPathUtil.exist(indexPath)) {
          return indexPath;
        }
      }
    }
    
    return null;
  }

  /**
   * 验证指定文件中是否存在指定的父类定义
   */
  private verifyBaseClassInFile(filePath: string, baseClassName: string): boolean {
    // 使用现有Project加载文件
    let sourceFile: SourceFile;

    const existingFile = this.project.getSourceFile(filePath);
    if (existingFile) {
      sourceFile = existingFile;
    } else {
      sourceFile = this.project.addSourceFileAtPath(filePath);
    }

    // 查找类定义
    const classes = sourceFile.getClasses();
    for (const classDecl of classes) {
      if (classDecl.getName() === baseClassName) {
        return true;
      }
    }

    return false;
  }

  /**
   * 分析并合并父类属性到当前类的属性列表中 - 递归处理整个继承链
   */
  private analyzeAndMergeParentProperties(analysisResult: AnalysisResult): void {
    const allParentProperties: PropertyInfo[] = [];
    
    // 递归收集整个继承链的属性，传递当前类用于泛型解析
    this.collectParentPropertiesRecursively(
      analysisResult.inheritanceInfo!.baseClassName!,
      analysisResult.inheritanceInfo!.baseClassSourceFile!,
      allParentProperties,
      analysisResult.originalClass // 传递当前类用于泛型解析
    );
    
    if (allParentProperties.length > 0) {
      Logger.debug(`收集到 ${allParentProperties.length} 个继承链属性: ${allParentProperties.map(p => p.name).join(', ')}`);
      
      // 将所有父类属性添加到当前类属性列表的开头（保持继承顺序：Root -> Parent -> Child -> Current）
      analysisResult.properties.unshift(...allParentProperties);
    }
  }

  /**
   * 递归收集继承链中的所有父类属性
   * @param baseClassName 父类名称
   * @param baseClassSourceFile 父类文件路径
   * @param collectedProperties 收集到的属性数组（按继承顺序）
   * @param childClass 子类声明（用于泛型参数解析）
   */
  private collectParentPropertiesRecursively(
    baseClassName: string,
    baseClassSourceFile: string, 
    collectedProperties: PropertyInfo[],
    childClass?: ClassDeclaration
  ): void {
    if (!baseClassName || !baseClassSourceFile) {
      return;
    }

    try {
      // 加载父类文件
      let parentSourceFile: SourceFile;
      const existingFile = this.project.getSourceFile(baseClassSourceFile);
      if (existingFile) {
        parentSourceFile = existingFile;
      } else {
        parentSourceFile = this.project.addSourceFileAtPath(baseClassSourceFile);
      }

      // 找到父类声明
      const parentClasses = parentSourceFile.getClasses();
      const parentClass = parentClasses.find(cls => cls.getName() === baseClassName);
      
      if (!parentClass) {
        Logger.warn(`未找到父类 ${baseClassName} 在文件 ${baseClassSourceFile}`);
        return;
      }

      // 首先检查这个父类是否还有父类，如果有则先递归处理
      const grandParentInheritanceInfo = this.analyzeInheritanceInfo(parentClass);
      if (grandParentInheritanceInfo.isInherited && 
          grandParentInheritanceInfo.baseClassName && 
          grandParentInheritanceInfo.baseClassSourceFile) {
        
        // 递归处理更高层的父类
        this.collectParentPropertiesRecursively(
          grandParentInheritanceInfo.baseClassName,
          grandParentInheritanceInfo.baseClassSourceFile,
          collectedProperties,
          parentClass
        );
      }

      // 然后分析当前父类的属性
      let parentProperties = this.typeAnalyzer.analyzeClassProperties(parentClass);
      
      // 如果父类是泛型类且有子类提供具体类型参数，需要进行类型替换
      if (childClass && this.isGenericClass(parentClass)) {
        parentProperties = this.resolveGenericPropertiesForChild(parentClass, childClass, parentProperties);
      }
      
      if (parentProperties.length > 0) {
        Logger.debug(`在 ${baseClassName} 中找到 ${parentProperties.length} 个属性: ${parentProperties.map(p => p.name).join(', ')}`);
        
        // 将当前父类的属性添加到收集列表中
        collectedProperties.push(...parentProperties);
      }
    } catch (error) {
      Logger.error(`递归分析父类属性失败: ${baseClassName} in ${baseClassSourceFile}`, error);
    }
  }

  /**
   * 检查类是否为泛型类
   */
  private isGenericClass(cls: ClassDeclaration): boolean {
    return cls.getTypeParameters().length > 0;
  }

  /**
   * 为子类解析父类的泛型属性类型
   * 例如: ChildWithAdditionalGenericParameter<T> 的属性 childProperty: T
   * 在 GrandchildThatRemovedGenericParameter extends ChildWithAdditionalGenericParameter<Person> 中
   * 应该解析为 childProperty: Person
   */
  private resolveGenericPropertiesForChild(
    parentClass: ClassDeclaration, 
    childClass: ClassDeclaration, 
    parentProperties: PropertyInfo[]
  ): PropertyInfo[] {
    try {
      // 获取父类的泛型参数列表
      const parentTypeParams = parentClass.getTypeParameters().map(tp => tp.getName());
      
      if (parentTypeParams.length === 0) {
        return parentProperties; // 父类不是泛型类，直接返回
      }

      // 获取子类继承时提供的具体类型参数
      const extendsClause = childClass.getExtends();
      if (!extendsClause) {
        return parentProperties;
      }

      const extendsText = extendsClause.getText();
      const genericArguments = this.extractGenericArguments(extendsText);
      
      if (genericArguments.length !== parentTypeParams.length) {
        Logger.warn(`泛型参数数量不匹配: ${parentTypeParams.length} vs ${genericArguments.length}`);
        return parentProperties;
      }

      // 创建类型参数映射
      const typeParamMap = new Map<string, string>();
      for (let i = 0; i < parentTypeParams.length; i++) {
        typeParamMap.set(parentTypeParams[i], genericArguments[i]);
      }

      // 替换属性类型中的泛型参数
      return parentProperties.map(property => {
        const resolvedProperty = { ...property };
        
        // 替换类型文本中的泛型参数
        let resolvedTypeText = property.tsTypeText;
        for (const [genericParam, concreteType] of typeParamMap) {
          resolvedTypeText = resolvedTypeText.replace(new RegExp(`\\b${genericParam}\\b`, 'g'), concreteType);
        }
        
        if (resolvedTypeText !== property.tsTypeText) {
          resolvedProperty.tsTypeText = resolvedTypeText;
          // 重新分析属性类型
          resolvedProperty.kind = this.typeAnalyzer.analyzeTypeText(resolvedTypeText, childClass.getSourceFile());
          
          Logger.debug(`泛型类型替换: ${property.name}: ${property.tsTypeText} -> ${resolvedTypeText}`);
        }
        
        return resolvedProperty;
      });

    } catch (error) {
      Logger.error(`解析泛型属性类型失败`, error);
      return parentProperties;
    }
  }

  /**
   * 从泛型类型表达式中提取类型参数
   * 例如: "ChildWithAdditionalGenericParameter<Person>" -> ["Person"]
   */
  private extractGenericArguments(genericExpression: string): string[] {
    const genericStart = genericExpression.indexOf('<');
    const genericEnd = genericExpression.lastIndexOf('>');
    
    if (genericStart === -1 || genericEnd === -1 || genericEnd <= genericStart) {
      return [];
    }
    
    const argumentsText = genericExpression.substring(genericStart + 1, genericEnd);
    
    // 简单的参数分割（不处理嵌套泛型）
    return argumentsText.split(',').map(arg => arg.trim()).filter(arg => arg.length > 0);
  }

  dispose(): void {
    Logger.debug('开始清理 CodeAnalysisService 资源')

    // 清理项目资源
    const sourceFiles = this.project.getSourceFiles()
    sourceFiles.forEach(sourceFile => {
      this.project.removeSourceFile(sourceFile)
    })

    Logger.debug(`已清理 ${sourceFiles.length} 个源文件资源`)
  }
}

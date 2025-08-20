import { Project, QuoteKind } from 'ts-morph'
import { EnhancedAnalysisResult, EnhancedPropertyInfo, PropertyKind } from '../type'
import { AbstractTask, ITargetContext, Logger } from '../../framework'
import { TaskConstants } from '../constants/TaskConstants'
import { SerializableMethodGenerator } from '../generators/SerializableMethodGenerator'
import { SendableClassGenerator } from '../generators/SendableClassGenerator'
import { ImportManager } from '../utils/ImportManager'
import { TypeMappingUtils } from '../utils/TypeMappingUtils'

import fs from 'fs'
import path from 'path'

export class CodeGenerationTask extends AbstractTask {
  readonly taskName: string = TaskConstants.CODE_GENERATION_TASK
  readonly dependencies: string[] = [TaskConstants.CODE_ANALYSIS_TASK]
  readonly postDependencies: string[] = [TaskConstants.PRE_BUILD_TASK]
  
  private readonly serializableMethodGenerator = new SerializableMethodGenerator()
  private readonly sendableClassGenerator = new SendableClassGenerator()

  run(context: ITargetContext): void {
    const analysisResults = context.getTaskData<Map<string, EnhancedAnalysisResult>>('analysisResults')
    if (!analysisResults || analysisResults.size === 0) {
      Logger.info('No analysis results found, skip code generation')
      return
    }

    // 创建一个独立的 ts-morph Project 用于生成
    const project = new Project()
    project.manipulationSettings.set({ quoteKind: QuoteKind.Single })

    // 按源文件分组，保持输出与源文件一一对应
    const bySource = new Map<string, EnhancedAnalysisResult[]>()
    for (const [, result] of analysisResults) {
      const arr = bySource.get(result.sourceFilePathAbs) ?? []
      arr.push(result)
      bySource.set(result.sourceFilePathAbs, arr)
    }

    for (const [sourceAbs, results] of bySource) {
      this.generateForSourceFile(project, sourceAbs, results, context)
    }

    // 保存所有生成文件
    project.saveSync()
    Logger.info(`已生成 ${bySource.size} 个序列化器文件`)
  }

  private ensureDirExists(dirPath: string) {
    if (!fs.existsSync(dirPath)) {
      fs.mkdirSync(dirPath, { recursive: true })
    }
  }

  private generateForSourceFile(project: Project, sourceFileAbs: string, results: EnhancedAnalysisResult[], context: ITargetContext): void {
    // 输出文件路径与源文件完全一致（仅根目录替换为 src/generated）
    const outAbsPath = context.mapToGeneratedPath(sourceFileAbs)
    const dirAbs = path.dirname(outAbsPath)
    this.ensureDirExists(dirAbs)

    const sf = project.createSourceFile(outAbsPath, '', { overwrite: true })

    // 使用 ImportManager 智能管理导入
    const importManager = new ImportManager()
    
    // 检查是否有泛型类需要特殊导入
    const hasGenericClass = results.some(result => this.isGenericClass(result))
    if (hasGenericClass) {
      importManager.addGenericImports()
    }
    
    importManager.addImportsToSourceFile(sf, results, context)

    // 首先生成去除注解的原始类定义
    for (const result of results) {
      this.generateClassDefinition(sf, result)
    }

    // 生成 Sendable 类（如果需要）
    for (const result of results) {
      if (this.shouldGenerateSendableClass(result)) {
        this.generateSendableClass(sf, result)
      }
    }

    // 最后为每个类生成序列化器
    for (const result of results) {
      this.generateSerializerForClass(sf, result, context)
    }
  }

  /**
   * 生成去除注解的原始类定义
   */
  private generateClassDefinition(sf: any, result: EnhancedAnalysisResult): void {
    const className = result.classNames
    Logger.info(`正在生成类定义：${className}`)
    
    const classCode = this.buildClassDefinition(result)
    sf.insertText(sf.getFullText().length, '\n' + classCode + '\n')
  }

  /**
   * 构建去除注解的类定义代码
   */
  private buildClassDefinition(result: EnhancedAnalysisResult): string {
    const className = result.classNames
    const properties = result.properties

    // 检查是否是泛型类并提取泛型参数
    const isGenericClass = this.isGenericClass(result)
    const genericParams = isGenericClass ? this.extractGenericParameters(properties) : []
    const genericParamString = genericParams.length > 0 ? `<${genericParams.join(', ')}>` : ''

    // 构建属性声明（去除注解，@Transient字段保留但需要默认值）
    const propertyDeclarations = properties.map(prop => {
        let declaration = `  ${prop.name}: ${prop.tsTypeText}`
        
        // 如果有默认值，添加默认值
        if (prop.hasDefaultValue && prop.defaultValue !== undefined) {
          declaration += ` = ${prop.defaultValue}`
        } else if (prop.isTransient) {
          // @Transient 字段必须有默认值
          declaration += ` = ${this.getDefaultValueForType(prop.tsTypeText)}`
        }
        
        return declaration + ';'
      }).join('\n')

    // 构建构造函数（如果原始类有构造函数）
    let constructorCode = ''
    if (result.hasConstructor && result.constructorParams && result.constructorParams.length > 0) {
      const params = result.constructorParams.map(param => 
        `${param.name}: ${param.type}`
      ).join(', ')
      
      const assignments = result.constructorParams.map(param => 
        `    this.${param.name} = ${param.name};`
      ).join('\n')

      constructorCode = `

  constructor(${params}) {
${assignments}
  }`
    }

    // 生成 IHMSerializable 接口方法
    const serializableMethods = this.serializableMethodGenerator.generateAllMethods(result);

    return `/**
 * AUTO-GENERATED CLASS DEFINITION - DO NOT MODIFY MANUALLY.
 * 原始类的去注解版本，用于序列化器类型引用
 */
export class ${className}${genericParamString} implements IHMSerializable {
${propertyDeclarations}${constructorCode}${serializableMethods}
}`
  }

  /**
   * 判断是否应该生成 Sendable 类
   */
  private shouldGenerateSendableClass(result: EnhancedAnalysisResult): boolean {
    const hasGenerateSendableOption = result.serializableOptions?.generateSendable === true;
    const canGenerate = this.sendableClassGenerator.canGenerateSendableClass(result);
    
    if (hasGenerateSendableOption && !canGenerate) {
      const incompatibleProps = this.sendableClassGenerator.getIncompatibleProperties(result.properties);
      Logger.warn(
        `类 ${result.classNames} 标记了 generateSendable: true，但包含不兼容的属性类型: ${
          incompatibleProps.map(p => `${p.name}(${p.kind})`).join(', ')
        }`
      );
    }
    
    return hasGenerateSendableOption && canGenerate;
  }

  /**
   * 生成 Sendable 类
   */
  private generateSendableClass(sf: any, result: EnhancedAnalysisResult): void {
    const className = result.classNames;
    Logger.info(`正在为类 ${className} 生成 Sendable 版本`);
    
    const sendableClassCode = this.sendableClassGenerator.generateSendableClass(result);
    sf.insertText(sf.getFullText().length, '\n' + sendableClassCode + '\n');
  }

  /**
   * 为指定类生成序列化器
   */
  private generateSerializerForClass(sf: any, result: EnhancedAnalysisResult, context: ITargetContext): void {
    const className = result.classNames
    const effectiveProps = result.properties.filter(p => !p.isTransient)

    Logger.info(`正在为类 ${className} 生成序列化器`)
    
    // 调试：打印属性类型信息
    effectiveProps.forEach((prop, index) => {
      Logger.debug(`属性 ${index}: ${prop.name} (${prop.tsTypeText}) -> kind: ${prop.kind}`)
    })

    // 检查是否是泛型类
    const isGenericClass = this.isGenericClass(result)
    
    if (isGenericClass) {
      // 泛型类需要生成 SerializerFactory
      const factoryCode = this.buildSerializerFactory(className, effectiveProps, result, context)
      sf.insertText(sf.getFullText().length, '\n' + factoryCode + '\n')
    } else {
      // 普通类生成简单的 Serializer
      const serializerClassName = `${className}Serializer`
      const serializerCode = this.buildSerializerClass(className, serializerClassName, effectiveProps, result, context)
      sf.insertText(sf.getFullText().length, '\n' + serializerCode + '\n')
    }
  }

  /**
   * 构建完整的序列化器类代码
   */
  private buildSerializerClass(
    className: string, 
    serializerClassName: string, 
    properties: EnhancedPropertyInfo[], 
    result: EnhancedAnalysisResult,
    context: ITargetContext
  ): string {
    const classPath = this.generateClassPath(result.sourceFilePathAbs, className, context)
    const complexSerializerFields = this.generateComplexSerializerFields(properties)
    const defaultValueFields = this.generateDefaultValueFields(properties)
    const serializeLogic = this.generateAdvancedSerializeElements(properties)
    const deserializeLogic = this.generateAdvancedDeserializeLogic(className, properties, result)
    
    return `/**
 * AUTO-GENERATED CONTENT - DO NOT MODIFY MANUALLY.
 */
export class ${serializerClassName} extends Serializer<${className}> {
  static readonly INSTANCE = new ${serializerClassName}();${complexSerializerFields}
  readonly serialDescriptor: SerialDescriptor = buildClassSerialDescriptor(
    '${classPath}',
    builder => {
${this.generateDescriptorElements(properties)}
    }
  );${defaultValueFields}

  private constructor() {
    super();
  }

  serialize(encoder: Encoder, value: ${className}): void {
    encoder.encodeStructure(this.serialDescriptor, compositeEncoder => {
${serializeLogic}
    });
  }

  deserialize(decoder: Decoder): ${className} {
    return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
${deserializeLogic}
    });
  }
}

/**
 * AUTO-GENERATED CONTENT - DO NOT MODIFY MANUALLY.
 */
registerAutoGeneratedSerializerEntry(${className}, ${serializerClassName}.INSTANCE);`
  }

  /**
   * 生成复杂类型序列化器字段
   */
  private generateComplexSerializerFields(properties: EnhancedPropertyInfo[]): string {
    const complexProps = properties.filter(prop => 
      prop.kind === PropertyKind.ARRAY || prop.kind === PropertyKind.MAP
    );
    
    if (complexProps.length === 0) {
      return '';
    }
    
    const fields = complexProps.map(prop => {
      const fieldName = `${prop.name}Serializer`;
      const serializerExpression = this.generateComplexSerializerExpression(prop);
      return `  private readonly ${fieldName} = ${serializerExpression};`;
    }).join('\n');
    
    return '\n' + fields;
  }

  /**
   * 生成复杂类型序列化器表达式
   */
  private generateComplexSerializerExpression(prop: EnhancedPropertyInfo): string {
    if (prop.kind === PropertyKind.ARRAY) {
      const elementType = TypeMappingUtils.extractBaseTypeName(prop.tsTypeText);
      const elementSerializer = this.getElementSerializerExpression(elementType);
      return `new ArraySerializer(${elementSerializer})`;
    }
    
    if (prop.kind === PropertyKind.MAP) {
      const typeParams = TypeMappingUtils.extractGenericTypeParameters(prop.tsTypeText);
      if (typeParams.length >= 2) {
        const keySerializer = this.getElementSerializerExpression(typeParams[0]);
        const valueSerializer = this.getElementSerializerExpression(typeParams[1]);
        return `new MapSerializer(${keySerializer}, ${valueSerializer})`;
      }
    }
    
    return 'StringSerializer.INSTANCE';
  }

  /**
   * 获取元素序列化器表达式
   */
  private getElementSerializerExpression(typeName: string): string {
    const cleanType = typeName.trim().toLowerCase();
    
    switch (cleanType) {
      case 'string': return 'StringSerializer.INSTANCE';
      case 'number': return 'NumberSerializer.INSTANCE';
      case 'boolean': return 'BooleanSerializer.INSTANCE';
      case 'bigint': return 'BigintSerializer.INSTANCE';
      default:
        // 自定义类型
        return TypeMappingUtils.generateSerializerInstance(typeName);
    }
  }

  /**
   * 生成SerialDescriptor的element声明
   */
  private generateDescriptorElements(properties: EnhancedPropertyInfo[]): string {
    return properties.map(prop => {
      const elementName = prop.serialName || prop.name
      const descriptorExpression = this.generateDescriptorExpression(prop)
      return `      builder.element({ elementName: '${elementName}', descriptor: ${descriptorExpression} });`
    }).join('\n')
  }

  /**
   * 生成描述符表达式
   */
  private generateDescriptorExpression(prop: EnhancedPropertyInfo): string {
    if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
      const serializerType = this.getSerializerForType(prop.kind)
      return `${serializerType}.INSTANCE.serialDescriptor`
    }
    
    // 复杂类型需要根据实际情况生成
    if (prop.kind === PropertyKind.OBJECT) {
      const baseType = TypeMappingUtils.extractBaseTypeName(prop.tsTypeText)
      const serializerName = TypeMappingUtils.generateSerializerInstance(baseType)
      return `${serializerName}.serialDescriptor`
    }
    
    if (prop.kind === PropertyKind.ARRAY) {
      // 数组类型处理
      return `this.${prop.name}Serializer.serialDescriptor`
    }
    
    if (prop.kind === PropertyKind.MAP) {
      // Map类型处理
      return `this.${prop.name}Serializer.serialDescriptor`
    }
    
    // 默认处理
    Logger.warn(`未处理的复杂类型：${prop.tsTypeText}`)
    return `StringSerializer.INSTANCE.serialDescriptor`
  }

  /**
   * 生成serialize方法中的encodeElement调用
   */
  private generateSerializeElements(properties: EnhancedPropertyInfo[]): string {
    return properties.map((prop, index) => {
      const encodeMethod = this.getEncodeMethod(prop.kind)
      return `      compositeEncoder.${encodeMethod}(this.serialDescriptor, ${index}, value.${prop.name});`
    }).join('\n')
  }

  /**
   * 根据属性类型获取对应的序列化器类名
   */
  private getSerializerForType(kind: PropertyKind): string {
    return TypeMappingUtils.getSerializerForType(kind)
  }

  /**
   * 根据属性类型获取对应的编码方法名
   */
  private getEncodeMethod(kind: PropertyKind): string {
    return TypeMappingUtils.getEncodeMethod(kind)
  }

  /**
   * 生成类路径标识符（包含模块名避免冲突）
   */
  private generateClassPath(sourceFileAbs: string, className: string, context: ITargetContext): string {
    // 获取模块名
    const moduleName = context.context.node.getNodeName().toLowerCase()
    
    // 提取相对于项目的路径
    const relativePath = sourceFileAbs.replace(/.*\/src\/main\//, '')
    const pathWithoutExt = relativePath.replace(/\.[^.]+$/, '')
    
    // 格式: 'modulename/ets/models/SimpleObjectExample/Person/Person.class'
    return `${moduleName}/${pathWithoutExt}/${className}/${className}.class`
  }

  /**
   * 根据TypeScript类型获取默认值
   */
  private getDefaultValueForType(tsTypeText: string): string {
    return TypeMappingUtils.getDefaultValueForType(tsTypeText)
  }

  /**
   * 检查是否是泛型类
   */
  private isGenericClass(result: EnhancedAnalysisResult): boolean {
    // 检查类名或属性中是否包含泛型参数
    return result.properties.some(prop => 
      /\b[A-Z]\b/.test(prop.tsTypeText) // 单个大写字母通常是泛型参数
    ) || result.classNames.includes('<')
  }

  /**
   * 构建SerializerFactory类代码
   */
  private buildSerializerFactory(
    className: string,
    properties: EnhancedPropertyInfo[], 
    result: EnhancedAnalysisResult,
    context: ITargetContext
  ): string {
    const factoryClassName = `${className}SerializerFactory`
    const serializerClassName = `${className}Serializer`
    
    // 识别泛型参数
    const genericParams = this.extractGenericParameters(properties)
    const genericParamCount = genericParams.length
    
    const classPath = this.generateClassPath(result.sourceFilePathAbs, className, context)
    
    // 生成泛型序列化器类
    const genericSerializerCode = this.buildGenericSerializerClass(className, serializerClassName, properties, result, context)
    
    // 生成工厂类
    const factoryCode = `/**
 * AUTO-GENERATED CONTENT - DO NOT MODIFY MANUALLY.
 */
${genericSerializerCode}

/**
 * AUTO-GENERATED CONTENT - DO NOT MODIFY MANUALLY.
 */
export class ${factoryClassName} extends SerializerFactory<${className}<ESObject, ESObject>> {
  private static readonly REQUIRED_SERIALIZERS = ${genericParamCount};

  getSerializer(...genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<${className}<ESObject, ESObject>> {
    this.validateSerializers(genericArgumentsSerializers);
    const result: Serializer<${className}<ESObject, ESObject>> =
      new ${serializerClassName}<ESObject, ESObject>(${this.generateSerializerConstructorArgs(genericParamCount)});
    return result;
  }

  private validateSerializers(genericArgumentsSerializers: Serializer<ESObject>[]): void {
    if (genericArgumentsSerializers.length < ${factoryClassName}.REQUIRED_SERIALIZERS) {
      throw new SerializationError(
        SerializationErrorCodes.TYPE_INFO_INCOMPLETE,
        \`\${${serializerClassName}.name} requires \${${factoryClassName}.REQUIRED_SERIALIZERS} serializer parameter(s) but got \${genericArgumentsSerializers.length}.\`
      );
    }
  }
}

/**
 * AUTO-GENERATED CONTENT - DO NOT MODIFY MANUALLY.
 */
registerAutoGeneratedSerializerEntry(${className}, new ${factoryClassName}());`

    return factoryCode
  }

  /**
   * 构建泛型序列化器类代码
   */
  private buildGenericSerializerClass(
    className: string,
    serializerClassName: string,
    properties: EnhancedPropertyInfo[], 
    result: EnhancedAnalysisResult,
    context: ITargetContext
  ): string {
    const classPath = this.generateClassPath(result.sourceFilePathAbs, className, context)
    const genericParams = this.extractGenericParameters(properties)
    const genericParamString = genericParams.length > 0 ? `<${genericParams.join(', ')}>` : ''
    
    // 生成序列化器字段
    const serializerFields = this.generateGenericSerializerFields(properties)
    const constructorParams = this.generateGenericConstructorParams(properties)
    const constructorAssignments = this.generateGenericConstructorAssignments(properties)
    
    const serializeLogic = this.generateGenericSerializeElements(properties)
    const deserializeLogic = this.generateGenericDeserializeLogic(className, properties, result)
    
    return `export class ${serializerClassName}${genericParamString} extends Serializer<${className}${genericParamString}> {${serializerFields}
  readonly serialDescriptor: SerialDescriptor;

  constructor(${constructorParams}) {
    super();${constructorAssignments}
    this.serialDescriptor = buildClassSerialDescriptor(
      '${classPath}',
      builder => {
${this.generateGenericDescriptorElements(properties)}
      }
    );
  }

  serialize(encoder: Encoder, value: ${className}${genericParamString}): void {
    encoder.encodeStructure(this.serialDescriptor, compositeEncoder => {
${serializeLogic}
    });
  }

  deserialize(decoder: Decoder): ${className}${genericParamString} {
    return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
${deserializeLogic}
    });
  }
}`
  }

  /**
   * 提取泛型参数
   */
  private extractGenericParameters(properties: EnhancedPropertyInfo[]): string[] {
    const genericParams = new Set<string>()
    
    properties.forEach(prop => {
      const matches = prop.tsTypeText.match(/\b[A-Z]\b/g)
      if (matches) {
        matches.forEach(param => {
          // 只添加单个大写字母（泛型参数）
          if (param.length === 1) {
            genericParams.add(param)
          }
        })
      }
    })
    
    return Array.from(genericParams).sort()
  }

  /**
   * 生成泛型序列化器字段
   */
  private generateGenericSerializerFields(properties: EnhancedPropertyInfo[]): string {
    const fields: string[] = []
    
    properties.forEach(prop => {
      if (prop.kind === PropertyKind.OBJECT && /\b[A-Z]\b/.test(prop.tsTypeText)) {
        // 泛型对象类型
        const paramName = prop.tsTypeText.trim()
        if (paramName.length === 1 && /[A-Z]/.test(paramName)) {
          fields.push(`  private readonly ${prop.name}Serializer: Serializer<${paramName}>;`)
        }
      } else if (prop.kind === PropertyKind.ARRAY) {
        // 泛型数组类型
        const elementType = TypeMappingUtils.extractBaseTypeName(prop.tsTypeText)
        if (elementType.length === 1 && /[A-Z]/.test(elementType)) {
          fields.push(`  private readonly ${prop.name}Serializer: Serializer<${prop.tsTypeText}>;`)
        } else {
          fields.push(`  private readonly ${prop.name}Serializer: Serializer<${prop.tsTypeText}>;`)
        }
      } else if (prop.kind === PropertyKind.MAP) {
        fields.push(`  private readonly ${prop.name}Serializer: Serializer<${prop.tsTypeText}>;`)
      }
    })
    
    return fields.length > 0 ? '\n' + fields.join('\n') : ''
  }

  /**
   * 生成泛型构造函数参数
   */
  private generateGenericConstructorParams(properties: EnhancedPropertyInfo[]): string {
    const params: string[] = []
    const genericParams = this.extractGenericParameters(properties)
    
    genericParams.forEach((param, index) => {
      params.push(`${param.toLowerCase()}Serializer: Serializer<${param}>`)
    })
    
    return params.join(', ')
  }

  /**
   * 生成泛型构造函数赋值
   */
  private generateGenericConstructorAssignments(properties: EnhancedPropertyInfo[]): string {
    const assignments: string[] = []
    const genericParams = this.extractGenericParameters(properties)
    
    properties.forEach(prop => {
      if (prop.kind === PropertyKind.OBJECT && /\b[A-Z]\b/.test(prop.tsTypeText)) {
        // 泛型对象类型
        const paramName = prop.tsTypeText.trim()
        if (paramName.length === 1 && /[A-Z]/.test(paramName)) {
          assignments.push(`    this.${prop.name}Serializer = ${paramName.toLowerCase()}Serializer;`)
        }
      } else if (prop.kind === PropertyKind.ARRAY) {
        const elementType = TypeMappingUtils.extractBaseTypeName(prop.tsTypeText)
        if (elementType.length === 1 && /[A-Z]/.test(elementType)) {
          assignments.push(`    this.${prop.name}Serializer = new ArraySerializer<${elementType}>(${elementType.toLowerCase()}Serializer);`)
        } else {
          // 非泛型数组
          const elementSerializer = this.getElementSerializerExpression(elementType)
          assignments.push(`    this.${prop.name}Serializer = new ArraySerializer(${elementSerializer});`)
        }
      } else if (prop.kind === PropertyKind.MAP) {
        const typeParams = TypeMappingUtils.extractGenericTypeParameters(prop.tsTypeText)
        if (typeParams.length >= 2) {
          const keySerializer = this.getElementSerializerExpression(typeParams[0])
          const valueSerializer = this.getElementSerializerExpression(typeParams[1])
          assignments.push(`    this.${prop.name}Serializer = new MapSerializer(${keySerializer}, ${valueSerializer});`)
        }
      }
    })
    
    return assignments.length > 0 ? '\n' + assignments.join('\n') : ''
  }

  /**
   * 生成泛型描述符元素
   */
  private generateGenericDescriptorElements(properties: EnhancedPropertyInfo[]): string {
    return properties.map(prop => {
      const elementName = prop.serialName || prop.name
      let descriptorExpression: string
      
      if (prop.kind === PropertyKind.OBJECT && /\b[A-Z]\b/.test(prop.tsTypeText)) {
        // 泛型对象
        descriptorExpression = `this.${prop.name}Serializer.serialDescriptor`
      } else if (prop.kind === PropertyKind.ARRAY || prop.kind === PropertyKind.MAP) {
        descriptorExpression = `this.${prop.name}Serializer.serialDescriptor`
      } else {
        descriptorExpression = this.generateDescriptorExpression(prop)
      }
      
      return `        builder.element({ elementName: '${elementName}', descriptor: ${descriptorExpression} });`
    }).join('\n')
  }

  /**
   * 生成泛型序列化逻辑
   */
  private generateGenericSerializeElements(properties: EnhancedPropertyInfo[]): string {
    return properties.map((prop, index) => {
      if (prop.kind === PropertyKind.OBJECT && /\b[A-Z]\b/.test(prop.tsTypeText)) {
        // 泛型对象
        return `      compositeEncoder.encodeSerializableElement(this.serialDescriptor, ${index}, this.${prop.name}Serializer, value.${prop.name});`
      } else if (prop.kind === PropertyKind.ARRAY || prop.kind === PropertyKind.MAP) {
        return `      compositeEncoder.encodeSerializableElement(this.serialDescriptor, ${index}, this.${prop.name}Serializer, value.${prop.name});`
      } else {
        // 普通类型
        const encodeMethod = this.getEncodeMethod(prop.kind)
        return `      compositeEncoder.${encodeMethod}(this.serialDescriptor, ${index}, value.${prop.name});`
      }
    }).join('\n')
  }

  /**
   * 生成泛型反序列化逻辑
   */
  private generateGenericDeserializeLogic(
    className: string,
    properties: EnhancedPropertyInfo[], 
    result: EnhancedAnalysisResult
  ): string {
    const decodeStatements = properties.map((prop, index) => {
      if (prop.kind === PropertyKind.OBJECT && /\b[A-Z]\b/.test(prop.tsTypeText)) {
        // 泛型对象
        return `        compositeDecoder.decodeSerializableElement(this.serialDescriptor, ${index}, this.${prop.name}Serializer)`
      } else if (prop.kind === PropertyKind.ARRAY || prop.kind === PropertyKind.MAP) {
        return `        compositeDecoder.decodeSerializableElement(this.serialDescriptor, ${index}, this.${prop.name}Serializer)`
      } else {
        // 普通类型
        const decodeMethod = this.getDecodeMethod(prop.kind)
        return `        compositeDecoder.${decodeMethod}(this.serialDescriptor, ${index})`
      }
    }).join(',\n')

    const genericParams = this.extractGenericParameters(properties)
    const genericParamString = genericParams.length > 0 ? `<${genericParams.join(', ')}>` : ''

    return `      return new ${className}(\n${decodeStatements}\n      );`
  }

  /**
   * 生成序列化器构造函数参数
   */
  private generateSerializerConstructorArgs(paramCount: number): string {
    const args: string[] = []
    for (let i = 0; i < paramCount; i++) {
      args.push(`genericArgumentsSerializers[${i}]`)
    }
    return args.join(', ')
  }

  /**
   * 生成默认值字段（用于序列化器中的默认值比较）
   */
  private generateDefaultValueFields(properties: EnhancedPropertyInfo[]): string {
    const fieldsWithDefaults = properties.filter(prop => prop.hasDefaultValue && prop.defaultValue !== undefined)
    
    if (fieldsWithDefaults.length === 0) {
      return ''
    }

    const defaultFields = fieldsWithDefaults.map(prop => {
      const fieldName = `${prop.name}DefaultValue`
      return `  private readonly ${fieldName} = ${prop.defaultValue};`
    }).join('\n')

    return '\n' + defaultFields
  }

  /**
   * 生成高级序列化元素（支持默认值优化）
   */
  private generateAdvancedSerializeElements(properties: EnhancedPropertyInfo[]): string {
    return properties.map((prop, index) => {
      const encodeStatement = this.generateEncodeStatement(prop, index)
      
      if (prop.hasDefaultValue && prop.defaultValue !== undefined) {
        // 有默认值的属性：只在值与默认值不同时才序列化
        const defaultFieldName = `${prop.name}DefaultValue`
        return `      if (!ObjectUtils.deepEquals(value.${prop.name}, this.${defaultFieldName})) {
        ${encodeStatement}
      }`
      } else if (prop.isRequired) {
        // @Required 属性：总是序列化
        return `      ${encodeStatement}`
      } else {
        // 普通属性：直接序列化
        return `      ${encodeStatement}`
      }
    }).join('\n')
  }

  /**
   * 生成编码语句
   */
  private generateEncodeStatement(prop: EnhancedPropertyInfo, index: number): string {
    if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
      const encodeMethod = this.getEncodeMethod(prop.kind)
      return `compositeEncoder.${encodeMethod}(this.serialDescriptor, ${index}, value.${prop.name});`
    }
    
    // 复杂类型使用 encodeSerializableElement
    if (prop.kind === PropertyKind.OBJECT) {
      const baseType = TypeMappingUtils.extractBaseTypeName(prop.tsTypeText)
      const serializerInstance = TypeMappingUtils.generateSerializerInstance(baseType)
      return `compositeEncoder.encodeSerializableElement<${baseType}>(this.serialDescriptor, ${index}, ${serializerInstance}, value.${prop.name});`
    }
    
    if (prop.kind === PropertyKind.ARRAY || prop.kind === PropertyKind.MAP) {
      return `compositeEncoder.encodeSerializableElement(this.serialDescriptor, ${index}, this.${prop.name}Serializer, value.${prop.name});`
    }
    
    // 默认处理
    const encodeMethod = this.getEncodeMethod(prop.kind)
    return `compositeEncoder.${encodeMethod}(this.serialDescriptor, ${index}, value.${prop.name});`
  }

  /**
   * 生成高级反序列化逻辑（支持默认值和@Required处理）
   */
  private generateAdvancedDeserializeLogic(
    className: string, 
    properties: EnhancedPropertyInfo[], 
    result: EnhancedAnalysisResult
  ): string {
    // 判断是否有构造函数且需要使用构造函数初始化
    const hasConstructorParams = result.hasConstructor && result.constructorParams && result.constructorParams.length > 0

    if (hasConstructorParams) {
      return this.generateAdvancedConstructorDeserialization(className, properties, result)
    } else {
      return this.generateAdvancedDefaultConstructorDeserialization(className, properties)
    }
  }

  /**
   * 生成使用构造函数的高级反序列化逻辑（仅处理构造函数参数，不处理默认值属性）
   */
  private generateAdvancedConstructorDeserialization(className: string, properties: EnhancedPropertyInfo[], result: EnhancedAnalysisResult): string {
    // 只为构造函数参数生成解码语句，忽略有默认值的属性
    const constructorParams = result.constructorParams || []
    const constructorDecodeStatements = constructorParams.map((param, paramIndex) => {
      // 找到对应的属性
      const prop = properties.find(p => p.name === param.name)
      if (prop) {
        const propIndex = properties.indexOf(prop)
        const decodeStatement = this.generateDecodeStatement(prop, propIndex)
        return `        ${decodeStatement}`
      }
      return `        null // 未找到对应属性: ${param.name}`
    }).join(',\n')

    // 为有默认值但不在构造函数中的属性生成单独的赋值逻辑
    const nonConstructorProps = properties.filter(prop => 
      !constructorParams.some(param => param.name === prop.name) && 
      (prop.hasDefaultValue || !prop.isRequired)
    )

    let postConstructorAssignments = ''
    if (nonConstructorProps.length > 0) {
      const assignments = nonConstructorProps.map(prop => {
        const propIndex = properties.indexOf(prop)
        const decodeStatement = this.generateDecodeStatement(prop, propIndex)
        
        if (prop.hasDefaultValue) {
          const defaultFieldName = `${prop.name}DefaultValue`
          return `      try {
        const ${prop.name}Value = ${decodeStatement};
        if (!ObjectUtils.deepEquals(${prop.name}Value, this.${defaultFieldName})) {
          result.${prop.name} = ${prop.name}Value;
        }
      } catch (e) {
        // 使用默认值，无需设置
      }`
        } else {
          return `      try {
        result.${prop.name} = ${decodeStatement};
      } catch (e) {
        // 可选属性，无需设置
      }`
        }
      }).join('\n')
      
      postConstructorAssignments = `\n      const result = new ${className}(\n${constructorDecodeStatements}\n      );\n${assignments}\n      return result;`
    } else {
      postConstructorAssignments = `      return new ${className}(\n${constructorDecodeStatements}\n      );`
    }

    return postConstructorAssignments
  }

  /**
   * 生成解码语句
   */
  private generateDecodeStatement(prop: EnhancedPropertyInfo, index: number): string {
    if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
      const decodeMethod = this.getDecodeMethod(prop.kind)
      return `compositeDecoder.${decodeMethod}(this.serialDescriptor, ${index})`
    }
    
    // 复杂类型使用 decodeSerializableElement
    if (prop.kind === PropertyKind.OBJECT) {
      const baseType = TypeMappingUtils.extractBaseTypeName(prop.tsTypeText)
      const serializerInstance = TypeMappingUtils.generateSerializerInstance(baseType)
      return `compositeDecoder.decodeSerializableElement(this.serialDescriptor, ${index}, ${serializerInstance})`
    }
    
    if (prop.kind === PropertyKind.ARRAY || prop.kind === PropertyKind.MAP) {
      return `compositeDecoder.decodeSerializableElement(this.serialDescriptor, ${index}, this.${prop.name}Serializer)`
    }
    
    // 默认处理
    const decodeMethod = this.getDecodeMethod(prop.kind)
    return `compositeDecoder.${decodeMethod}(this.serialDescriptor, ${index})`
  }

  /**
   * 生成使用默认构造函数的高级反序列化逻辑（支持默认值和@Required处理）
   */
  private generateAdvancedDefaultConstructorDeserialization(className: string, properties: EnhancedPropertyInfo[]): string {
    const decodeStatements = properties.map((prop, index) => {
      const decodeStatement = this.generateDecodeStatement(prop, index)
      
      if (prop.isRequired) {
        // @Required 属性：必须存在，解码失败时抛出错误
        return `      try {
        const ${prop.name} = ${decodeStatement};
        result.${prop.name} = ${prop.name};
      } catch (e) {
        throw new SerializationError(
          SerializationErrorCodes.REQUIRED_PROPERTY_MISSING,
          '${className}.${prop.name} property is decorated with @Required() in code, but is missing in serialized data.'
        );
      }`
      } else {
        // 非必需属性：解码失败时使用默认值
        return `      try {
        const ${prop.name} = ${decodeStatement};
        result.${prop.name} = ${prop.name};
      } catch (e) {
        // Its okay.${prop.hasDefaultValue && prop.defaultValue !== undefined ? ' Using default value.' : ''}
      }`
      }
    }).join('\n')

    return `      const result = new ${className}();
${decodeStatements}
      return result;`
  }

  /**
   * 生成反序列化逻辑
   */
  private generateDeserializeLogic(
    className: string, 
    properties: EnhancedPropertyInfo[], 
    result: EnhancedAnalysisResult
  ): string {
    // 判断是否有构造函数且需要使用构造函数初始化
    const hasConstructorParams = result.hasConstructor && result.constructorParams && result.constructorParams.length > 0;
    
    if (hasConstructorParams) {
      // 使用构造函数的方式（如 Person 类）
      return this.generateConstructorDeserialization(className, properties);
    } else {
      // 使用默认构造函数 + 属性赋值的方式（如 PersonWithDefaults 类）
      return this.generateDefaultConstructorDeserialization(className, properties);
    }
  }

  /**
   * 生成使用构造函数的反序列化逻辑
   */
  private generateConstructorDeserialization(className: string, properties: EnhancedPropertyInfo[]): string {
    const decodeStatements = properties.map((prop, index) => {
      const decodeMethod = this.getDecodeMethod(prop.kind);
      return `        compositeDecoder.${decodeMethod}(this.serialDescriptor, ${index})`;
    }).join(',\n');

    return `      return new ${className}(
${decodeStatements}
      );`;
  }

  /**
   * 生成使用默认构造函数的反序列化逻辑
   */
  private generateDefaultConstructorDeserialization(className: string, properties: EnhancedPropertyInfo[]): string {
    const decodeStatements = properties.map((prop, index) => {
      const decodeMethod = this.getDecodeMethod(prop.kind);
      return `      const ${prop.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${index});`;
    }).join('\n');

    const assignmentStatements = properties.map(prop => {
      return `      result.${prop.name} = ${prop.name};`;
    }).join('\n');

    return `${decodeStatements}
      const result = new ${className}();
${assignmentStatements}
      return result;`;
  }

  /**
   * 根据属性类型获取对应的解码方法名
   */
  private getDecodeMethod(kind: PropertyKind): string {
    return TypeMappingUtils.getDecodeMethod(kind)
  }

}
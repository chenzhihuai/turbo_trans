import { Project, QuoteKind } from 'ts-morph'
import { EnhancedAnalysisResult, EnhancedPropertyInfo, PropertyKind } from '../type'
import { AbstractTask, ITargetContext, Logger } from '../../framework'
import { TaskConstants } from '../constants/TaskConstants'
import { PathConstants } from '../constants/PathConstants'
import { SerializableMethodGenerator } from '../generators/SerializableMethodGenerator'
import { SendableClassGenerator } from '../generators/SendableClassGenerator'
import { ImportManager } from '../utils/ImportManager'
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
    importManager.addImportsToSourceFile(sf, results)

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
export class ${className} implements IHMSerializable {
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
    const serializerClassName = `${className}Serializer`

    Logger.info(`正在为类 ${className} 生成序列化器 ${serializerClassName}`)
    
    // 调试：打印属性类型信息
    effectiveProps.forEach((prop, index) => {
      Logger.debug(`属性 ${index}: ${prop.name} (${prop.tsTypeText}) -> kind: ${prop.kind}`)
    })

    // 生成序列化器类代码
    const serializerCode = this.buildSerializerClass(className, serializerClassName, effectiveProps, result, context)
    sf.insertText(sf.getFullText().length, '\n' + serializerCode + '\n')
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
    
    return `/**
 * AUTO-GENERATED CONTENT - DO NOT MODIFY MANUALLY.
 */
export class ${serializerClassName} extends Serializer<${className}> {
  static readonly INSTANCE = new ${serializerClassName}();
  serialDescriptor: SerialDescriptor = buildClassSerialDescriptor(
    '${classPath}',
    builder => {
${this.generateDescriptorElements(properties)}
    }
  );

  private constructor() {
    super();
  }

  serialize(encoder: Encoder, value: ${className}): void {
    encoder.encodeStructure(this.serialDescriptor, compositeEncoder => {
${this.generateSerializeElements(properties)}
    });
  }

  deserialize(decoder: Decoder): ${className} {
    return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
${this.generateDeserializeLogic(className, properties, result)}
    });
  }
}`
  }

  /**
   * 生成SerialDescriptor的element声明
   */
  private generateDescriptorElements(properties: EnhancedPropertyInfo[]): string {
    return properties.map(prop => {
      const elementName = prop.serialName || prop.name
      const serializerType = this.getSerializerForType(prop.kind)
      return `      builder.element({ elementName: '${elementName}', descriptor: ${serializerType}.INSTANCE.serialDescriptor });`
    }).join('\n')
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
    switch (kind) {
      case PropertyKind.BOOLEAN: return 'BooleanSerializer'
      case PropertyKind.NUMBER: return 'NumberSerializer' 
      case PropertyKind.STRING: return 'StringSerializer'
      case PropertyKind.BIGINT: return 'BigintSerializer'
      default:
        Logger.warn(`未知类型 ${kind}，使用StringSerializer作为默认值`)
        return 'StringSerializer'
    }
  }

  /**
   * 根据属性类型获取对应的编码方法名
   */
  private getEncodeMethod(kind: PropertyKind): string {
    switch (kind) {
      case PropertyKind.BOOLEAN: return 'encodeBooleanElement'
      case PropertyKind.NUMBER: return 'encodeNumberElement'
      case PropertyKind.STRING: return 'encodeStringElement'
      case PropertyKind.BIGINT: return 'encodeBigintElement'
      default:
        Logger.warn(`未知类型 ${kind}，使用encodeStringElement作为默认值`)
        return 'encodeStringElement'
    }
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
    const cleanType = tsTypeText.trim().toLowerCase()
    
    switch (cleanType) {
      case 'boolean': return 'false'
      case 'number': return '0'  
      case 'string': return "''"
      case 'bigint': return '0n'
      default: return 'undefined'
    }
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
    switch (kind) {
      case PropertyKind.BOOLEAN: return 'decodeBooleanElement'
      case PropertyKind.NUMBER: return 'decodeNumberElement'
      case PropertyKind.STRING: return 'decodeStringElement'
      case PropertyKind.BIGINT: return 'decodeBigintElement'
      default:
        Logger.warn(`未知类型 ${kind}，使用decodeStringElement作为默认值`)
        return 'decodeStringElement'
    }
  }

}
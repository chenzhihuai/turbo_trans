/**
 * CodeGenerationService.ts - 核心代码生成服务
 *
 * 从现有的CodeGenerationTask中提取的纯业务逻辑，完全环境无关
 * 负责根据分析结果生成序列化器代码
 *
 * @version 1.0.0
 * @since 2025-08-22
 */

import { Project, QuoteKind } from 'ts-morph'
import { IPathMapper, IGenerationResult, IGeneratedFile } from '../interfaces'
import { EnhancedAnalysisResult, EnhancedPropertyInfo, PropertyKind } from '../types/AnalysisTypes'
import { SerializableMethodGenerator } from '../generators/SerializableMethodGenerator'
import { SendableClassGenerator } from '../generators/SendableClassGenerator'
import { TypeMappingUtils, ImportManager, Logger } from '../utils'

/**
 * 代码生成服务
 *
 * 核心职责：
 * 1. 根据分析结果生成序列化器代码
 * 2. 支持普通类和泛型类的序列化器生成
 * 3. 生成Sendable兼容版本（可选）
 * 4. 管理文件输出和目录结构
 *
 * 特点：
 * - 完全环境无关，通过依赖注入获取路径映射和配置
 * - 支持增量生成和批量生成
 * - 详细的错误处理和统计信息
 * - 灵活的输出格式控制
 */
export class CodeGenerationService {
  private readonly project: Project
  private readonly serializableMethodGenerator: SerializableMethodGenerator
  private readonly sendableClassGenerator: SendableClassGenerator

  constructor() {
    // 初始化TypeScript项目，用于代码生成
    this.project = new Project()
    this.project.manipulationSettings.set({ quoteKind: QuoteKind.Single })

    this.serializableMethodGenerator = new SerializableMethodGenerator()
    this.sendableClassGenerator = new SendableClassGenerator()
  }

  /**
   * 生成代码
   *
   * 这是核心的生成方法，接受分析结果、路径映射器和配置
   *
   * @param analysisResults 分析结果映射
   * @param pathMapper 路径映射器（用于确定输出路径）
   * @returns 生成结果详情
   */
  generateCode(analysisResults: Map<string, EnhancedAnalysisResult>, pathMapper: IPathMapper): IGenerationResult {
    if (!analysisResults || analysisResults.size === 0) {
      Logger.info('没有分析结果，跳过代码生成')
      return {
        generatedFiles: [],
        skippedFiles: []
      }
    }

    const generatedFiles: IGeneratedFile[] = []
    const skippedFiles: string[] = []

    // 按源文件分组，保持输出与源文件一一对应
    const bySource = this.groupResultsBySource(analysisResults)

    Logger.info(`开始生成代码，共 ${bySource.size} 个源文件，${analysisResults.size} 个@Serializable类`)

    // 为每个源文件生成对应的输出文件
    for (const [sourceFileAbs, results] of bySource) {
      const generatedFile = this.generateForSourceFile(sourceFileAbs, results, pathMapper, analysisResults)

      if (generatedFile) {
        generatedFiles.push(generatedFile)
      }
    }

    // 保存所有生成的文件
    this.project.saveSync()

    return {
      generatedFiles,
      skippedFiles
    }
  }

  /**
   * 为指定源文件生成对应的输出文件
   *
   * @param sourceFileAbs 源文件绝对路径
   * @param results 该文件的分析结果列表
   * @param pathMapper 路径映射器
   * @param config 生成配置
   * @returns 生成的文件信息
   */
  private generateForSourceFile(
    sourceFileAbs: string,
    results: EnhancedAnalysisResult[],
    pathMapper: IPathMapper,
    allAnalysisResults: Map<string, EnhancedAnalysisResult>
  ): IGeneratedFile | null {
    // 使用路径映射器确定输出路径
    const outputPath = pathMapper.mapToOutputPath(sourceFileAbs)

    // 确保输出目录存在
    pathMapper.ensureOutputDirectory(outputPath)

    // 验证输出路径有效性
    if (!pathMapper.isValidOutputPath(outputPath)) {
      // TODO: buchong cuowu rizhi
      throw new Error('aaaaaa')
    }

    // 创建源文件
    const sourceFile = this.project.createSourceFile(outputPath, '', { overwrite: true })

    // 使用ImportManager智能管理导入
    const importManager = new ImportManager()

    // 检查是否有泛型类需要特殊导入
    const hasGenericClass = results.some(result => this.isGenericClass(result))
    if (hasGenericClass) {
      importManager.addGenericImports()
    }

    // 从pathMapper中推断模块名称
    const moduleName = pathMapper.getModuleName()
    // 将所有分析结果转换为数组传递给ImportManager
    const allResults = Array.from(allAnalysisResults.values())
    importManager.addImportsToSourceFile(sourceFile, results, moduleName, allResults)

    // 生成类定义
    for (const result of results) {
      this.generateClassDefinition(sourceFile, result)
    }

    // 生成Sendable类（如果需要）
    for (const result of results) {
      if (this.shouldGenerateSendableClass(result)) {
        this.generateSendableClass(sourceFile, result)
      }
    }

    // 生成序列化器
    for (const result of results) {
      this.generateSerializerForClass(sourceFile, result, moduleName)
    }

    // 计算生成的内容统计
    const content = sourceFile.getFullText()
    const contentLength = content.length

    // 生成文件哈希（用于变更检测）
    const contentHash = this.calculateContentHash(content)

    return {
      sourcePath: sourceFileAbs,
      outputPath,
      contentLength,
      serializerCount: results.length,
      generatedAt: Date.now(),
      contentHash
    }
  }

  /**
   * 按源文件路径分组分析结果
   *
   * @param analysisResults 分析结果映射
   * @returns 按源文件分组的结果
   */
  private groupResultsBySource(analysisResults: Map<string, EnhancedAnalysisResult>): Map<string, EnhancedAnalysisResult[]> {
    const bySource = new Map<string, EnhancedAnalysisResult[]>()

    for (const [, result] of analysisResults) {
      const sourceFileAbs = result.sourceFilePathAbs
      const resultList = bySource.get(sourceFileAbs) ?? []
      resultList.push(result)
      bySource.set(sourceFileAbs, resultList)
    }

    return bySource
  }

  /**
   * 生成去除注解的原始类定义
   * TODO: 这里的实现也有问题，应该是只剔除我们内部的注解，状态变量的注解不应该剔除
   *
   * @param sourceFile ts-morph源文件对象
   * @param result 分析结果
   */
  private generateClassDefinition(sourceFile: any, result: EnhancedAnalysisResult): void {
    const className = result.classNames
    Logger.debug(`正在生成类定义：${className}`)

    const classCode = this.buildClassDefinition(result)
    sourceFile.insertText(sourceFile.getFullText().length, '\n' + classCode + '\n')
  }

  /**
   * 构建去除注解的类定义代码
   *
   * @param result 分析结果
   * @returns 类定义代码
   */
  private buildClassDefinition(result: EnhancedAnalysisResult): string {
    const className = result.classNames
    const properties = result.properties

    // 检查是否是泛型类并提取泛型参数
    const isGenericClass = this.isGenericClass(result)
    const genericParams = isGenericClass ? this.extractGenericParameters(properties) : []
    const genericParamString = genericParams.length > 0 ? `<${genericParams.join(', ')}>` : ''

    // 构建属性声明（去除注解，@Transient字段保留但需要默认值）
    const propertyDeclarations = properties
      .map(prop => {
        let declaration = `  ${prop.name}: ${prop.tsTypeText}`

        // 如果有默认值，添加默认值
        if (prop.hasDefaultValue && prop.defaultValue !== undefined) {
          declaration += ` = ${prop.defaultValue}`
        } else if (prop.isTransient) {
          // @Transient字段必须有默认值
          declaration += ` = ${this.getDefaultValueForType(prop.tsTypeText)}`
        }

        return declaration + ';'
      })
      .join('\n')

    // 构建构造函数（如果原始类有构造函数）
    let constructorCode = ''
    if (result.hasConstructor && result.constructorParams && result.constructorParams.length > 0) {
      const params = result.constructorParams.map(param => `${param.name}: ${param.type}`).join(', ')

      const assignments = result.constructorParams.map(param => `    this.${param.name} = ${param.name};`).join('\n')

      constructorCode = `

  constructor(${params}) {
${assignments}
  }`
    }

    // 生成IHMSerializable接口方法
    const serializableMethods = this.serializableMethodGenerator.generateAllMethods(result)

    return `/**
 * AUTO-GENERATED CLASS DEFINITION - DO NOT MODIFY MANUALLY.
 * 原始类的去注解版本，用于序列化器类型引用
 */
export class ${className}${genericParamString} implements IHMSerializable {
${propertyDeclarations}${constructorCode}${serializableMethods}
}`
  }

  /**
   * 判断是否应该生成Sendable类
   *
   * @param result 分析结果
   * @returns 是否应该生成
   */
  private shouldGenerateSendableClass(result: EnhancedAnalysisResult): boolean {
    const hasGenerateSendableOption = result.serializableOptions?.generateSendable === true
    const canGenerate = this.sendableClassGenerator.canGenerateSendableClass(result)

    if (hasGenerateSendableOption && !canGenerate) {
      const incompatibleProps = this.sendableClassGenerator.getIncompatibleProperties(result.properties)
      Logger.warn(
        `类 ${result.classNames} 标记了 generateSendable: true，但包含不兼容的属性类型: ${incompatibleProps
          .map(p => `${p.name}(${p.kind})`)
          .join(', ')}`
      )
    }

    return hasGenerateSendableOption && canGenerate
  }

  /**
   * 生成Sendable类
   *
   * @param sourceFile ts-morph源文件对象
   * @param result 分析结果
   * @param config 生成配置
   */
  private generateSendableClass(sourceFile: any, result: EnhancedAnalysisResult): void {
    const className = result.classNames
    Logger.debug(`正在为类 ${className} 生成 Sendable 版本`)

    const sendableClassCode = this.sendableClassGenerator.generateSendableClass(result)
    sourceFile.insertText(sourceFile.getFullText().length, '\n' + sendableClassCode + '\n')
  }

  /**
   * 为指定类生成序列化器
   *
   * @param sourceFile ts-morph源文件对象
   * @param result 分析结果
   * @param moduleName 模块名称
   */
  private generateSerializerForClass(sourceFile: any, result: EnhancedAnalysisResult, moduleName?: string): void {
    const className = result.classNames
    const effectiveProps = result.properties.filter(p => !p.isTransient)

    Logger.debug(`正在为类 ${className} 生成序列化器`)

    // 检查是否是泛型类
    const isGenericClass = this.isGenericClass(result)

    if (isGenericClass) {
      // 泛型类需要生成SerializerFactory
      const factoryCode = this.buildSerializerFactory(className, effectiveProps, result, moduleName)
      sourceFile.insertText(sourceFile.getFullText().length, '\n' + factoryCode + '\n')
    } else {
      // 普通类生成简单的Serializer
      const serializerClassName = `${className}Serializer`
      const serializerCode = this.buildSerializerClass(className, serializerClassName, effectiveProps, result, moduleName)
      sourceFile.insertText(sourceFile.getFullText().length, '\n' + serializerCode + '\n')
    }
  }

  /**
   * 构建完整的序列化器类代码
   *
   * @param className 类名
   * @param serializerClassName 序列化器类名
   * @param properties 属性列表
   * @param result 分析结果
   * @param moduleName 模块名称
   * @returns 序列化器代码
   */
  private buildSerializerClass(
    className: string,
    serializerClassName: string,
    properties: EnhancedPropertyInfo[],
    result: EnhancedAnalysisResult,
    moduleName?: string
  ): string {
    // 过滤掉@Transient字段，它们不参与序列化/反序列化
    const nonTransientProperties = properties.filter(prop => !result.transientNames.includes(prop.name))

    const classPath = this.generateClassPath(result.sourceFilePathAbs, className, moduleName)
    const complexSerializerFields = this.generateComplexSerializerFields(nonTransientProperties)
    const defaultValueFields = this.generateDefaultValueFields(nonTransientProperties)
    const serializeLogic = this.generateAdvancedSerializeElements(nonTransientProperties)
    const deserializeLogic = this.generateAdvancedDeserializeLogic(className, nonTransientProperties, result)

    return `/**
 * AUTO-GENERATED CONTENT - DO NOT MODIFY MANUALLY.
 */
export class ${serializerClassName} extends Serializer<${className}> {
  static readonly INSTANCE = new ${serializerClassName}();${complexSerializerFields}
  readonly serialDescriptor: SerialDescriptor = buildClassSerialDescriptor(
    '${classPath}',
    builder => {
${this.generateDescriptorElements(nonTransientProperties)}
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
   * 检查是否是泛型类
   */
  private isGenericClass(result: EnhancedAnalysisResult): boolean {
    return result.properties.some(prop => /\b[A-Z]\b/.test(prop.tsTypeText)) || result.classNames.includes('<')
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
          if (param.length === 1) {
            genericParams.add(param)
          }
        })
      }
    })

    return Array.from(genericParams).sort()
  }

  /**
   * 根据TypeScript类型获取默认值
   */
  private getDefaultValueForType(tsTypeText: string): string {
    return TypeMappingUtils.getDefaultValueForType(tsTypeText)
  }

  /**
   * 生成类路径标识符
   */
  private generateClassPath(sourceFileAbs: string, className: string, moduleName?: string): string {
    // 使用提供的模块名
    const effectiveModuleName = moduleName || 'hmserialization'

    // 提取相对于项目的路径
    const relativePath = sourceFileAbs.replace(/.*\/src\/main\//, '')
    const pathWithoutExt = relativePath.replace(/\.[^.]+$/, '')

    return `${effectiveModuleName}/${pathWithoutExt}/${className}/${className}.class`
  }

  /**
   * 计算内容哈希值
   *
   * @param content 文件内容
   * @returns 哈希值
   */
  private calculateContentHash(content: string): string {
    // 简单的哈希实现，实际项目中应该使用更好的哈希算法
    let hash = 0
    for (let i = 0; i < content.length; i++) {
      const char = content.charCodeAt(i)
      hash = (hash << 5) - hash + char
      hash = hash & hash // 转换为32位整数
    }
    return Math.abs(hash).toString(16)
  }

  private generateComplexSerializerFields(properties: EnhancedPropertyInfo[]): string {
    // TODO: 简化实现，完整版本应包含复杂类型序列化器字段生成
    return ''
  }

  private generateDefaultValueFields(properties: EnhancedPropertyInfo[]): string {
    // TODO: 简化实现，完整版本应包含默认值字段生成
    return ''
  }

  private generateDescriptorElements(properties: EnhancedPropertyInfo[]): string {
    return properties
      .map((prop, index) => {
        const elementName = prop.serialName || prop.name
        if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
          const serializer = TypeMappingUtils.getSerializerForType(prop.kind)
          return `      builder.element({ elementName: '${elementName}', descriptor: ${serializer}.INSTANCE.serialDescriptor });`
        } else {
          // 对于复杂类型，使用对应的序列化器
          const serializerInstance = TypeMappingUtils.generateSerializerInstance(prop.tsTypeText)
          return `      builder.element({ elementName: '${elementName}', descriptor: ${serializerInstance}.serialDescriptor });`
        }
      })
      .join('\n')
  }

  private generateAdvancedSerializeElements(properties: EnhancedPropertyInfo[]): string {
    return properties
      .map((prop, index) => {
        const encodeMethod = TypeMappingUtils.getEncodeMethod(prop.kind)
        if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
          return `      compositeEncoder.${encodeMethod}(this.serialDescriptor, ${index}, value.${prop.name});`
        } else {
          // 对于复杂类型，参数顺序是：descriptor, index, serializer, value
          return `      compositeEncoder.${encodeMethod}(this.serialDescriptor, ${index}, ${TypeMappingUtils.generateSerializerInstance(
            prop.tsTypeText
          )}, value.${prop.name});`
        }
      })
      .join('\n')
  }

  private generateAdvancedDeserializeLogic(className: string, properties: EnhancedPropertyInfo[], result: EnhancedAnalysisResult): string {
    // 判断是否有构造函数参数
    const hasConstructorParams = result.hasConstructor && result.constructorParams && result.constructorParams.length > 0

    // 注意：properties参数已经在buildSerializerClass中过滤掉了@Transient字段
    const nonTransientProperties = properties

    if (hasConstructorParams) {
      // 对于有构造函数参数的类，我们需要智能地处理构造函数参数
      // 根据新规则：严格按照构造函数参数数量传递，@Transient字段不传递

      // 获取构造函数参数名列表
      const constructorParamNames = (result.constructorParams || []).map(param => param.name)

      // 找出哪些属性对应构造函数参数（排除@Transient字段）
      const constructorProperties = nonTransientProperties.filter(prop => constructorParamNames.includes(prop.name))

      // 先解码构造函数需要的参数
      const constructorDecodeStatements = constructorProperties
        .map(prop => {
          const propIndex = nonTransientProperties.findIndex(p => p.name === prop.name)
          const decodeMethod = TypeMappingUtils.getDecodeMethod(prop.kind)
          if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
            return `      const ${prop.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${propIndex});`
          } else {
            return `      const ${
              prop.name
            } = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${propIndex}, ${TypeMappingUtils.generateSerializerInstance(
              prop.tsTypeText
            )});`
          }
        })
        .join('\n')

      // 创建实例，只传入构造函数需要的参数
      const constructorArgs = constructorProperties.map(prop => prop.name).join(', ')
      const instanceCreation = `      const result = new ${className}(${constructorArgs});`

      // 处理其他非构造函数属性（排除@Transient字段）
      const nonConstructorProperties = nonTransientProperties.filter(prop => !constructorParamNames.includes(prop.name))

      const propertyAssignments = nonConstructorProperties
        .map(prop => {
          const propIndex = nonTransientProperties.findIndex(p => p.name === prop.name)
          const decodeMethod = TypeMappingUtils.getDecodeMethod(prop.kind)
          const isRequired = result.requiredNames.includes(prop.name)

          if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
            if (isRequired) {
              return `      try {
        const ${prop.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${propIndex});
        result.${prop.name} = ${prop.name};
      } catch (e) {
        throw new SerializationError(
          SerializationErrorCodes.REQUIRED_PROPERTY_MISSING,
          '${className}.${prop.name} property is decorated with @Required() in code, but is missing in serialized data.'
        );
      }`
            } else {
              return `      try {
        const ${prop.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${propIndex});
        result.${prop.name} = ${prop.name};
      } catch (e) {
        // its okay, this property is not required.
      }`
            }
          } else {
            if (isRequired) {
              return `      try {
        const ${prop.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${propIndex}, ${TypeMappingUtils.generateSerializerInstance(
                prop.tsTypeText
              )});
        result.${prop.name} = ${prop.name};
      } catch (e) {
        throw new SerializationError(
          SerializationErrorCodes.REQUIRED_PROPERTY_MISSING,
          '${className}.${prop.name} property is decorated with @Required() in code, but is missing in serialized data.'
        );
      }`
            } else {
              return `      try {
        const ${prop.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${propIndex}, ${TypeMappingUtils.generateSerializerInstance(
                prop.tsTypeText
              )});
        result.${prop.name} = ${prop.name};
      } catch (e) {
        // its okay, this property is not required.
      }`
            }
          }
        })
        .join('\n')

      const resultLines = [constructorDecodeStatements, instanceCreation, propertyAssignments, '      return result;']
        .filter(line => line.trim() !== '')
        .join('\n')

      return resultLines
    } else {
      // 对于没有构造函数参数的类，先创建实例再设置属性
      const instanceCreation = `      const result = new ${className}();`

      const propertyAssignments = nonTransientProperties
        .map((prop, index) => {
          const decodeMethod = TypeMappingUtils.getDecodeMethod(prop.kind)
          const isRequired = result.requiredNames.includes(prop.name)

          if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
            if (isRequired) {
              return `      try {
        const ${prop.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${index});
        result.${prop.name} = ${prop.name};
      } catch (e) {
        throw new SerializationError(
          SerializationErrorCodes.REQUIRED_PROPERTY_MISSING,
          '${className}.${prop.name} property is decorated with @Required() in code, but is missing in serialized data.'
        );
      }`
            } else {
              return `      try {
        const ${prop.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${index});
        result.${prop.name} = ${prop.name};
      } catch (e) {
        // its okay, this property is not required.
      }`
            }
          } else {
            if (isRequired) {
              return `      try {
        const ${prop.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${index}, ${TypeMappingUtils.generateSerializerInstance(
                prop.tsTypeText
              )});
        result.${prop.name} = ${prop.name};
      } catch (e) {
        throw new SerializationError(
          SerializationErrorCodes.REQUIRED_PROPERTY_MISSING,
          '${className}.${prop.name} property is decorated with @Required() in code, but is missing in serialized data.'
        );
      }`
            } else {
              return `      try {
        const ${prop.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${index}, ${TypeMappingUtils.generateSerializerInstance(
                prop.tsTypeText
              )});
        result.${prop.name} = ${prop.name};
      } catch (e) {
        // its okay, this property is not required.
      }`
            }
          }
        })
        .join('\n')

      return `${instanceCreation}\n${propertyAssignments}\n      return result;`
    }
  }

  private buildSerializerFactory(className: string, properties: EnhancedPropertyInfo[], result: EnhancedAnalysisResult, moduleName?: string): string {
    // 过滤掉@Transient字段
    const nonTransientProperties = properties.filter(prop => !result.transientNames.includes(prop.name))

    // 获取泛型参数
    const genericParams = this.extractGenericParameters(nonTransientProperties)
    const classPath = this.generateClassPath(result.sourceFilePathAbs, className, moduleName)

    // 生成泛型序列化器类
    const genericSerializerClass = this.buildGenericSerializerClass(className, nonTransientProperties, result, moduleName, genericParams, classPath)

    // 生成序列化器工厂类
    const factoryClass = this.buildGenericSerializerFactoryClass(className, genericParams)

    // 生成注册语句
    const registrationStatement = `/**
 * AUTO-GENERATED CONTENT - DO NOT MODIFY MANUALLY.
 */
registerAutoGeneratedSerializerEntry(${className}, new ${className}SerializerFactory());`

    return `${genericSerializerClass}

${factoryClass}

${registrationStatement}`
  }

  /**
   * 构建泛型序列化器类
   */
  private buildGenericSerializerClass(
    className: string,
    properties: EnhancedPropertyInfo[],
    result: EnhancedAnalysisResult,
    moduleName: string | undefined,
    genericParams: string[],
    classPath: string
  ): string {
    const genericSignature = genericParams.length > 0 ? `<${genericParams.join(', ')}>` : ''

    // 生成私有序列化器字段
    const serializerFields = this.generateGenericSerializerFields(properties, genericParams)

    // 生成构造函数
    const constructor = this.generateGenericConstructor(className, properties, genericParams, classPath)

    // 生成序列化方法
    const serializeMethod = this.generateGenericSerializeMethod(className, properties, genericSignature)

    // 生成反序列化方法
    const deserializeMethod = this.generateGenericDeserializeMethod(className, properties, result, genericSignature)

    return `/**
 * AUTO-GENERATED CONTENT - DO NOT MODIFY MANUALLY.
 */
export class ${className}Serializer${genericSignature} extends Serializer<${className}${genericSignature}> {${serializerFields}
  readonly serialDescriptor: SerialDescriptor;

${constructor}

${serializeMethod}

${deserializeMethod}
}`
  }

  /**
   * 构建泛型序列化器工厂类
   */
  private buildGenericSerializerFactoryClass(className: string, genericParams: string[]): string {
    const requiredSerializers = genericParams.length

    return `/**
 * AUTO-GENERATED CONTENT - DO NOT MODIFY MANUALLY.
 */
export class ${className}SerializerFactory extends SerializerFactory<${className}<ESObject, ESObject>> {
  private static readonly REQUIRED_SERIALIZERS = ${requiredSerializers};

  getSerializer(...genericArgumentsSerializers: Serializer<ESObject>[]): Serializer<${className}<ESObject, ESObject>> {
    this.validateSerializers(genericArgumentsSerializers);
    const result: Serializer<${className}<ESObject, ESObject>> =
      new ${className}Serializer<ESObject, ESObject>(${genericParams.map((_, index) => `genericArgumentsSerializers[${index}]`).join(', ')});
    return result;
  }

  private validateSerializers(genericArgumentsSerializers: Serializer<ESObject>[]): void {
    if (genericArgumentsSerializers.length < ${className}SerializerFactory.REQUIRED_SERIALIZERS) {
      throw new SerializationError(
        SerializationErrorCodes.TYPE_INFO_INCOMPLETE,
        \`\${${className}Serializer.name} requires \${${className}SerializerFactory.REQUIRED_SERIALIZERS} serializer parameter(s) but got \${genericArgumentsSerializers.length}.\`
      );
    }
  }
}`
  }

  /**
   * 生成泛型序列化器字段
   */
  private generateGenericSerializerFields(properties: EnhancedPropertyInfo[], genericParams: string[]): string {
    const fields: string[] = []

    properties.forEach(prop => {
      if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
        // 基础类型不需要字段
        return
      }

      // 复杂类型需要序列化器字段
      const fieldName = `${prop.name}Serializer`
      const fieldType = this.getGenericSerializerFieldType(prop, genericParams)
      fields.push(`  private readonly ${fieldName}: ${fieldType};`)
    })

    return fields.length > 0 ? '\n' + fields.join('\n') : ''
  }

  /**
   * 获取泛型序列化器字段类型
   */
  private getGenericSerializerFieldType(prop: EnhancedPropertyInfo, genericParams: string[]): string {
    if (prop.kind === PropertyKind.ARRAY) {
      const elementType = TypeMappingUtils.extractBaseTypeName(prop.tsTypeText)
      if (genericParams.includes(elementType)) {
        return `Serializer<Array<${elementType}>>`
      } else {
        return `Serializer<Array<${elementType}>>`
      }
    } else if (prop.kind === PropertyKind.MAP) {
      return `Serializer<${prop.tsTypeText}>`
    } else {
      // 对象类型
      const baseType = TypeMappingUtils.extractBaseTypeName(prop.tsTypeText)
      if (genericParams.includes(baseType)) {
        return `Serializer<${baseType}>`
      } else {
        return `Serializer<${baseType}>`
      }
    }
  }

  /**
   * 生成泛型构造函数
   */
  private generateGenericConstructor(className: string, properties: EnhancedPropertyInfo[], genericParams: string[], classPath: string): string {
    const constructorParams: string[] = []
    const constructorBody: string[] = []
    const descriptorElements: string[] = []

    // 为泛型参数生成构造函数参数
    genericParams.forEach((param, index) => {
      constructorParams.push(`${param.toLowerCase()}Serializer: Serializer<${param}>`)
    })

    // 初始化序列化器字段
    properties.forEach(prop => {
      if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
        // 基础类型直接添加到描述符
        const serializer = TypeMappingUtils.getSerializerForType(prop.kind)
        descriptorElements.push(`        builder.element({ elementName: '${prop.name}', descriptor: ${serializer}.INSTANCE.serialDescriptor });`)
        return
      }

      // 复杂类型需要初始化序列化器字段
      const fieldName = `${prop.name}Serializer`
      const fieldInitialization = this.generateGenericFieldInitialization(prop, genericParams)
      constructorBody.push(`    this.${fieldName} = ${fieldInitialization};`)
      descriptorElements.push(`        builder.element({ elementName: '${prop.name}', descriptor: this.${fieldName}.serialDescriptor });`)
    })

    // 生成serialDescriptor初始化
    const descriptorInitialization = `    this.serialDescriptor = buildClassSerialDescriptor(
      '${classPath}',
      builder => {
${descriptorElements.join('\n')}
      }
    );`

    return `  constructor(${constructorParams.join(', ')}) {
    super();
${constructorBody.join('\n')}
${descriptorInitialization}
  }`
  }

  /**
   * 生成泛型字段初始化代码
   */
  private generateGenericFieldInitialization(prop: EnhancedPropertyInfo, genericParams: string[]): string {
    if (prop.kind === PropertyKind.ARRAY) {
      const elementType = TypeMappingUtils.extractBaseTypeName(prop.tsTypeText)
      if (genericParams.includes(elementType)) {
        return `new ArraySerializer<${elementType}>(${elementType.toLowerCase()}Serializer)`
      } else {
        return `new ArraySerializer<${elementType}>(${TypeMappingUtils.generateSerializerInstance(elementType)})`
      }
    } else if (prop.kind === PropertyKind.MAP) {
      const typeParams = TypeMappingUtils.extractGenericTypeParameters(prop.tsTypeText)
      if (typeParams.length >= 2) {
        const keySerializer = typeParams[0] === 'string' ? 'StringSerializer.INSTANCE' : TypeMappingUtils.generateSerializerInstance(typeParams[0])
        const valueSerializer = genericParams.includes(typeParams[1])
          ? `${typeParams[1].toLowerCase()}Serializer`
          : TypeMappingUtils.generateSerializerInstance(typeParams[1])
        return `new MapSerializer(${keySerializer}, ${valueSerializer})`
      }
      return `new MapSerializer(StringSerializer.INSTANCE, StringSerializer.INSTANCE)`
    } else {
      // 对象类型
      const baseType = TypeMappingUtils.extractBaseTypeName(prop.tsTypeText)
      if (genericParams.includes(baseType)) {
        return `${baseType.toLowerCase()}Serializer`
      } else {
        return TypeMappingUtils.generateSerializerInstance(baseType)
      }
    }
  }

  /**
   * 生成泛型序列化方法
   */
  private generateGenericSerializeMethod(className: string, properties: EnhancedPropertyInfo[], genericSignature: string): string {
    const serializeStatements = properties
      .map((prop, index) => {
        if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
          const encodeMethod = TypeMappingUtils.getEncodeMethod(prop.kind)
          return `      compositeEncoder.${encodeMethod}(this.serialDescriptor, ${index}, value.${prop.name});`
        } else {
          return `      compositeEncoder.encodeSerializableElement(this.serialDescriptor, ${index}, this.${prop.name}Serializer, value.${prop.name});`
        }
      })
      .join('\n')

    return `  serialize(encoder: Encoder, value: ${className}${genericSignature}): void {
    encoder.encodeStructure(this.serialDescriptor, compositeEncoder => {
${serializeStatements}
    });
  }`
  }

  /**
   * 生成泛型反序列化方法
   */
  private generateGenericDeserializeMethod(
    className: string,
    properties: EnhancedPropertyInfo[],
    result: EnhancedAnalysisResult,
    genericSignature: string
  ): string {
    // 判断是否有构造函数参数
    const hasConstructorParams = result.hasConstructor && result.constructorParams && result.constructorParams.length > 0

    if (hasConstructorParams) {
      // 获取构造函数参数
      const constructorParamNames = (result.constructorParams || []).map(param => param.name)
      const constructorProperties = properties.filter(prop => constructorParamNames.includes(prop.name))

      // 生成构造函数参数解码
      const constructorDecodeStatements = constructorProperties
        .map(prop => {
          const propIndex = properties.findIndex(p => p.name === prop.name)
          if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
            const decodeMethod = TypeMappingUtils.getDecodeMethod(prop.kind)
            return `        compositeDecoder.${decodeMethod}(this.serialDescriptor, ${propIndex})`
          } else {
            return `        compositeDecoder.decodeSerializableElement(this.serialDescriptor, ${propIndex}, this.${prop.name}Serializer)`
          }
        })
        .join(',\n')

      return `  deserialize(decoder: Decoder): ${className}${genericSignature} {
    return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
      return new ${className}(
${constructorDecodeStatements}
      );
    });
  }`
    } else {
      // 无构造函数参数的处理逻辑
      const instanceCreation = `      const result = new ${className}();`
      const propertyAssignments = properties
        .map((prop, index) => {
          if (TypeMappingUtils.isPrimitiveType(prop.kind)) {
            const decodeMethod = TypeMappingUtils.getDecodeMethod(prop.kind)
            return `      result.${prop.name} = compositeDecoder.${decodeMethod}(this.serialDescriptor, ${index});`
          } else {
            return `      result.${prop.name} = compositeDecoder.decodeSerializableElement(this.serialDescriptor, ${index}, this.${prop.name}Serializer);`
          }
        })
        .join('\n')

      return `  deserialize(decoder: Decoder): ${className}${genericSignature} {
    return decoder.decodeStructure(this.serialDescriptor, compositeDecoder => {
${instanceCreation}
${propertyAssignments}
      return result;
    });
  }`
    }
  }

  /**
   * 清理资源
   *
   * 清理ts-morph项目资源，避免内存泄漏
   */
  dispose(): void {
    Logger.debug('开始清理 CodeGenerationService 资源')

    // 清理项目资源
    const sourceFiles = this.project.getSourceFiles()
    sourceFiles.forEach(sourceFile => {
      this.project.removeSourceFile(sourceFile)
    })

    Logger.debug(`已清理 ${sourceFiles.length} 个生成文件资源`)
  }
}

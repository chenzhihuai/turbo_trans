import { EnhancedAnalysisResult, EnhancedPropertyInfo, PropertyKind } from '../types/AnalysisTypes'
import { GenerationContext } from '../types/GenerationContext'
import { ICodeGenerator } from '../interfaces/ICodeGenerator'
import { Logger } from '../utils'

/**
 * Sendable 类生成器
 * 
 * 负责生成支持跨线程传递的 Sendable 版本类
 * 实现 ICodeGenerator 接口，集成到组合模式架构中
 * 
 * 核心职责：
 * 1. 判断类是否适合生成 Sendable 版本
 * 2. 生成 Sendable 兼容的类定义
 * 3. 提供原始对象转换方法
 * 4. 处理 @Transient 字段的默认值
 * 
 * 设计特点：
 * - 只处理 @Serializable(generateSendable: true) 的类
 * - 只包含 Sendable 兼容的属性
 * - 提供与原始类的双向转换
 */
export class SendableClassGenerator implements ICodeGenerator {

  /**
   * 判断是否可以处理指定的分析结果
   * 
   * 只处理标记了 generateSendable: true 且包含 Sendable 兼容属性的类
   *
   * @param result 分析结果
   * @returns 如果需要生成 Sendable 类返回 true
   */
  canHandle(result: EnhancedAnalysisResult): boolean {
    return this.shouldGenerateSendableClass(result)
  }

  /**
   * 生成 Sendable 类代码
   *
   * @param sourceFile ts-morph 源文件对象
   * @param result 分析结果
   * @param context 生成上下文
   */
  generate(sourceFile: any, result: EnhancedAnalysisResult, context: GenerationContext): void {
    const className = result.classNames
    Logger.debug(`正在为类 ${className} 生成 Sendable 版本`)

    const sendableClassCode = this.generateSendableClass(result)
    sourceFile.insertText(sourceFile.getFullText().length, '\n' + sendableClassCode + '\n')
  }

  /**
   * 生成 Sendable 版本的类代码
   * 
   * @param result 分析结果
   * @returns Sendable 类代码字符串
   */
  private generateSendableClass(result: EnhancedAnalysisResult): string {
    const className = result.classNames;
    const sendableClassName = `Sendable${className}`;
    const sendableProperties = this.getSendableCompatibleProperties(result.properties);
    
    const propertyDeclarations = this.generateSendableProperties(sendableProperties);
    const constructorCode = this.generateSendableConstructor(sendableClassName, sendableProperties);
    const toOriginalMethod = this.generateToOriginalMethod(className, sendableProperties);
    
    return `
/**
 * AUTO-GENERATED SENDABLE CLASS - DO NOT MODIFY MANUALLY.
 * ${className} 的 Sendable 版本，支持跨线程传递
 */
@Sendable
export class ${sendableClassName} implements lang.ISendable {
${propertyDeclarations}

${constructorCode}

${toOriginalMethod}
}`;
  }

  /**
   * 获取与 Sendable 兼容的属性（包含所有兼容字段，不排除 @Transient）
   */
  private getSendableCompatibleProperties(properties: EnhancedPropertyInfo[]): EnhancedPropertyInfo[] {
    return properties.filter(prop => 
      this.isSendableCompatible(prop)
    );
  }

  /**
   * 生成 Sendable 属性声明（只读属性）
   */
  private generateSendableProperties(properties: EnhancedPropertyInfo[]): string {
    return properties
      .map(prop => `  readonly ${prop.name}: ${prop.tsTypeText};`)
      .join('\n');
  }

  /**
   * 生成 Sendable 构造函数
   */
  private generateSendableConstructor(
    sendableClassName: string, 
    properties: EnhancedPropertyInfo[]
  ): string {
    if (properties.length === 0) {
      return `  constructor() {}`;
    }

    const params = properties.map(prop => 
      `${prop.name}: ${prop.tsTypeText}`
    ).join(', ');
    
    const assignments = properties.map(prop => 
      `    this.${prop.name} = ${prop.name};`
    ).join('\n');

    return `  constructor(${params}) {
${assignments}
  }`;
  }

  /**
   * 生成转换回原始对象的方法
   * 注意：需要为 @Transient 字段提供默认值
   */
  private generateToOriginalMethod(
    originalClassName: string, 
    properties: EnhancedPropertyInfo[]
  ): string {
    if (properties.length === 0) {
      return `  toOriginal(): ${originalClassName} {
    return new ${originalClassName}();
  }`;
    }

    const args = properties.map(prop => `this.${prop.name}`).join(', ');

    return `  toOriginal(): ${originalClassName} {
    return new ${originalClassName}(${args});
  }`;
  }

  /**
   * 检查属性是否与 Sendable 兼容
   * Sendable 只支持基础类型和其他 Sendable 对象
   */
  isSendableCompatible(prop: EnhancedPropertyInfo): boolean {
    // 基础类型都是 Sendable 兼容的
    const sendableTypes = [
      PropertyKind.STRING,
      PropertyKind.NUMBER,
      PropertyKind.BOOLEAN
    ];
    
    return sendableTypes.includes(prop.kind);
  }

  /**
   * 判断是否应该生成 Sendable 类
   * 
   * 需要同时满足：
   * 1. @Serializable 注解中 generateSendable: true
   * 2. 类至少有一个 Sendable 兼容的属性
   *
   * @param result 分析结果
   * @returns 是否应该生成 Sendable 类
   */
  private shouldGenerateSendableClass(result: EnhancedAnalysisResult): boolean {
    const hasGenerateSendableOption = result.serializableOptions?.generateSendable === true
    const canGenerate = this.canGenerateSendableClass(result)

    if (hasGenerateSendableOption && !canGenerate) {
      const incompatibleProps = this.getIncompatibleProperties(result.properties)
      Logger.warn(
        `类 ${result.classNames} 标记了 generateSendable: true，但包含不兼容的属性类型: ${incompatibleProps
          .map(p => `${p.name}(${p.kind})`)
          .join(', ')}`
      )
    }

    return hasGenerateSendableOption && canGenerate
  }

  /**
   * 检查类是否可以生成 Sendable 版本
   * 类必须至少有一个 Sendable 兼容的非 @Transient 属性
   */
  canGenerateSendableClass(result: EnhancedAnalysisResult): boolean {
    const compatibleProps = this.getSendableCompatibleProperties(result.properties)
    return compatibleProps.length > 0
  }

  /**
   * 获取不兼容 Sendable 的属性列表（用于警告）
   */
  getIncompatibleProperties(properties: EnhancedPropertyInfo[]): EnhancedPropertyInfo[] {
    return properties.filter(prop => 
      !this.isSendableCompatible(prop)
    )
  }

  /**
   * 清理资源（可选实现）
   */
  dispose(): void {
    Logger.debug('SendableClassGenerator 清理完成')
  }
}
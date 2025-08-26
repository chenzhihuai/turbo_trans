import { EnhancedAnalysisResult, EnhancedPropertyInfo, PropertyKind } from '../types/AnalysisTypes';

/**
 * Sendable 类生成器
 * 负责生成支持跨线程传递的 Sendable 版本类
 */
export class SendableClassGenerator {

  /**
   * 生成 Sendable 版本的类
   */
  generateSendableClass(result: EnhancedAnalysisResult): string {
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
   * 检查类是否可以生成 Sendable 版本
   * 类必须至少有一个 Sendable 兼容的非 @Transient 属性
   */
  canGenerateSendableClass(result: EnhancedAnalysisResult): boolean {
    const compatibleProps = this.getSendableCompatibleProperties(result.properties);
    return compatibleProps.length > 0;
  }

  /**
   * 获取不兼容 Sendable 的属性列表（用于警告）
   */
  getIncompatibleProperties(properties: EnhancedPropertyInfo[]): EnhancedPropertyInfo[] {
    return properties.filter(prop => 
      !this.isSendableCompatible(prop)
    );
  }
}
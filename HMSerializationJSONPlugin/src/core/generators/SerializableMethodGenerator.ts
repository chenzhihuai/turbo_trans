import { EnhancedAnalysisResult, EnhancedPropertyInfo } from '../types/AnalysisTypes';

/**
 * IHMSerializable 接口方法生成器
 * 负责生成 IHMSerializable 接口要求的方法实现
 */
export class SerializableMethodGenerator {
  
  /**
   * 生成 getType() 方法
   */
  generateGetTypeMethod(className: string): string {
    return `
  getType(): Function {
    return ${className};
  }`;
  }

  /**
   * 生成 toJson() 方法
   */
  generateToJsonMethod(): string {
    // todo by 钟宇飞，这里的方法调用逻辑还需要具体补充，当前这样直接调用会crash，原因是没有对序列化器进行注册
    return `
  toJson(): string {
    return HMJSON.encodeToString(this);
  }`;
  }

  /**
   * 生成 convertToSendable() 方法
   * @param className 类名
   * @param hasSendableSupport 是否支持 Sendable
   * @param properties 属性列表（用于过滤非@Transient字段）
   */
  generateConvertToSendableMethod(
    className: string, 
    hasSendableSupport: boolean, 
    properties?: EnhancedPropertyInfo[]
  ): string {
    if (hasSendableSupport) {
      const sendableClassName = `Sendable${className}`;
      const args = this.generateSendableConstructorArgs(properties);
      
      return `
  convertToSendable(): lang.ISendable {
    return new ${sendableClassName}(${args});
  }`;
    } else {
      return `
  convertToSendable(): lang.ISendable {
    throw new Error('Sendable support not enabled for ${className}');
  }`;
    }
  }

  /**
   * 生成所有 IHMSerializable 接口方法
   */
  generateAllMethods(result: EnhancedAnalysisResult): string {
    const className = result.classNames;
    const hasSendableSupport = result.serializableOptions?.generateSendable ?? false;
    
    const methods = [
      this.generateGetTypeMethod(className),
      this.generateToJsonMethod(),
      this.generateConvertToSendableMethod(className, hasSendableSupport, result.properties)
    ];

    return methods.join('\n');
  }

  /**
   * 生成 Sendable 构造函数参数（包含所有Sendable兼容字段，包括@Transient）
   */
  private generateSendableConstructorArgs(properties?: EnhancedPropertyInfo[]): string {
    if (!properties || properties.length === 0) {
      return '';
    }

    // 传递所有Sendable兼容的字段（包括@Transient）
    const sendableProps = properties.filter(prop => 
      this.isSendableCompatible(prop)
    );

    return sendableProps.map(prop => `this.${prop.name}`).join(', ');
  }

  /**
   * 检查属性是否与 Sendable 兼容
   */
  private isSendableCompatible(prop: EnhancedPropertyInfo): boolean {
    const sendableTypes = ['boolean', 'number', 'string'];
    return sendableTypes.includes(prop.tsTypeText.trim().toLowerCase());
  }
}
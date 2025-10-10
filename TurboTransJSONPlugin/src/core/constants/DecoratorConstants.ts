/**
 * 装饰器常量定义
 */
export class DecoratorConstants {
  // HMSerialization装饰器
  static readonly SERIALIZABLE = 'Serializable'
  static readonly SERIAL_NAME = 'SerialName'
  static readonly REQUIRED = 'Required'
  static readonly TRANSIENT = 'Transient'

  static readonly SERIAL_DECORATORS = [this.SERIALIZABLE, this.SERIAL_NAME, this.REQUIRED, this.TRANSIENT];
}
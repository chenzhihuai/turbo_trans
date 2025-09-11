/**
 * 字符串常量统一管理
 * 避免硬编码字符串散布在代码中
 */
export class StringConstants {
  
  // ========== 基础类型字符串 ==========
  static readonly TYPE_BOOLEAN = 'boolean'
  static readonly TYPE_NUMBER = 'number'
  static readonly TYPE_STRING = 'string'
  static readonly TYPE_BIGINT = 'bigint'
  static readonly TYPE_OBJECT = 'object'
  static readonly TYPE_ARRAY = 'array'
  static readonly TYPE_ANY = 'any'

  // ========== 序列化器名称 ==========
  static readonly BOOLEAN_SERIALIZER = 'BooleanSerializer'
  static readonly NUMBER_SERIALIZER = 'NumberSerializer'
  static readonly STRING_SERIALIZER = 'StringSerializer'
  static readonly BIGINT_SERIALIZER = 'BigintSerializer'
  static readonly ARRAY_SERIALIZER = 'ArraySerializer'
  static readonly MAP_SERIALIZER = 'MapSerializer'
  static readonly SET_SERIALIZER = 'SetSerializer';
  static readonly SERIALIZER_FACTORY = 'SerializerFactory'

  // ========== 编码/解码方法名 ==========
  static readonly ENCODE_BOOLEAN_ELEMENT = 'encodeBooleanElement'
  static readonly ENCODE_NUMBER_ELEMENT = 'encodeNumberElement'
  static readonly ENCODE_STRING_ELEMENT = 'encodeStringElement'
  static readonly ENCODE_BIGINT_ELEMENT = 'encodeBigintElement'
  static readonly ENCODE_SERIALIZABLE_ELEMENT = 'encodeSerializableElement'

  static readonly DECODE_BOOLEAN_ELEMENT = 'decodeBooleanElement'
  static readonly DECODE_NUMBER_ELEMENT = 'decodeNumberElement'
  static readonly DECODE_STRING_ELEMENT = 'decodeStringElement'
  static readonly DECODE_BIGINT_ELEMENT = 'decodeBigintElement'
  static readonly DECODE_SERIALIZABLE_ELEMENT = 'decodeSerializableElement'

  // ========== 导入模块相关 ==========
  static readonly IMPORT_BUILD_CLASS_SERIAL_DESCRIPTOR = 'buildClassSerialDescriptor'
  static readonly IMPORT_DECODER = 'Decoder'
  static readonly IMPORT_ENCODER = 'Encoder'
  static readonly IMPORT_SERIAL_DESCRIPTOR = 'SerialDescriptor'
  static readonly IMPORT_SERIALIZER = 'Serializer'

  static readonly IMPORT_HMJSON = 'HMJSON'
  static readonly IMPORT_IHM_SERIALIZABLE = 'IHMSerializable'
  static readonly IMPORT_LANG = 'lang'

  // ========== 类型推断相关 ==========
  static readonly BOOLEAN_WRAPPER = 'Boolean'
  static readonly NUMBER_WRAPPER = 'Number'
  static readonly STRING_WRAPPER = 'String'

  static readonly ARRAY_SUFFIX = '[]'
  static readonly ARRAY_PREFIX = 'array<'

  // ========== 不支持的类型 ==========
  static readonly UNSUPPORTED_TYPES = [
    'Date',
    'RegExp',
    'Error',
    'Map',
    'Set',
    'WeakMap',
    'WeakSet',
    'Promise',
    'ArrayBuffer',
    'DataView'
  ] as const

  // ========== Sendable 支持的类型 ==========
  static readonly SENDABLE_TYPES = [
    'boolean',
    'number', 
    'string'
  ] as const

  // ========== 默认值相关 ==========
  static readonly DEFAULT_VALUE_FALSE = 'false'
  static readonly DEFAULT_VALUE_ZERO = '0'
  static readonly DEFAULT_VALUE_EMPTY_STRING = "''"
  static readonly DEFAULT_VALUE_ZERO_BIGINT = '0n'
  static readonly DEFAULT_VALUE_UNDEFINED = 'undefined'

  // ========== 模板字符串片段 ==========
  static readonly TEMPLATE_ELEMENT_NAME = 'element'
  static readonly TEMPLATE_SENDABLE_ERROR_PREFIX = 'Sendable support not enabled for'
  
  // ========== 文件操作相关 ==========
  static readonly FILE_OPERATION_EMPTY_STRING = ''
  static readonly REGEX_IMPORT_STATEMENT = /import\s+({[^}]+}|\w+)\s+from\s+'([^']+)'/
  static readonly REGEX_SRC_MAIN_ETS = /\/src\/main\/ets\/(.*)\.ets$/
  
  // ========== 分隔符和连接符 ==========
  static readonly SEPARATOR_COMMA = ','
  static readonly SEPARATOR_COMMA_NEWLINE = ',\n'
  static readonly SEPARATOR_NEWLINE = '\n'
  static readonly SEPARATOR_COMMA_SPACE = ', '
  static readonly JOIN_ELEMENT_PREFIX = ',\n  '
  
  // ========== 正则表达式字符串 ==========
  static readonly CURLY_BRACE_START = '{'
  static readonly PATH_RELATIVE_PREFIX = './'
  static readonly INSTANCE_SUFFIX = '.INSTANCE'
  static readonly SERIALIZER_SUFFIX = 'Serializer'
  
  // ========== 日志前缀 ==========
  static readonly LOG_PREFIX_HM_SERIALIZATION = '[HMSerialization]'
  static readonly LOG_MODULE_PREFIX_TEMPLATE = '[${module}]'
  
  // ========== 插件标识 ==========
  static readonly PLUGIN_ID = 'serializationJsonPlugin'
  
  // ========== 模块标识符 ==========
  static readonly JSON_MODULE_SPECIFIER = '@hadss/hmserialization-json'
  static readonly ARKTS_MODULE_SPECIFIER = '@kit.ArkTS'
}
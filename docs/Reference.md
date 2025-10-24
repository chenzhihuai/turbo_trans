# TurboTransJSON 接口和属性列表

## TJSON序列化接口

TJSON 是 TurboTransJSON 框架的核心序列化接口，提供以下功能特性：

- 支持对象与JSON字符串/缓冲区的双向转换
- 支持异步操作与大文件流式处理
- 提供灵活的配置选项控制序列化行为
- 集成JsonNode中间结构实现细粒度数据操作

### TJSONOptions

TJSON的序列化配置参数

| 属性名                 | 类型 | 必填 | 影响阶段 | 说明 | 默认值 |
|---------------------|------|------|----------|------|------|
| `explicitNulls`     | `boolean` | 否 | 序列化 | 为true时，null值会被编码到JSON字符串中 | `true` |
| `ignoreUnknownKeys` | `boolean` | 否 | 反序列化 | 为true时，反序列化时会忽略序列化数据中不存在于类型中的属性<br/>注意：仅在`strict`模式下有效，在`performance`模式下，效果相当于恒为`true` | `false` |
| `verifyDecodingType`        | `boolean` | 否 | 反序列化 | 反序列化时是否启用类型检查 | `false` |
| `coerceInputValues` | `boolean` | 否 | 反序列化 | 为true时，当序列化数据中的值与反序列化类中对应属性的类型不匹配时，尝试忽略序列化数据中的该值，使得该属性能够使用默认值，而不是抛出异常。<br/>例如：当类中属性的类型为枚举类型，序列化数据中的值为字符串类型，且值不存在于枚举中，可以忽略序列化数据中的值<br/>当类中属性的类型不可以undefined或者null，且序列化数据中值为null时，可以忽略序列化数据中的该值<br/>注意：仅在`strict`模式下有效，在`performance`模式下，效果相当于恒为`false` | `false` |
| `serializersModule` | `SerializersModule` | 否 | 序列化/反序列化 | 设置上下文的Serializer/SerializerFactory和多态序列化的继承关系 | 空 |

**示例：**

```extendtypescript
import { TJSON, ITJSON, json } from '@hadss/turbo-trans-json';

class JSON {
  // 基本用法
  buildSimpleJSON(): ITJSON {
    return TJSON;
  }

  // 构建带选项的ITJSON对象
  buildJSON(): ITJSON {
    return json({
      explicitNulls: true,
      ignoreUnknownKeys: true,
      verifyDecodingType: false
    });
  }
}
```

## 注解的使用规则

TurboTrans框架提供了类和属性的注解

### 序列化注解 @Serializable

Serializable注解使用在实体类`class`上，且类需要添加`export`关键字，用于将类标记为可序列化，使其可以通过插件生成代码并进行序列化。

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `options` | `SerializableOptions` | 是 | 序列化配置参数 |

**SerializableOptions属性：**

| 属性名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `with` | `SerializerEntry<ESObject>` | 否 | 指定使用的序列化器入口，默认使用自动生成的序列化器入口 |
| `generateSendable` | `boolean` | 否 | 用于指定是否生成sendable类，默认值为false |
| `deserializationMode` | `'performance' \| 'strict'` | 否 | 反序列化模式，performance-性能优先，strict-验证优先 |

示例：

```extendtypescript
@Serializable({ generateSendable: true, deserializationMode: 'performance' })
export class User {
  id: string = '';
  name: string = '';
  email: string = '';
  age: number = 0;
}
```

### 自定义字段名 @SerialName

@SerialName是一个属性注解，在已被@Serializable注解标记的类中使用，加了@SerialName注解的字段可以自定义属性名称

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `name` | `string` | 是 | 自定义属性名称 |

1. 序列化时会将属性的值，转换为自动定义属性的值
2. 反序列化时，会匹配JSON字符串中自定义属性名，把自定属性的值赋值给原属性

**示例：**

```extendtypescript
@Serializable()
export class User {
  @SerialName({ name: 'user_id' })
  id: string = '';
  name: string = '';
  email: string = '';
  age: number = 0;
}
```

### 必须字段验证注解 @Required

@Required是一个属性注解，在已被@Serializable注解标记的类中使用，加了@Required注解的字段，反序列化时JSON字符串中也必须要存在，否则会抛出异常。

**参数：** 无

**示例：**

```extendtypescript
@Serializable()
export class User {
  @Required()
  id: string = '';
  name: string = '';
  email: string = '';
  age: number = 0;
}
```

### 排除字段注解 @Transient

@Transient是一个属性注解，在已被@Serializable注解标记的类中使用，加了@Transient注解的字段序列化在序列化时，生成的字符串不会有该属性。反序列化时，也不会给该属性赋值。

**参数：** 无

**示例：**

```extendtypescript
@Serializable()
export class User {
  id: string = '';
  @Transient()
  name: string = '';
  email: string = '';
  age: number = 0;
}
```

## json方法

**json(options: TJSONOptions = {}): ITJSON**

返回ITJSON对象实例。

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `options` | `TJSONOptions` | 是 | 初始化配置对象 |

**返回值：** `ITJSON` - 返回ITJSON对象实例

**示例：**

```extendtypescript
import { ITJSON, json } from '@hadss/turbo-trans-json';

class JsonUtil {
  // 构建带选项的ITJSON对象
  buildJSON(): ITJSON {
    return json({
      explicitNulls: true,
      ignoreUnknownKeys: true,
      verifyDecodingType: false
    });
  }
}
```

## 核心接口 ITJSON

ITJSON接口通过json方法或者直接引用TJSON对象，提供JSON序列化和反序列化能力，详细接口如下：

### encodeToString

**encodeToString<T>(value: T, typeKey?: TypeKey<T>): string**

将业务对象序列化为JSON字符串

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `value` | `T` | 是 | 序列化的对象，类型为泛型 |
| `typeKey` | `TypeKey<T>` | 否 | 序列化的对象类型值 |

**返回值：** `string`

**示例：**

```extendtypescript
const user = new User();
const userJson = TJSON.encodeToString(user, User);
```

### decodeFromString

**decodeFromString<T>(jsonString: string, typeKey: TypeKey<T>): T**

将JSON字符串反序列化为业务对象

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `jsonString` | `string` | 是 | JSON字符串 |
| `typeKey` | `TypeKey<T>` | 否 | 反序列化的对象类型值 |

**返回值：** `T` 泛型，具体为开发者传进来的类型

**示例：**

```extendtypescript
const userInstance = TJSON.decodeFromString<User>(userJson, User);
```

### decodeFromBuffer

**decodeFromBuffer<T>(buffer: ArrayBuffer, typeKey: TypeKey<T>): T**

将JSON缓冲区反序列化为业务对象。

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `buffer` | `ArrayBuffer` | 是 | JSON缓冲区buffer |
| `typeKey` | `TypeKey<T>` | 否 | 反序列化的对象类型值 |

**返回值：** `T` 泛型，具体为开发者传进来的类型

**示例：**

```extendtypescript
// 仅为示例，实际为开发者的获取到的缓冲区buffer
const buffer = new ArrayBuffer();
const userInstance = TJSON.decodeFromBuffer<User>(buffer, User);
```

### decodeFromBufferAsync

**decodeFromBufferAsync<T>(buffer: ArrayBuffer, typeKey: TypeKey<T>): Promise<T>**

异步操作，将JSON缓冲区反序列化为业务对象

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `buffer` | `ArrayBuffer` | 是 | JSON缓冲区buffer |
| `typeKey` | `TypeKey<T>` | 否 | 反序列化的对象类型值 |

**返回值：** `Promise<T>`

**示例：**

```extendtypescript
// 仅为示例，实际为开发者的获取到的缓冲区buffer
const buffer = new ArrayBuffer();
TJSON.decodeFromBufferAsync<User>(buffer, User)
  .then((data) => {
    const userInstance = data;
  });
```

### parseToJsonNodeFromString

**parseToJsonNodeFromString(jsonStr: string): JsonNode**

JSON字符串创建JsonNode

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `jsonStr` | `string` | 是 | JSON字符串 |

**返回值：** `JsonNode`

**示例：**

```extendtypescript
const user = new User();
const userJson = TJSON.encodeToString(user, User);

const jsonNode = TJSON.parseToJsonNodeFromString(userJson);
```

### decodeFromJsonNode

**decodeFromJsonNode<T>(jsonNode: JsonNode, typeKey: TypeKey<T>): T**

将JsonNode反序列化为业务对象。

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `jsonNode` | `JsonNode` | 是 | JSON节点对象 |
| `typeKey` | `TypeKey<T>` | 否 | 反序列化的对象类型值 |

**返回值：** `T`

**示例：**

```extendtypescript
const user = new User();
const userJson = TJSON.encodeToString(user, User);
const jsonNode = TJSON.parseToJsonNodeFromString(userJson);

const userInstance = TJSON.decodeFromJsonNode<User>(jsonNode, User);
```

### streamDecodeAsync

**streamDecodeAsync(buffer: ArrayBuffer): Promise<ESObject>**

异步方法，将大文件数据反序列化为ESObject，当只关注部分数据而不想构造业务对象时使用。

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `buffer` | `ArrayBuffer` | 是 | JSON缓冲区buffer |

**返回值：** `Promise<ESObject>`

**示例：**

```extendtypescript
// 大文件buffer
const buffer = new ArrayBuffer();
TJSON.streamDecodeAsync(buffer)
  .then((data) => {
    const bigJsonFileInstance = data;
  });
```

## 核心接口 JsonNode

JsonNode对象创建方式，使用`TJSON.parseToJsonNodeFromBuffer`方法解码JSON字符串，使用如下：
```extendtypescript
const jsonObjectStr = '{\n' +
  '\t\t"name": "kennen",\n' +
  '\t\t"age": 25,\n' +
  '\t\t"address": {\n' +
  '\t\t\t"city": "Wuhan"\n' +
  '\t\t}\n' +
  '}';

const jsonPrimitiveStr = '"Hello, World!"';

const jsonArrayStr = '[\n' +
  '\t\t"apple",\n' +
  '\t\t1234,\n' +
  '\t\t{\n' +
  '\t\t\t"color": "orange"\n' +
  '\t\t}\n' +
  ']';
const jsonNullStr = 'null';
// 默认使用JSON对象
const currentJsonStr = jsonObjectStr; // jsonObjectStr 或 jsonPrimitiveStr 或 jsonArrayStr
this.jsonNode = TJSON.parseToJsonNodeFromBuffer(buffer.from(currentJsonStr).buffer);
```

### JsonNodeType

JsonNodeType是JsonNode类型枚举，用于获取JSONNode的具体类型。

**枚举值**

| 枚举值 | 说明 |
|--------|------|
| `JSON_OBJECT` | object类型 |
| `JSON_ARRAY` | array类型 |
| `JSON_PRIMITIVE` | primitive类型 |
| `JSON_NULL` | null类型 |

### PrimitiveType

PrimitiveType是JsonPrimitive类型枚举，用于获取JsonPrimitive的具体类型。

**枚举值**

| 枚举值 | 说明 |
|--------|------|
| `PRIMITIVE_STRING` | string类型 |
| `PRIMITIVE_NUMBER` | number类型 |
| `PRIMITIVE_BIGINT` | bigint类型 |
| `PRIMITIVE_BOOLEAN` | bool类型 |

### at

**at(pointer: string): JsonNode**

json pointer搜索，仅JsonObject、JsonArray类型可使用。

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `pointer` | `string` | 是 | 要检索的key值 |

**返回值：** `JsonNode`

**示例：**

```extendtypescript
const rootNode = TJSON.parseToJsonNodeFromString(jsonObjectStr);
const addressNode = rootNode.at('/address');
```

### exists

**exists(): boolean**

判断JsonNode值是否存在

**参数：** 无

**返回值：** `boolean` 值为NULL时返回false，其余均为true

**示例：**

```extendtypescript
const rootNode = TJSON.parseToJsonNodeFromString(jsonObjectStr);
const nodeExists = rootNode.exists();
```

### jsonPrimitive

**jsonPrimitive(): JsonPrimitive**

将JsonNode转换为JsonPrimitive

**参数：** 无

**返回值：** `JsonPrimitive` 类型匹配时返回JsonPrimitive；类型不匹配时抛异常

**示例：**

```extendtypescript
const rootNode = TJSON.parseToJsonNodeFromString(jsonObjectStr);
const jsonPrimitive = rootNode.jsonPrimitive();
```

### jsonObject

**jsonObject(): JsonObject**

将JsonNode转换为JsonObject。

**参数：** 无

**返回值：** `JsonObject` - 类型匹配时返回 JsonObject；类型不匹配时抛异常

**示例：**

```extendtypescript
const rootNode = TJSON.parseToJsonNodeFromString(jsonObjectStr);
const jsonObject = rootNode.jsonObject();
```

### jsonArray

**jsonArray(): JsonArray**

将JsonNode转换为JsonArray。

**参数：** 无

**返回值：** `JsonArray` - 类型匹配时返回 JsonArray；类型不匹配时抛异常

**示例：**

```extendtypescript
const rootNode = TJSON.parseToJsonNodeFromString(jsonArrayStr);
const jsonArray = rootNode.jsonArray();
```

### jsonNull

**jsonNull(): JsonNull**

将JsonNode转换为JsonNull。

**参数：** 无

**返回值：** `JsonNull` - 类型匹配时返回 JsonNull；类型不匹配时抛异常

**示例：**

```extendtypescript
const rootNode = TJSON.parseToJsonNodeFromString(jsonNullStr);
const jsonNull = rootNode.jsonNull();
```

### toESObject

**toESObject(): ESObject**

将JsonNode反序列化为ESObject

**参数：** 无

**返回值：** `ESObject`

**示例：**

```extendtypescript
const objectNode = TJSON.parseToJsonNodeFromString(jsonObjectStr);
const jsonESObject = objectNode.toESObject();
```

## JsonObject

### has

**has(key: string): boolean**

JsonObject中是否有该key值

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `key` | `string` | 是 | 要检索的key值 |

**返回值：** `boolean`

**示例：**

```extendtypescript
const objectNode = TJSON.parseToJsonNodeFromString(jsonObjectStr);
const hasKey: boolean = objectNode.has('name');
```

### get

**get(key: string): JsonNode**

获取该key值对应的JsonNode

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `key` | `string` | 是 | 要检索的key值 |

**返回值：** `JsonNode`

**示例：**

```extendtypescript
const objectNode = TJSON.parseToJsonNodeFromString(jsonObjectStr);
const nameNode: JsonNode = objectNode.get('name');
```

### keys()

**keys(): IterableIterator<string>**

获取JsonObject的所有key值的迭代器集合

**参数：** 无

**返回值：** `IterableIterator<string>`

**示例：**

```extendtypescript
const objectNode = TJSON.parseToJsonNodeFromString(jsonObjectStr);
const keys = jsonObjectNode.keys();
const firstKey: string = keys.next().value;
```

### values()

**values(): IterableIterator<JsonNode>**

获取JsonObject的所有子JsonNode值的迭代器集合

**参数：** 无

**返回值：** `IterableIterator<JsonNode>`

**示例：**

```extendtypescript
const objectNode = TJSON.parseToJsonNodeFromString(jsonObjectStr);
const values = jsonObjectNode.values();
const firstNode: JsonNode = values.next().value;
```

### entries()

**entries(): IterableIterator<[string, JsonNode]>**

获取JsonObject的所有[key,JsonNode]组合的迭代器集合

**参数：** 无

**返回值：** `IterableIterator<[string, JsonNode]>`

**示例：**

```extendtypescript
const objectNode = TJSON.parseToJsonNodeFromString(jsonObjectStr);
const entries = objectNode.entries();
const firstEntry = entries.next().value;
const firstKey: string = firstEntry[0];
const firstNode: JsonNode = firstEntry[1];
```

### forEach()

**forEach(callbackfn: (value: JsonNode, index: number) => void): void**

遍历所有的子JsonNode对象

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `callbackfn` | `(value: JsonNode, index: number) => void` | 是 | 遍历的回调函数 |

**返回值：** `void`

**示例：**

```extendtypescript
const objectNode = TJSON.parseToJsonNodeFromString(jsonObjectStr);
objectNode.forEach((value: JsonNode, index: number) => {
  console.log('index :' + index);
  let jsonNode = value;
});
```

## JsonArray

### get

**get(index: number): JsonNode**

获取某个索引的JsonNode对象

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `index` | `number` | 是 | 索引值 |

**返回值：** `JsonNode`

**示例：**

```extendtypescript
const arrayNode = TJSON.parseToJsonNodeFromString(jsonArrayStr);
const arrayNode0: JsonNode = arrayNode.get(0);
```

### getCapacity

**getCapacity(): number**

获取JsonArray的容量

**参数：** 无

**返回值：** `number`

**示例：**

```extendtypescript
const arrayNode = TJSON.parseToJsonNodeFromString(jsonArrayStr);
const arrayCapacity: number = arrayNode.getCapacity();
```

### values()

**values(): IterableIterator<JsonNode>**

获取JsonArray的所有子JsonNode值的迭代器集合

**参数：** 无

**返回值：** `IterableIterator<JsonNode>`

**示例：**

```extendtypescript
const arrayNode = TJSON.parseToJsonNodeFromString(jsonArrayStr);
const values = arrayNode.values();
const firstNode: JsonNode = values.next().value;
```

### entries()

**entries(): IterableIterator<[index, JsonNode]>**

获取JsonArray的所有[index,JsonNode]组合的迭代器集合

**参数：** 无

**返回值：** `IterableIterator<[index, JsonNode]>`

**示例：**

```extendtypescript
const arrayNode = TJSON.parseToJsonNodeFromString(jsonArrayStr);
const entries = arrayNode.entries();
const firstEntry = entries.next().value;
const index: number = firstEntry[0];
const firstNode: JsonNode = firstEntry[1];
```

### forEach()

**forEach(callbackfn: (value: JsonNode, index: number) => void): void**

遍历所有的子JsonNode对象

**参数：**

| 参数名 | 类型 | 必填 | 说明 |
|--------|------|------|------|
| `callbackfn` | `(value: JsonNode, index: number) => void` | 是 | 遍历的回调函数 |

**返回值：** `void`

**示例：**

```extendtypescript
const arrayNode = TJSON.parseToJsonNodeFromString(jsonArrayStr);
arrayNode.forEach((value: JsonNode, index: number) => {
  console.log('index :' + index);
  let jsonNode = value;
});
```

## 错误码
### TurboTransJSON框架ArkTS错误码
| 错误码 | 枚举 | 英文描述 | 中文描述 | 场景 |
| -- | -- | -- | -- | -- |
| 1000 | INTERNAL_ERROR | Internal Error. | 内部错误. | 全体场景 |
| 1001 | DUPLICATED_SERIAL_NAME | Duplicated serial name detected during registration. | 注册期间检测到重复的序列化名称. | 注册期间 |
| 1002 | TYPE_INFO_NOT_SPECIFIED | No type information was provided for type without a constructor (e.g. primitive types) during serialization. | 序列化无构造器的类型(如基础类型)的值时, 未指定其类型信息. | 调用encodeToString等方法时 |
| 1003 | GENERIC_PARAMETER_TYPE_INFO_INSUFFICIENT | Insufficient type information for generic parameters. | 泛型参数类型信息不完整. | 调用encodeToString/decodeFromString等方法时 |
| 1004 | SERIALIZER_ENTRY_NOT_REGISTERED | The serializer entry for specific type is not registered. | 指定类型的序列化器入口未注册. | 解析序列化器时 |
| 1005 | DUPLICATED_SERIAL_DESCRIPTOR_ELEMENT_NAME | Duplicated serial descriptor element name detected during registration. | 注册期间检测到重复的序列化描述符的元素名称. | 序列化器中构建序列化描述符时 |
| 1100 | INVALID_ENUM_VALUE | Encounter invalid enum value during serialization. | 序列化时遇到了无效的枚举值. | 序列化枚举类型时 |
| 1101 | INVALID_ENUM_MEMBER | Encounter invalid enum member during deserialization. | 反序列化时遇到了无效的枚举成员. | 反序列化枚举类型时 |
| 1110 | MAP_KEY_TYPE_MISMATCH | Map key type mismatch during deserialization | 反序列化时Map的键类型不匹配. | 反序列化Map时 |
| 1111 | INVALID_MAP_KEY_TYPE | Cannot encode or decode a non-primitive kind key when `allowStructureMapKey` option is off. | 当`allowStructureMapKey`选项未启用时, 无法编解码非基础类型序列化类别的键. | 序列化/反序列化Map时 |
| 1112 | ENCODE_TUPLE_SERIALIZER_COUNT_MISMATCH | Indicates that the number of elements in the tuple data to be serialized exceeds the number of available element serializers in the tuple serializer. | 序列化元祖数据时, 元祖数据的元素数量超过了元祖序列化器中的元素序列化器数量. | 序列化元祖时 |
| 1113 | DECODE_TUPLE_SERIALIZER_COUNT_MISMATCH | Indicating that the number of elements in the serialized tuple data exceeds the number of available element serializers in the tuple serializer. | 反序列化元祖数据时, 元祖的序列化数据中的元素数量超过了元祖序列化器中的元素序列化器数量. | 反序列化元祖时 |
| 1201 | DECODE_INVALID_VALUE_FOR_BIGINT_CONVERSION | Indicates the decoded value cannot be converted to `bigint` despite having a compatible type. | 说明要解码的值的无法转换为`bigint`, 即使该值的类型可能可以转换为`bigint`. | 反序列化时 |
| 1200 | DECODE_TYPE_MISMATCH | Indicating that the decoding value's type does not match the expected type when `verifyDecodingType` option is on. | 说明当`verifyDecodingType`选项启用时, 要解码的值的类型与预期类型不匹配. | 反序列化验证类型时 |
| 1210 | ENCODE_TYPE_MISMATCH | Indicating that the encoding value's type does not match the expected type when `verifyEncodingType` option is on. | 说明当`verifyEncodingType`选项启用时, 要编码的值的类型与预期类型不匹配. | 序列化验证类型时 |
| 1300 | UNREGISTERED_SUBTYPE | Sub type is not registered within the scope of polymorphic root type. | 子类型未在多态根类型范围下注册. | 多态序列化/反序列化时 |
| 1301 | POLYMORPHIC_SERIALIZATION_ON_NON_CLASS_SERIALIZED_DATA | Cannot add polymorphic type mark on non-object serialized data during serialization. | 序列化时无法在非对象序列化数据上添加多态类型标记. | 多态序列化时 |
| 1302 | POLYMORPHIC_DESERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA | Cannot read polymorphic type mark on non-object serialized data during deserialization. | 反序列化时无法从非对象序列化数据上读取多态类型标记. | 多态反序列化时 |
| 1303 | POLYMORPHIC_TYPE_MARK_MISSING | Polymorphic type mark is missing in the serialized data during deserialization. | 反序列化时多态类型标记在序列化数据中缺失. | 多态反序列化时 |
| 1304 | INVALID_POLYMORPHIC_TYPE_MARK | Polymorphic type mark is not valid. | 多态类型标记无效. | 多态反序列化时 |
| 1400 | INVALID_UNION_TYPE_VALUE | Invalid union type value detected during serialization or deserialization. | 序列化/反序列化时检测到无效的联合类型值. | 联合类型序列化/反序列化时 |
| 1401 | NO_VALID_UNION_TYPE_MEMBER | Cannot process with any member of the union type during serialization or deserialization. | 序列化/反序列化时无法以联合类型的任一成员处理值. | 联合类型序列化/反序列化时 |
| 1402 | UNION_TYPE_MARK_MISSING | Union type mark is missing in the serialized data. | 联合类型标记在序列化数据中缺失. | 联合类型反序列化时 |
| 1403 | UNION_TYPE_MARK_UNREGISTERED | Serializer entry for union type mark value is not registered. | 联合类型标记的序列化器入口未注册. | 联合类型反序列化时 |
| 1404 | UNION_TYPE_MARK_NOT_VALID | Cannot deserialize union type mark value's corresponding type via union type. | 无法以联合类型反序列化联合类型标记对应的类型. | 联合类型反序列化时 |
| 1500 | CANNOT_BEGIN_STRUCTURE_ON_NON_STRUCTURE_KIND | Cannot begin structure on a non-structure kind during deserialization in `strict` mode. | 严格模式反序列化时, 无法在非结构化序列化类型上开启结构. | 严格模式反序列化时 |
| 1501 | ENCOUNTER_UNKNOWN_KEY | Encountered unknown key during deserialization in `strict` mode when `ignoreUnknownKeys` option is off. | 严格模式反序列化时, 当`ignoreUnknownKeys`选项未开启时, 遇到了未知的键. | 严格模式反序列化时 |
| 1502 | MISSING_REQUIRED_PROPERTY | Required property is not found in serialized data during deserialization in `strict` mode. | 严格模式反序列化时, 序列化数据中缺失必须的属性. | 严格模式反序列化时 |
| 1600 | CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT | Cannot convert a non-generated sendable object to origin class object. | 无法将一个非生成的sendable对象转换为原始class对象. | 调用toOrigin方法时 |

### TurboTransJSON框架Native错误码
| 错误码| 枚举 | 英文描述  | 中文描述|
|--|--|--| -- |
| 2001 | napi_invalid_arg | Invalid argument passed to function. | 传递给函数的参数无效。 |
| 2002 | napi_object_expected | Expected object but received a different type. | 期望获取对象，但实际获取其它类型。 |
| 2003 | napi_string_expected | Expected string but got different type. | 期望获取字符串，但实际获取其它类型。 |
| 2004 | napi_name_expected | Expected string or Symbol for property name. | 属性名应为字符串或 Symbol。 |
| 2005 | napi_function_expected | Expected function but got different type. | 期望获取函数，但实际获取其它类型。 |
| 2006 | napi_number_expected | Expected number but got different type. | 期望获取数值，但实际获取其它类型。 |
| 2007 | napi_boolean_expected | Expected boolean but got different type. | 期望获取布尔值，但实际获取其它类型。 |
| 2008 | napi_array_expected | Expected array but got different type. | 期望获取数组，但实际获取其它类型。 |
| 2009 | napi_generic_failure | Unspecified generic failure. | 未指定的一般性错误。 |
| 2010 | napi_pending_exception | An exception is already pending. | 已有一个异常正在等待处理。 |
| 2011 | napi_cancelled | Asynchronous operation was cancelled. | 异步操作已被取消。 |
| 2012 | napi_escape_called_twice | Called napi_escape_handle twice on same handle. | 对同一个句柄重复调用了 napi_escape_handle。 |
| 2013 | napi_handle_scope_mismatch | Handle scope mismatch detected. | 检测到句柄作用域不匹配。 |
| 2014 | napi_callback_scope_mismatch | Callback scope mismatch detected. | 检测到回调作用域不匹配。 |
| 2015 | napi_queue_full | Work queue is full. | 工作队列已满。 |
| 2016 | napi_closing | Environment is closing and cannot complete operation. | 环境正在关闭，无法完成操作。 |
| 2017 | napi_bigint_expected | Expected BigInt but got different type. | 期望获取大数，但实际获取其它类型。 |
| 2018 | napi_date_expected | Expected Date object but got different type. | 期望获取Date，但实际获取其它类型。 |
| 2019 | napi_arraybuffer_expected | Expected ArrayBuffer but got different type. | 期望获取ArrayBuffer，但实际获取其它类型。 |
| 2020 | napi_detachable_arraybuffer_expected | Expected detachable ArrayBuffer. | 期望一个可分离的 ArrayBuffer。 |
| 2021 | napi_would_deadlock | Operation would cause deadlock. | 操作会导致死锁。 |
| 2022 | napi_create_ark_runtime_too_many_envs | Exceeded maximum allowed environments. | 已超过允许的最大环境数量。 |
| 2023 | napi_create_ark_runtime_only_one_env_per_thread | Only one environment per thread allowed. | 每个线程只允许一个环境。 |
| 2024 | napi_destroy_ark_runtime_env_not_exist | Environment does not exist for destruction. | 要销毁的环境不存在。 |
| 2025 | NAPI_PARAM_NUMBER_ERROR | Native input param number error. | 输入参数数量错误。 |
| 2026 | NAPI_PARAM_TYPE_ERROR | Expected param type error. | 参数类型错误。 |
| 2027 | NAPI_INVALID_RAW_STR | The error occurs when parsing a raw string that represents a number. | 在解析表示数字的原始字符串时发生错误。 |
| 2028 | MEMCPY_S_ERROR | Call memcpy_s failed. | memcpy_s调用失败。 |
| 2029 | SPRINTF_S_ERROR | Call sprintf_s failed. | sprintf_s调用失败。 |
| 2030 | NO_YYJSON_ERROR_JSON_STR_INVALID | Input JSON string is invalid. | 输入的JSON字符串无效。 |
| 2031 | NO_YYJSON_ERROR_PARAM_INVALID | An invalid parameter was provided to the function. | 传递给函数的参数无效。 |
| 2032 | NO_YYJSON_ERROR_MEMORY_FAILED | Memory allocation failed during the operation. | 内存分配失败。 |
| 2201 | YYJSON_READ_ERROR_INVALID_PARAMETER | Invalid parameter. | 参数无效。 |
| 2202 | YYJSON_READ_ERROR_MEMORY_ALLOCATION | Memory allocation failed. | 内存分配失败。 |
| 2203 | YYJSON_READ_ERROR_EMPTY_CONTENT | Input JSON string is empty. | 输入JSON字符串为空。 |
| 2204 | YYJSON_READ_ERROR_UNEXPECTED_CONTENT | Unexpected content after document. | 文档结束后出现意外内容。 |
| 2205 | YYJSON_READ_ERROR_UNEXPECTED_END | Unexpected end of input, the parsed part is valid. | 输入意外结束，但已解析的部分是有效的。 |
| 2206 | YYJSON_READ_ERROR_UNEXPECTED_CHARACTER | Unexpected character inside the document. | 文档中出现了意外字符。 |
| 2207 | YYJSON_READ_ERROR_JSON_STRUCTURE | Invalid JSON structure. | 无效的JSON结构。 |
| 2208 | YYJSON_READ_ERROR_INVALID_COMMENT | Invalid comment. | 无效注释。 |
| 2209 | YYJSON_READ_ERROR_INVALID_NUMBER | Invalid number. | 无效的数字。 |
| 2210 | YYJSON_READ_ERROR_INVALID_STRING | Invalid string. | 无效的字符串。 |
| 2211 | YYJSON_READ_ERROR_LITERAL | Invalid JSON literal. | 无效的JSON字面量。 |
| 2212 | YYJSON_READ_ERROR_FILE_OPEN | Failed to open a file. | 文件打开失败。 |
| 2213 | YYJSON_READ_ERROR_FILE_READ | Failed to read a file. | 文件读写失败。 |
| 2214 | YYJSON_READ_ERROR_MORE | Incomplete input during incremental parsing. | 增量解析过程中输入不完整。 |
| 2215 | YYJSON_CREATE_STATE_FAILED | Create yyjson_incr_state failed. | 创建yyjson_incr_state失败。 |
| 2216 | YYJSON_CREATE_DOC_FAILED | Create yyjson_doc failed. | 创建yyjson_doc失败。 |
| 2217 | YYJSON_DOC_TO_JSON_ERROR | Write a document to JSON string failed. | 将文档写入 JSON 字符串失败。 |
| 2218 | YYJSON_INCR_READ_FAILED | IncrRead failed. The JSON file is incomplete. | 增量读取失败。JSON 文件不完整。 |
# TurboTransJSON 接口和属性列表

## TJSON序列化接口

TJSON 是 TurboTransJSON 框架的核心序列化接口，提供以下功能特性：

- 支持对象与JSON字符串/缓冲区的双向转换
- 支持异步操作与大文件流式处理
- 提供灵活的配置选项控制序列化行为
- 集成JsonNode中间结构实现细粒度数据操作

### TJSONOptions

TJSON的序列化配置参数

| 属性名 | 类型 | 必填 | 影响阶段 | 说明 | 默认值 |
|--------|------|------|----------|------|------|
| `explicitNulls` | `boolean` | 否 | 序列化 | 为true时，null值会被编码到JSON字符串中 | `true` |
| `ignoreUnkownKeys` | `boolean` | 否 | 反序列化 | 为true时，反序列化时会忽略序列化数据中不存在于类型中的属性<br/>注意：仅在`strict`模式下有效，在`performance`模式下，效果相当于恒为`true` | `false` |
| `verifyType` | `boolean` | 否 | 反序列化 | 反序列化时是否启用类型检查 | `false` |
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
      ignoreUnkownKeys: true,
      verifyType: false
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
      ignoreUnkownKeys: true,
      verifyType: false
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
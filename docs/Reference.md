# TurboTransJSON 接口和属性列表

[ITJSON](#核心接口itjson) 是 TurboTransJSON 框架的核心接口，提供以下功能特性：

- 支持对象与JSON字符串/缓冲区的双向转换
- 支持异步操作与大文件流式处理
- 提供灵活的配置选项控制序列化行为
- 集成JsonNode中间结构实现细粒度数据操作

下述示例提供了两种获取ITJSON实例的方法

```extendtypescript
// 方式一，直接从TurboTransJSON库内引入
import { TJSON } from '@hadss/turbo-trans-json';

// 方式二，通过调用json方法获取
import { json, ITJSON } from '@hadss/turbo-trans-json';

const tjson: ITJSON = json({
  verifyDecodingType: true,
  //...
})
```

通过`json`方法用来获取`ITJSON`实例，可以通过`options`
参数控制序列化和反序列化过程中的校验规则，具体参数说明请查看[TJSONOptions](#TJSONOptions)。

> **前置条件**
> ：涉及自定义类的序列化和反序列化，需要通过注解的方式标识相关类以及属性，同时需要引入[TurboTransPlugin插件](./PluginConfig.md)。

## 注解使用指导

TurboTrans框架提供了类和属性的注解，相关注解使用需要在文件内提前引入：

```extendtypescript
import { Serializable, SerialName, Required, Transient } from '@hadss/turbo-trans-core';
```

### @Serializable序列化注解

Serializable注解使用在实体类`class`上，且类需要添加`export`关键字，用于将类标记为可序列化，使其可以通过TurboTransPlugin插件生成代码并进行序列化。
同时Serializable也可以使用在属性上面，当在属性上使用时，参数设置仅`with`属性有效，用于配置属性的自定义序列化规则。

**参数：**

| 参数名       | 类型                    | 必填 | 说明      |
|-----------|-----------------------|----|---------|
| `options` | `SerializableOptions` | 是  | 序列化配置参数 |

**SerializableOptions属性：**

| 属性名                   | 类型                          | 必填 | 说明                                  |
|-----------------------|-----------------------------|----|-------------------------------------|
| `with`                | `SerializerEntry<ESObject>` | 否  | 指定使用的序列化器入口，默认使用自动生成的序列化器入口         |
| `generateSendable`    | `boolean`                   | 否  | 用于指定是否生成sendable类，默认值为false         |
| `deserializationMode` | `'performance' \| 'strict'` | 否  | 反序列化模式，performance-性能优先，strict-验证优先 |

示例：

```extendtypescript
@Serializable({ generateSendable: true })
export class User {
  id: string = '';
  name: string = '';
  email: string = '';
  age: number = 0;
}
```

### @SerialName自定义字段名

@SerialName是一个属性注解，在已被@Serializable注解标记的类中使用，加了@SerialName注解的字段可以自定义属性名称

**参数：**

| 参数名    | 类型       | 必填 | 说明      |
|--------|----------|----|---------|
| `name` | `string` | 是  | 自定义属性名称 |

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

### @Required必须字段验证注解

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

### @Transient排除字段注解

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

## 核心接口ITJSON

下述方法中使用的User类型定义：

```extendtypescript
@Serializable({ generateSendable: true })
export class User {
  @SerialName({ name: 'name_alias' })
  name: string = 'ZhangSan';
  age: number = 20;
  @Transient()
  gender?: boolean;
  constructor(name: string, age: number, gender?: boolean) {
    this.name = name;
    this.age = age;
    this.gender = gender;
  }
}
```

### toString

**toString<T>(value: T, typeKey?: TypeKey<T>): string**

将业务对象序列化为JSON字符串

**参数：**

| 参数名       | 类型        | 必填 | 说明           |
|-----------|-----------|----|--------------|
| `value`   | `T`       | 是  | 序列化的对象，类型为泛型 |
| `typeKey` | `TypeKey` | 否  | 序列化的对象类型值    |

**返回值：** `string`

**示例：**

```extendtypescript
const user = new User('zhangsan', 18, false);
const userJson = TJSON.toString(user, User);
// 输出userJson '{"name_alias":"zhangsan","age":18}'
```

### toBuffer

**toBuffer<T>(value: T, typeKey?: TypeKey): ArrayBuffer**

将业务对象序列化为ArrayBuffer

**参数：**

| 参数名       | 类型        | 必填 | 说明           |
|-----------|-----------|----|--------------|
| `value`   | `T`       | 是  | 序列化的对象，类型为泛型 |
| `typeKey` | `TypeKey` | 否  | 序列化的对象类型值    |

**返回值：** `ArrayBuffer`

**示例：**

```extendtypescript
const user = new User('zhangsan', 18, false);
const userJsonArrayBuffer = TJSON.toBuffer(user, User);
// 输出userJsonArrayBuffer [object ArrayBuffer]
```

### fromString

**fromString<T>(jsonString: string, typeKey: TypeKey<T>): T**

将JSON字符串反序列化为业务对象

**参数：**

| 参数名          | 类型        | 必填 | 说明        |
|--------------|-----------|----|-----------|
| `jsonString` | `string`  | 是  | JSON字符串   |
| `typeKey`    | `TypeKey` | 否  | 反序列化的对象类型 |

**返回值：** `T` 泛型，具体为开发者传进来的类型

**示例：**

```extendtypescript
const user = new User('zhangsan', 18, false);
const userJson = TJSON.toString(user, User);
// 由于gender属性标记@Transient，序列化之后丢弃
const userInstance = TJSON.fromString<User>(userJson, User);
// 输出userInstance name: zhangsan, age: 18, gender: undefined
```

### fromBuffer

**fromBuffer<T>(buffer: ArrayBuffer, typeKey: TypeKey): T**

将JSON缓冲区反序列化为业务对象。

**参数：**

| 参数名       | 类型            | 必填 | 说明            |
|-----------|---------------|----|---------------|
| `buffer`  | `ArrayBuffer` | 是  | JSON缓冲区buffer |
| `typeKey` | `TypeKey`     | 否  | 反序列化的对象类型值    |

**返回值：** `T` 泛型，具体为开发者传进来的类型

**示例：**

```extendtypescript
const user = new User('zhangsan', 18, false);
const userJsonArrayBuffer = TJSON.toBuffer(user, User);
// 由于gender属性标记@Transient，序列化之后丢弃
const userInstance = TJSON.fromBuffer<User>(userJsonArrayBuffer, User);
// 输出userInstance name: zhangsan, age: 18, gender: undefined
```

### fromBufferAsync

**fromBufferAsync<T>(buffer: ArrayBuffer, typeKey: TypeKey): Promise<T>**

异步操作，将JSON缓冲区反序列化为业务对象

**参数：**

| 参数名       | 类型            | 必填 | 说明            |
|-----------|---------------|----|---------------|
| `buffer`  | `ArrayBuffer` | 是  | JSON缓冲区buffer |
| `typeKey` | `TypeKey`     | 否  | 反序列化的对象类型值    |

**返回值：** `Promise<T>`

**示例：**

```extendtypescript
const user = new User('zhangsan', 18, false);
const userJsonArrayBuffer = TJSON.toBuffer(user, User);
// 由于gender属性标记@Transient，序列化之后丢弃
TJSON.fromBufferAsync<User>(userJsonArrayBuffer, User)
  .then((data) => {
    const userInstance = data;
    // 输出userInstance name: zhangsan, age: 18, gender: undefined
  });
```

### toJsonNodeFromString

**toJsonNodeFromString(jsonStr: string): JsonNode**

JSON字符串创建JsonNode

**参数：**

| 参数名       | 类型       | 必填 | 说明      |
|-----------|----------|----|---------|
| `jsonStr` | `string` | 是  | JSON字符串 |

**返回值：** `JsonNode`

**示例：**

```extendtypescript
const user = new User('zhangsan', 18, false);
const userJson = TJSON.toString(user, User);
const jsonNodeObject = TJSON.toJsonNodeFromString(userJson);
// 输出JsonNode对象
```

### toJsonNodeFromBuffer

**toJsonNodeFromBuffer(buffer: ArrayBuffer): JsonNode**

JSON字符串创建JsonNode

**参数：**

| 参数名       | 类型       | 必填 | 说明      |
|-----------|----------|----|---------|
| `jsonStr` | `string` | 是  | JSON字符串 |

**返回值：** `JsonNode`

**示例：**

```extendtypescript
const user = new User('zhangsan', 18, false);
const userJsonArrayBuffer = TJSON.toBuffer(user, User);
const jsonNodeObject = TJSON.toJsonNodeFromBuffer(userJsonArrayBuffer);
// 输出JsonNode对象
```

### fromJsonNode

**fromJsonNode<T>(jsonNode: JsonNode, typeKey: TypeKey): T**

将JsonNode反序列化为业务对象。

**参数：**

| 参数名        | 类型         | 必填 | 说明         |
|------------|------------|----|------------|
| `jsonNode` | `JsonNode` | 是  | JSON节点对象   |
| `typeKey`  | `TypeKey`  | 否  | 反序列化的对象类型值 |

**返回值：** `T`

**示例：**

```extendtypescript
const user = new User('zhangsan', 18, false);
const userJson = TJSON.toString(user, User);

// 将json字符串转JsonNode对象
const jsonNodeObject = TJSON.toJsonNodeFromString(userJson);

// 将JsonNode对象反序列化为业务对象
const userInstance = TJSON.fromJsonNode<User>(jsonNode, User);
```

### toOrigin

**toOrigin<T>(generatedSendable: lang.ISendable): T**

将sendable对象转换为普通对象。

**参数：**

| 参数名                 | 类型               | 必填 | 说明         |
|---------------------|------------------|----|------------|
| `generatedSendable` | `lang.ISendable` | 是  | sendable对象 |

**返回值：** `T`

**示例：**

```extendtypescript
const user = new User('zhangsan', 18, false);

// 将普通user对象转换为sendable对象
const userSendable = user.toSendable();

// 将sendable对象转换为普通对象
const userObject = TJSON.toOrigin<User>(user);
```

## TJSONOptions

TJSON的序列化配置参数

| 属性名                  | 类型                  | 必填 | 影响阶段     | 说明                                                                                                                                                                                                                                                    | 默认值     |
|----------------------|---------------------|----|----------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|---------|
| `explicitNulls`      | `boolean`           | 否  | 序列化      | 为true时，null值会被编码到JSON字符串中                                                                                                                                                                                                                             | `true`  |
| `ignoreUnknownKeys`  | `boolean`           | 否  | 反序列化     | 为true时，反序列化时会忽略序列化数据中不存在于类中的属性<br/>注意：仅在`strict`模式下有效，在`performance`模式下，效果相当于恒为`true`                                                                                                                                                                 | `false` |
| `verifyEncodingType` | `boolean`           | 否  | 序列化      | 控制在序列化过程中是否验证实际值与其声明类型之间的类型兼容性，对于任何被序列化的值（例如类属性、独立值），会检查该值的类型是否与其声明的类型匹配                                                                                                                                                                              | `false` |
| `disableObjectReuse` | `boolean`           | 否  | 序列化      | 控制序列化期间是否允许序列化器直接重用源对象<br/>背景： 通常情况下，序列化器会创建一个新对象并将源对象中的值写入其中（考虑诸如 @SerialName 装饰器之类的配置）。对于非常简单的对象，序列化器可能会通过直接返回源对象（而不是创建新对象）来进行优化以减少开销。<br>此选项的目的： 当源类与状态变量机制（V1 和 V2）一起使用时，应禁用这种优化。在这种情况下重用源对象可能导致意外的序列化结果。将此选项设置为 true 可显式禁用该优化                    | `false` |
| `verifyDecodingType` | `boolean`           | 否  | 反序列化     | 控制在反序列化过程中是否验证类型兼容性，当属性的声明类型与序列化数据中的实际值冲突时：<br/>如果为 true：抛出 SerializationError 来指示类型不匹配。<br/>如果为 false：跳过验证（不抛出错误），允许属性保留不兼容的值                                                                                                                        | `false` |
| `coerceInputValues`  | `boolean`           | 否  | 反序列化     | 为true时，当序列化数据中的值与反序列化类中对应属性的类型不匹配时，尝试忽略序列化数据中的该值，使得该属性能够使用默认值，而不是抛出异常。<br/>例如：当类中属性的类型为枚举类型，序列化数据中的值为字符串类型，且值不存在于枚举中，可以忽略序列化数据中的值<br/>当类中属性的类型不可以undefined或者null，且序列化数据中值为null时，可以忽略序列化数据中的该值<br/>注意：仅在`strict`模式下有效，在`performance`模式下，效果相当于恒为`false` | `false` |
| `serializersModule`  | `SerializersModule` | 否  | 序列化/反序列化 | 设置上下文的Serializer/SerializerFactory和多态序列化的继承关系                                                                                                                                                                                                         | 空       |

## SerializersModule

通过`serializersModule`方法创建

**serializersModule(buildAction: (builder: SerializersModuleBuilder) => void): SerializersModule**

```extendtypescript
import { serializersModule } from '@hadss/turbo-trans-core';

const tjson = json({
  verifyDecodingType: true,
  serializersModule: serializersModule((builder: SerializersModuleBuilder) => {
    // SerialNameModel extends Person
    builder.polymorphic(Person, SerialNameModel);
  })
});
```

## SerializersModuleBuilder

是`serializersModule`方法中的回调函数参数类型，

| 方法                                                                           | 说明                                   |
|------------------------------------------------------------------------------|--------------------------------------|
| `contextual<T>(fixedTypeKey: FixedTypeKey, entry: SerializerEntry<T>): void` | 用来注册属性和自定义序列化器的对应关系                  |
| `polymorphic(baseClassKey: ClassKey, derivedClassKey: ClassKey): void`       | 声明类之间的继承关系                           |
| `include(module: SerializersModule): void`                                   | 结合其他serializersModule规则，生成新的Module规则 |

## TypeKey

序列化和反序列化时支持的类型参数。
当前支持的类型：`undefined`, `null`, `boolean`, `number`, `string`, `bigint`, `Tuple`, `Array`, `Set`, `Map`, `Record`,
`Decimal`, `Date`, `ArrayList`, `HashMap`, `HashSet`, `List`和自定义类型`Class`或`Class<TypeKey>`，以及上述类型的联合类型。

## 核心接口JsonNode

JsonNode对象创建方式，可以使用[ITJSON.toJsonNodeFromString](#toJsonNodeFromString)或[
ITJSON.toJsonNodeFromBuffer](#toJsonNodeFromBuffer)方法获取。

> 下述示例代码忽略`rootNode`对象（即JsonNode实例化对象）的获取，对象生成可以参考`ITJSON`相关接口。

### at

**at(pointer: string): JsonNode**

json pointer搜索，仅JsonObject、JsonArray类型可使用。

**参数：**

| 参数名       | 类型       | 必填 | 说明       |
|-----------|----------|----|----------|
| `pointer` | `string` | 是  | 要检索的key值 |

**返回值：** `JsonNode`

**示例：**

```extendtypescript
const addressNode = rootNode.at('/age');
```

### exists

**exists(): boolean**

判断JsonNode值是否存在

**参数：** 无

**返回值:** `boolean` ；值为`null`时返回`false`，其余均为`true`

**示例：**

```extendtypescript
const nodeExists = rootNode.exists();
```

### jsonPrimitive

**jsonPrimitive(): JsonPrimitive**

将JsonNode转换为JsonPrimitive

**参数：** 无

**返回值：** [`JsonPrimitive`](#JsonPrimitive) 类型匹配时返回JsonPrimitive；类型不匹配时抛异常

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
const jsonArray = rootNode.jsonArray();
```

### jsonNull

**jsonNull(): JsonNull**

将JsonNode转换为JsonNull。

**参数：** 无

**返回值：** `JsonNull` - 类型匹配时返回 JsonNull；类型不匹配时抛异常

**示例：**

```extendtypescript
const jsonNull = rootNode.jsonNull();
```

### jsonType

**jsonType(): JsonNodeType**

判断JsonNode节点类型

**参数：** 无

**返回值：** `JsonNodeType` - 返回节点的类型枚举值

**示例：**

```extendtypescript
const nodeType = rootNode.jsonType();
// 输出nodeType 0: JsonNodeType.JSON_OBJECT
if (nodeType === JsonNodeType.JSON_OBJECT) {
  // 处理对象类型节点
}
```

### toString

**toString(): string**

将JsonNode序列化为JSON字符串

**参数：** 无

**返回值：** `string` - 返回JSON格式的字符串

**示例：**

```extendtypescript
const jsonString = rootNode.toString();
// 输出 {"name_alias":"zhangsan","age":18}
```

### toBuffer

**toBuffer(): ArrayBuffer**

将JsonNode序列化为ArrayBuffer

**参数：** 无

**返回值：** `ArrayBuffer` - 返回包含JSON数据的缓冲区

**示例：**

```extendtypescript
const buffer = rootNode.toBuffer();
```

### toPlainObject

**toPlainObject(): ESObject;**

将JsonNode对象反序列化为ESObject

**参数：** 无

**返回值：** `ESObject`

**示例：**

```extendtypescript
const jsonESObject = objectNode.toESObject();
```

### toPlainObjectAsync

**toPlainObjectAsync(): Promise<ESObject>**

异步将JsonNode对象反序列化为ESObject

**参数：** 无

**返回值：** `Promise<ESObject>` - 返回一个Promise，解析为ESObject对象

**示例：**

```extendtypescript
rootNode.toPlainObjectAsync().then((obj) => {
  // 处理反序列化后的对象
});
```

## JsonNode子类

### JsonPrimitive

表示JSON中最基本的数据类型（如字符串、数字
布尔值）。

| 方法                                                                                  | 说明                        |
|-------------------------------------------------------------------------------------|---------------------------|
| `booleanOrThrow(): boolean`                                                         | 获取布尔值，如果无法转换则抛出异常         |
| `boolean(defaultValue: boolean \| undefined \| null): boolean \| undefined \| null` | 获取布尔值，如果无法转换则返回指定的默认值     |
| `numberOrThrow(): number`                                                           | 获取数值，如果无法转换则抛出异常          |
| `number(defaultValue: number \| undefined \| null): number \| undefined \| null`    | 获取数值，如果无法转换则返回指定的默认值      |
| `stringOrThrow(): string`                                                           | 获取字符串值，如果无法转换则抛出异常        |
| `string(defaultValue: string \| undefined \| null): string \| undefined \| null`    | 获取字符串值，如果无法转换则返回指定的默认值    |
| `bigintOrThrow(): bigint`                                                           | 获取bigint值，如果无法转换则抛出异常     | 
| `bigint(defaultValue: bigint \| undefined \| null): bigint \| undefined \| null`    | 获取bigint值，如果无法转换则返回指定的默认值 | 
| `PrimitiveType(): PrimitiveType`                                                    | 返回当前基本类型的枚举值              | 

### JsonObject

表示JSON对象数据类型（即键值对集合）。

| 方法                                                                  | 说明                |
|---------------------------------------------------------------------|-------------------|
| `has(key: string): boolean`                                         | 检查对象是否包含指定键       |
| `get(key: string): JsonNode`                                        | 根据键获取对应的 JsonNode |
| `keys(): IterableIterator<string>`                                  | 返回所有键的迭代器         |
| `values(): IterableIterator<JsonNode>`                              | 返回所有值的迭代器         |
| `entries(): IterableIterator<[string, JsonNode]>`                   | 返回键值对的迭代器         |
| `forEach(callbackfn: (value: JsonNode, key: string) => void): void` | 遍历对象中的每个键值对       |

### JsonArray

表示JSON数组的类型。

| 方法                                                                  | 说明             |
|---------------------------------------------------------------------|----------------|
| `get(index: number): JsonNode`                                      | 根据索引获取数组元素     |
| `getCapacity(): number`                                             | 获取数组长度         |
| `values(): IterableIterator<JsonNode>`                              | 返回数组元素的迭代器     |
| `entries(): IterableIterator<[number, JsonNode]>`                   | 返回索引和元素的键值对迭代器 |
| `forEach(callbackfn: (value: JsonNode, key: string) => void): void` | 遍历数组中的每个元素     |

### JsonNull

一种特殊的数据类型，表示值为null。当通过`JsonNode.at`获取的节点不存在时，返回的JsonNode对象实际为JsonNull。

## JsonNodeType

JsonNodeType是JsonNode类型枚举，用于获取JsonNode的具体类型。

**枚举值**

| 枚举值              | 说明          |
|------------------|-------------|
| `JSON_OBJECT`    | object类型    |
| `JSON_ARRAY`     | array类型     |
| `JSON_PRIMITIVE` | primitive类型 |
| `JSON_NULL`      | null类型      |

## PrimitiveType

PrimitiveType是JsonPrimitive类型枚举，用于获取JsonPrimitive的具体类型。

**枚举值**

| 枚举值                 | 说明        |
|---------------------|-----------|
| `PRIMITIVE_STRING`  | string类型  |
| `PRIMITIVE_NUMBER`  | number类型  |
| `PRIMITIVE_BIGINT`  | bigint类型  |
| `PRIMITIVE_BOOLEAN` | boolean类型 |

## ITSerializable接口
ITSerializable接口实现由TurboTrans插件自动生成，通过给自定义类添加@Serializable注解，在编译之后会在`src/generted`目录，根据原始类生成一个类实现ITSerializable接口；
该接口提供两个方法。
> **注意:** 下述方法调用需要先通过插件编译`@Serializable`注解生成新的类之后调用
### toJson
**toString(typeKey?: TypeKey): string**

**参数：** TypeKey 可选，当传入typeKey与实际类不一致时，会抛异常

**返回值：** `string` - 返回JSON字符串

**示例：**

```extendtypescript
// user对象时前面通过@Serializable注解User类之后创建的实例
const userStr = user.toJson();
```

### toSendable
**toSendable(): lang.ISendable | undefined**

**参数：** 无

**返回值：** `lang.ISendable | undefined` - 返回普通对象对应的sendable对象，当没有配置`@Serializable`的generateSendable时，返回`undefined`

**示例：**

```extendtypescript
// user对象时前面通过@Serializable注解User类之后创建的实例
const userSendable = user.toSendable();
```

## 规格说明与使用限制

> **规格限制**：使用注解形式标记自定义类时，需要把类的定义和ITJSON接口使用进行需要拆成两个文件定义。<br>
> **原因说明**: 使用注解方式标记的类，通过插件在编译期对应模块的`src/generted`目录下，根据原始类结构生成同名类；同时ITJSON相关序列化接口使用的类型参数
`typeKey`对应的import
> 路径会由插件进行重写指向由插件生成的类；为避免ITJSON相关序列化接口的`typeKey`
> 参数异常，导致序列化失败，需要将@Serializable注解的类和实际使用从文件上分开，生成import关系。

## 反序列化模式

为解决反序列化时的性能开销，针对可序列化类在编译期提供性能模式和严格模式两种类型，该模式通过以下两种方式指定，未配置时默认采用性能模式：

1. 序列化插件配置，参考[插件基础配置](docs/PluginConfig.md#41-基础配置)，通过 `deserializationMode` 参数配置
2. 序列化注解配置，参考[序列化注解 @Serializable](docs/Reference.md#serializable序列化注解)，通过 `deserializationMode`
   参数配置

序列化插件提供严格模式和性能模式两种模板，通过上述配置，影响编译期间序列化类的模版生成；间接影响JSON字符串的反序列化过程。

### 严格模式

在严格模式下，会严格校验JSON字符串和反序列化类的属性对应关系：

- 当序列化数据中的字段在反序列化类中不存在时，反序列化过程中会抛出异常，错误信息如下：

```shell
code: 1501
message: 'Encounter unknown property `%s` when deserialize `%s`.'
```

针对严格模式下可能出现的上述异常，通过设置初始化 `json` 对象配置 `ignoreUnkownKeys` 为 `true`
处理，参考[TJSON序列化参数配置](docs/Reference.md#tjsonoptions)

- 当反序列化类定义的非空且不存在默认值的属性，在序列化数据中不存在时，反序列化过程中也会抛出异常，错误信息如下：

```shell
code: 1502
message: 'Missing required properties `%s` when deserialize `%s`.'
```

该异常无法通过其它手段消除，建议在定义可序列化类时，根据实际数据定义属性是否可空。

### 性能模式

性能模式下，在反序列化过程中，不会校验序列化数据和序列化类中属性的一一对应关系，会通过遍历序列化类的属性方式，取序列化数据中对应数据，当取出数据为空时，采用类中定义的默认值。

## 错误码

### TurboTransJSON框架ArkTS错误码

| 错误码  | 枚举                                                                    | 英文描述                                                                                                                                                  | 中文描述                                              | 场景                                    |
|------|-----------------------------------------------------------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------|---------------------------------------------------|---------------------------------------|
| 1000 | INTERNAL_ERROR                                                        | Internal Error.                                                                                                                                       | 内部错误.                                             | 全体场景                                  |
| 1001 | DUPLICATED_SERIAL_NAME                                                | Duplicated serial name detected during registration.                                                                                                  | 注册期间检测到重复的序列化名称.                                  | 注册期间                                  |
| 1002 | TYPE_INFO_NOT_SPECIFIED                                               | No type information was provided for type without a constructor (e.g. primitive types) during serialization.                                          | 序列化无构造器的类型(如基础类型)的值时, 未指定其类型信息.                   | 调用encodeToString等方法时                  |
| 1003 | GENERIC_PARAMETER_TYPE_INFO_INSUFFICIENT                              | Insufficient type information for generic parameters.                                                                                                 | 泛型参数类型信息不完整.                                      | 调用encodeToString/decodeFromString等方法时 |
| 1004 | SERIALIZER_ENTRY_NOT_REGISTERED                                       | The serializer entry for specific type is not registered.                                                                                             | 指定类型的序列化器入口未注册.                                   | 解析序列化器时                               |
| 1005 | DUPLICATED_SERIAL_DESCRIPTOR_ELEMENT_NAME                             | Duplicated serial descriptor element name detected during registration.                                                                               | 注册期间检测到重复的序列化描述符的元素名称.                            | 序列化器中构建序列化描述符时                        |
| 1100 | INVALID_ENUM_VALUE                                                    | Encounter invalid enum value during serialization.                                                                                                    | 序列化时遇到了无效的枚举值.                                    | 序列化枚举类型时                              |
| 1101 | INVALID_ENUM_MEMBER                                                   | Encounter invalid enum member during deserialization.                                                                                                 | 反序列化时遇到了无效的枚举成员.                                  | 反序列化枚举类型时                             |
| 1110 | MAP_KEY_TYPE_MISMATCH                                                 | Map key type mismatch during deserialization                                                                                                          | 反序列化时Map的键类型不匹配.                                  | 反序列化Map时                              |
| 1111 | INVALID_MAP_KEY_TYPE                                                  | Cannot encode or decode a non-primitive kind key when `allowStructureMapKey` option is off.                                                           | 当`allowStructureMapKey`选项未启用时, 无法编解码非基础类型序列化类别的键. | 序列化/反序列化Map时                          |
| 1112 | ENCODE_TUPLE_SERIALIZER_COUNT_MISMATCH                                | Indicates that the number of elements in the tuple data to be serialized exceeds the number of available element serializers in the tuple serializer. | 序列化元祖数据时, 元祖数据的元素数量超过了元祖序列化器中的元素序列化器数量.           | 序列化元祖时                                |
| 1113 | DECODE_TUPLE_SERIALIZER_COUNT_MISMATCH                                | Indicating that the number of elements in the serialized tuple data exceeds the number of available element serializers in the tuple serializer.      | 反序列化元祖数据时, 元祖的序列化数据中的元素数量超过了元祖序列化器中的元素序列化器数量.     | 反序列化元祖时                               |
| 1201 | DECODE_INVALID_VALUE_FOR_BIGINT_CONVERSION                            | Indicates the decoded value cannot be converted to `bigint` despite having a compatible type.                                                         | 说明要解码的值的无法转换为`bigint`, 即使该值的类型可能可以转换为`bigint`.    | 反序列化时                                 |
| 1200 | DECODE_TYPE_MISMATCH                                                  | Indicating that the decoding value's type does not match the expected type when `verifyDecodingType` option is on.                                    | 说明当`verifyDecodingType`选项启用时, 要解码的值的类型与预期类型不匹配.   | 反序列化验证类型时                             |
| 1210 | ENCODE_TYPE_MISMATCH                                                  | Indicating that the encoding value's type does not match the expected type when `verifyEncodingType` option is on.                                    | 说明当`verifyEncodingType`选项启用时, 要编码的值的类型与预期类型不匹配.   | 序列化验证类型时                              |
| 1300 | UNREGISTERED_SUBTYPE                                                  | Sub type is not registered within the scope of polymorphic root type.                                                                                 | 子类型未在多态根类型范围下注册.                                  | 多态序列化/反序列化时                           |
| 1301 | POLYMORPHIC_SERIALIZATION_ON_NON_CLASS_SERIALIZED_DATA                | Cannot add polymorphic type mark on non-object serialized data during serialization.                                                                  | 序列化时无法在非对象序列化数据上添加多态类型标记.                         | 多态序列化时                                |
| 1302 | POLYMORPHIC_DESERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA             | Cannot read polymorphic type mark on non-object serialized data during deserialization.                                                               | 反序列化时无法从非对象序列化数据上读取多态类型标记.                        | 多态反序列化时                               |
| 1303 | POLYMORPHIC_TYPE_MARK_MISSING                                         | Polymorphic type mark is missing in the serialized data during deserialization.                                                                       | 反序列化时多态类型标记在序列化数据中缺失.                             | 多态反序列化时                               |
| 1304 | INVALID_POLYMORPHIC_TYPE_MARK                                         | Polymorphic type mark is not valid.                                                                                                                   | 多态类型标记无效.                                         | 多态反序列化时                               |
| 1400 | INVALID_UNION_TYPE_VALUE                                              | Invalid union type value detected during serialization or deserialization.                                                                            | 序列化/反序列化时检测到无效的联合类型值.                             | 联合类型序列化/反序列化时                         |
| 1401 | NO_VALID_UNION_TYPE_MEMBER                                            | Cannot process with any member of the union type during serialization or deserialization.                                                             | 序列化/反序列化时无法以联合类型的任一成员处理值.                         | 联合类型序列化/反序列化时                         |
| 1402 | UNION_TYPE_MARK_MISSING                                               | Union type mark is missing in the serialized data.                                                                                                    | 联合类型标记在序列化数据中缺失.                                  | 联合类型反序列化时                             |
| 1403 | UNION_TYPE_MARK_UNREGISTERED                                          | Serializer entry for union type mark value is not registered.                                                                                         | 联合类型标记的序列化器入口未注册.                                 | 联合类型反序列化时                             |
| 1404 | UNION_TYPE_MARK_NOT_VALID                                             | Cannot deserialize union type mark value's corresponding type via union type.                                                                         | 无法以联合类型反序列化联合类型标记对应的类型.                           | 联合类型反序列化时                             |
| 1500 | CANNOT_BEGIN_STRUCTURE_ON_NON_STRUCTURE_KIND                          | Cannot begin structure on a non-structure kind during deserialization in `strict` mode.                                                               | 严格模式反序列化时, 无法在非结构化序列化类型上开启结构.                     | 严格模式反序列化时                             |
| 1501 | ENCOUNTER_UNKNOWN_KEY                                                 | Encountered unknown key during deserialization in `strict` mode when `ignoreUnknownKeys` option is off.                                               | 严格模式反序列化时, 当`ignoreUnknownKeys`选项未开启时, 遇到了未知的键.   | 严格模式反序列化时                             |
| 1502 | MISSING_REQUIRED_PROPERTY                                             | Required property is not found in serialized data during deserialization in `strict` mode.                                                            | 严格模式反序列化时, 序列化数据中缺失必须的属性.                         | 严格模式反序列化时                             |
| 1600 | CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT | Cannot convert a non-generated sendable object to origin class object.                                                                                | 无法将一个非生成的sendable对象转换为原始class对象.                  | 调用toOrigin方法时                         |

### TurboTransJSON框架Native错误码

| 错误码  | 枚举                                              | 英文描述                                                                 | 中文描述                            |
|------|-------------------------------------------------|----------------------------------------------------------------------|---------------------------------|
| 2001 | napi_invalid_arg                                | Invalid argument passed to function.                                 | 传递给函数的参数无效。                     |
| 2002 | napi_object_expected                            | Expected object but received a different type.                       | 期望获取对象，但实际获取其它类型。               |
| 2003 | napi_string_expected                            | Expected string but got different type.                              | 期望获取字符串，但实际获取其它类型。              |
| 2004 | napi_name_expected                              | Expected string or Symbol for property name.                         | 属性名应为字符串或 Symbol。               |
| 2005 | napi_function_expected                          | Expected function but got different type.                            | 期望获取函数，但实际获取其它类型。               |
| 2006 | napi_number_expected                            | Expected number but got different type.                              | 期望获取数值，但实际获取其它类型。               |
| 2007 | napi_boolean_expected                           | Expected boolean but got different type.                             | 期望获取布尔值，但实际获取其它类型。              |
| 2008 | napi_array_expected                             | Expected array but got different type.                               | 期望获取数组，但实际获取其它类型。               |
| 2009 | napi_generic_failure                            | Unspecified generic failure.                                         | 未指定的一般性错误。                      |
| 2010 | napi_pending_exception                          | An exception is already pending.                                     | 已有一个异常正在等待处理。                   |
| 2011 | napi_cancelled                                  | Asynchronous operation was cancelled.                                | 异步操作已被取消。                       |
| 2012 | napi_escape_called_twice                        | Called napi_escape_handle twice on same handle.                      | 对同一个句柄重复调用了 napi_escape_handle。 |
| 2013 | napi_handle_scope_mismatch                      | Handle scope mismatch detected.                                      | 检测到句柄作用域不匹配。                    |
| 2014 | napi_callback_scope_mismatch                    | Callback scope mismatch detected.                                    | 检测到回调作用域不匹配。                    |
| 2015 | napi_queue_full                                 | Work queue is full.                                                  | 工作队列已满。                         |
| 2016 | napi_closing                                    | Environment is closing and cannot complete operation.                | 环境正在关闭，无法完成操作。                  |
| 2017 | napi_bigint_expected                            | Expected BigInt but got different type.                              | 期望获取大数，但实际获取其它类型。               |
| 2018 | napi_date_expected                              | Expected Date object but got different type.                         | 期望获取Date，但实际获取其它类型。             |
| 2019 | napi_arraybuffer_expected                       | Expected ArrayBuffer but got different type.                         | 期望获取ArrayBuffer，但实际获取其它类型。      |
| 2020 | napi_detachable_arraybuffer_expected            | Expected detachable ArrayBuffer.                                     | 期望一个可分离的 ArrayBuffer。           |
| 2021 | napi_would_deadlock                             | Operation would cause deadlock.                                      | 操作会导致死锁。                        |
| 2022 | napi_create_ark_runtime_too_many_envs           | Exceeded maximum allowed environments.                               | 已超过允许的最大环境数量。                   |
| 2023 | napi_create_ark_runtime_only_one_env_per_thread | Only one environment per thread allowed.                             | 每个线程只允许一个环境。                    |
| 2024 | napi_destroy_ark_runtime_env_not_exist          | Environment does not exist for destruction.                          | 要销毁的环境不存在。                      |
| 2025 | NAPI_PARAM_NUMBER_ERROR                         | Native input param number error.                                     | 输入参数数量错误。                       |
| 2026 | NAPI_PARAM_TYPE_ERROR                           | Expected param type error.                                           | 参数类型错误。                         |
| 2027 | NAPI_INVALID_RAW_STR                            | The error occurs when parsing a raw string that represents a number. | 在解析表示数字的原始字符串时发生错误。             |
| 2028 | MEMCPY_S_ERROR                                  | Call memcpy_s failed.                                                | memcpy_s调用失败。                   |
| 2029 | SPRINTF_S_ERROR                                 | Call sprintf_s failed.                                               | sprintf_s调用失败。                  |
| 2030 | NO_YYJSON_ERROR_JSON_STR_INVALID                | Input JSON string is invalid.                                        | 输入的JSON字符串无效。                   |
| 2031 | NO_YYJSON_ERROR_PARAM_INVALID                   | An invalid parameter was provided to the function.                   | 传递给函数的参数无效。                     |
| 2032 | NO_YYJSON_ERROR_MEMORY_FAILED                   | Memory allocation failed during the operation.                       | 内存分配失败。                         |
| 2201 | YYJSON_READ_ERROR_INVALID_PARAMETER             | Invalid parameter.                                                   | 参数无效。                           |
| 2202 | YYJSON_READ_ERROR_MEMORY_ALLOCATION             | Memory allocation failed.                                            | 内存分配失败。                         |
| 2203 | YYJSON_READ_ERROR_EMPTY_CONTENT                 | Input JSON string is empty.                                          | 输入JSON字符串为空。                    |
| 2204 | YYJSON_READ_ERROR_UNEXPECTED_CONTENT            | Unexpected content after document.                                   | 文档结束后出现意外内容。                    |
| 2205 | YYJSON_READ_ERROR_UNEXPECTED_END                | Unexpected end of input, the parsed part is valid.                   | 输入意外结束，但已解析的部分是有效的。             |
| 2206 | YYJSON_READ_ERROR_UNEXPECTED_CHARACTER          | Unexpected character inside the document.                            | 文档中出现了意外字符。                     |
| 2207 | YYJSON_READ_ERROR_JSON_STRUCTURE                | Invalid JSON structure.                                              | 无效的JSON结构。                      |
| 2208 | YYJSON_READ_ERROR_INVALID_COMMENT               | Invalid comment.                                                     | 无效注释。                           |
| 2209 | YYJSON_READ_ERROR_INVALID_NUMBER                | Invalid number.                                                      | 无效的数字。                          |
| 2210 | YYJSON_READ_ERROR_INVALID_STRING                | Invalid string.                                                      | 无效的字符串。                         |
| 2211 | YYJSON_READ_ERROR_LITERAL                       | Invalid JSON literal.                                                | 无效的JSON字面量。                     |
| 2212 | YYJSON_READ_ERROR_FILE_OPEN                     | Failed to open a file.                                               | 文件打开失败。                         |
| 2213 | YYJSON_READ_ERROR_FILE_READ                     | Failed to read a file.                                               | 文件读写失败。                         |
| 2214 | YYJSON_READ_ERROR_MORE                          | Incomplete input during incremental parsing.                         | 增量解析过程中输入不完整。                   |
| 2215 | YYJSON_CREATE_STATE_FAILED                      | Create yyjson_incr_state failed.                                     | 创建yyjson_incr_state失败。          |
| 2216 | YYJSON_CREATE_DOC_FAILED                        | Create yyjson_doc failed.                                            | 创建yyjson_doc失败。                 |
| 2217 | YYJSON_DOC_TO_JSON_ERROR                        | Write a document to JSON string failed.                              | 将文档写入 JSON 字符串失败。               |
| 2218 | YYJSON_INCR_READ_FAILED                         | IncrRead failed. The JSON file is incomplete.                        | 增量读取失败。JSON 文件不完整。              |
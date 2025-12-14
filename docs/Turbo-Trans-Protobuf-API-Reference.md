# TurboTransProtobuf Plugin API 参考文档

本文档详细描述了 TurboTransProtobuf Plugin 生成的各类方法，包括消息对象构造、编码解码、类型转换等功能。

---

## constructor

### 标题介绍
构造一个新的 message 对象。

### 参数

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| propertie | message interface | 否 | 一个包含属性键值对的对象，用于初始化对象。 |

### 返回值

| 类型 | 描述 |
|------|------|
| message 对象 | 新构造的 message 对象 |

### 接口说明
如果传入了 properties 参数且不为 undefined，则将 properties中的属性赋值。若未传入 properties 或其值为 undefined，则不进行任何属性赋值操作。

```typescript
/**
 * Constructs a new user.
 * @param [properties] Properties to set
 */
constructor(properties?: Iuser) { }
```

### 使用示例
```typescript
// 不传参数，创建一个空的 message 对象
const user1 = new user();

// 传入属性对象，初始化 message 对象
const user2 = new user({
  id: 1,
  name: "John Doe"
});
```

---

## create

### 标题介绍
使用指定的属性创建一个新的 message 对象。

### 参数

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| properties | message interface | 否 | 一个包含属性键值对的对象，用于初始化对象。 |

### 返回值

| 类型 | 描述 |
|------|------|
| message | 新创建的 message 对象。 |

### 接口说明
该方法通过调用 message 的构造函数来创建实例。如果传入了 properties 参数，则会将其传递给构造函数，用于初始化实例属性。如果未传入 properties 或其值为 undefined，则创建一个未初始化属性的 message 实例。

```typescript
/**
 * Creates a new user instance using the specified properties.
 * @param [properties] Properties to set
 * @returns user instance
 */
public static create(properties?: Iuser): user { }
```

### 使用示例
```typescript
// 不传参数，创建一个空的 message 对象
const user1 = user.create();

// 传入属性对象，创建并初始化 message 对象
const user2 = user.create({
  id: 1,
  name: "John Doe"
});
```

---

## encode

### 标题介绍
将指定的 message 消息或普通对象编码为 ArrayBuffer。

### 参数

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| message | message interface | 是 | 需要编码的 message 或普通对象。 |

### 返回值

| 类型 | 描述 |
|------|------|
| ArrayBuffer | 编码后的 ArrayBuffer 数据。 |

### 接口说明
该方法通过调用 encode 函数实现编码逻辑，并传入 message 和 message 的 typeUrl 作为参数。编码过程将 message 对象转换为二进制格式的 ArrayBuffer。如果编码过程中发生错误，将返回 undefined。

```typescript
/**
 * Encodes the specified user message.
 * @param message user message or plain object to encode
 * @returns ArrayBuffer | undefined
 */
public static encode(message: Iuser): ArrayBuffer|undefined {
  // 调用核心库encode方法
}
```

### 使用示例
```typescript
const user = user.create({
  id: 1,
  name: "John Doe"
});

// 编码为 ArrayBuffer
const encodedData = user.encode(user);
```

---

## decode

### 标题介绍
将 collections.ArrayBuffer 或 ArrayBuffer 格式的数据解码为 message 对象。

### 参数

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| buffer | collections.ArrayBuffer\|ArrayBuffer | 是 | 需要解码的二进制缓冲区 |

### 返回值

| 类型 | 描述 |
|------|------|
| message interface | 解码后的 message 对象 |

### 接口说明
内部调用 decode 函数处理二进制数据。将解码结果转换为 ESObject 类型。最终通过类型断言返回 message interface。如果解码过程中发生错误，将返回 undefined。

```typescript
/**
 * Decodes a user message from the buffer.
 * @param buffer buffer to decode from
 * @returns user | undefined
 */
public static decode(buffer: collections.ArrayBuffer|ArrayBuffer): user|undefined {
  // 调用核心库decode方法
}
```

### 使用示例
```typescript
// 先编码一个 message
const user = user.create({
  id: 1,
  name: "John Doe"
});
const encodedData = user.encode(user);

// 再解码回 message 对象
const decodedUser = user.decode(encodedData);
```

---

## fromObject

### 标题介绍
将通用对象转换为 message 对象，同时处理内部嵌套对象的类型转换。

### 参数

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| plainObject | Record<string, ESObject> | 是 | 输入的普通对象 |

### 返回值

| 类型 | 描述 |
|------|------|
| message class | 转换后的 message 对象 |

### 接口说明
创建一个新的 message 对象。对于所有可选字段，如果存在则必须为正确类型，否则抛出错误。对于required字段，必须存在且类型正确，否则抛出错误。

```typescript
/**
 * Creates a user message from a plain object. Also converts values to their respective internal types.
 * @param plainObject Plain object
 * @returns user
 */
public static fromObject(plainObject: Record<string, ESObject>): user { }
```

### 使用示例
```typescript
// 从普通 JavaScript 对象创建 message
const plainUser = {
  id: 1,
  name: "John Doe",
  email: "john@example.com"
};

const userMessage = user.fromObject(plainUser);
```

---

## toObject

### 标题介绍
将 message 类型的对象转换为普通对象。

### 参数

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| message | message class | 是 | 输入的 message 对象 |
| options | ESObject | 否 | 转换选项 |

### 返回值

| 类型 | 描述 |
|------|------|
| Record<string, ESObject> | 转换后的普通对象 |

### 接口说明
创建一个空的普通对象 res。对于optional、message、oneof字段，存在时才参与转换。其余字段均参与转换。

```typescript
/**
 * Creates a plain object from a user message. Also converts values to other types if specified.
 * @param message user
 * @param [options] Conversion options
 * @returns Plain object
 */
public static toObject(message: user, options?: ESObject): Record<string, ESObject> { }
```

### 使用示例
```typescript
const user = user.create({
  id: 1,
  name: "John Doe"
});

// 转换为普通对象
const plainObject = user.toObject(user);
console.log(plainObject); // { id: 1, name: "John Doe" }
```

---

## verify

### 标题介绍
验证输入的普通对象是否符合 message 的结构要求，返回验证结果。

### 参数

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| plainObject | Record<string, ESObject> | 是 | 待验证的普通对象 |

### 返回值

| 类型 | 描述 |
|------|------|
| string | 验证失败的错误原因 |
| null | 表示验证通过 |

### 接口说明
对于必填字段，必须存在且类型匹配，否则返回验证失败原因。对于可选字段，存在时必须类型匹配，否则返回验证失败原因。

```typescript
/**
 * Verifies a user plain object.
 * @param plainObject Plain object to verify
 * @returns null if valid, otherwise the reason why it is not
 */
public static verify(plainObject: Record<string, ESObject>): string | null { }
```

### 使用示例
```typescript
// 验证有效的对象
const validObject = {
  id: 1,
  name: "John Doe"
};
const result1 = user.verify(validObject);
console.log(result1); // null (验证通过)

// 验证无效的对象
const invalidObject = {
  name: "John Doe" // 缺少必填字段 id
};
const result2 = user.verify(invalidObject);
console.log(result2); // 错误信息字符串
```

---

## getTypeUrl

### 标题介绍
获取 message 类型的默认类型 URL。如果未提供自定义前缀，则使用默认前缀。

### 参数

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| typeUrlPrefix | string | 否 | 自定义类型 URL 前缀，默认为 'type.googleapis.com' |

### 返回值

| 类型 | 描述 |
|------|------|
| string | 完整的类型 URL 字符串 |

### 接口说明
如果未提供 typeUrlPrefix 参数，方法将使用默认前缀 'type.googleapis.com'。返回的 URL 格式为：[typeUrlPrefix]/'message url'。

```typescript
/**
 * Gets the default type url for user.
 * @param [typeUrlPrefix] your custom typeUrlPrefix(default 'type.googleapis.com'))
 * @returns The default type url
 */
public static getTypeUrl(typeUrlPrefix?: string): string { }
```

### 使用示例
```typescript
// 使用默认前缀
const defaultUrl = user.getTypeUrl();
console.log(defaultUrl); // "type.googleapis.com/user"

// 使用自定义前缀
const customUrl = user.getTypeUrl("custom.googleapis.com");
console.log(customUrl); // "custom.googleapis.com/user"
```

---


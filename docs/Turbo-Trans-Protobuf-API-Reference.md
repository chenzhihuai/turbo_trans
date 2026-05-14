# TurboTransProtobuf Plugin API 参考文档

本文档详细描述了 TurboTransProtobuf Plugin 生成的各类方法，包括消息对象构造、编码解码、类型转换等功能。

---

## constructor

### 介绍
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

### 介绍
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

### 介绍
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

### 介绍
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

### 介绍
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

### 介绍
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

### 介绍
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

### 介绍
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

## 错误码
### TurboTransProtobuf框架核心库错误码
| 错误码  | 枚举                                              | 英文描述                                                                 | 中文描述                            |
|------|-------------------------------------------------|----------------------------------------------------------------------|---------------------------------|
| 7001 | napi_invalid_arg                                | Invalid argument passed to function.                                 | 传递给函数的参数无效。                     |
| 7002 | napi_object_expected                            | Expected object but got different type.                              | 预期对象类型，但实际类型不同。                  |
| 7003 | napi_string_expected                            | Expected string but got different type.                              | 预期字符串类型，但实际类型不同。                 |
| 7004 | napi_name_expected                              | Expected string or Symbol for property name.                         | 属性名预期字符串或Symbol类型。              |
| 7005 | napi_function_expected                          | Expected function but got different type.                            | 预期函数类型，但实际类型不同。                 |
| 7006 | napi_number_expected                            | Expected number but got different type.                              | 预期数字类型，但实际类型不同。                 |
| 7007 | napi_boolean_expected                           | Expected boolean but got different type.                             | 预期布尔类型，但实际类型不同。                 |
| 7008 | napi_array_expected                             | Expected array but got different type.                               | 预期数组类型，但实际类型不同。                 |
| 7009 | napi_generic_failure                            | Unspecified generic failure.                                         | 未指定的通用错误。                      |
| 7010 | napi_pending_exception                          | An exception is already pending.                                     | 已有异常待处理。                       |
| 7011 | napi_cancelled                                  | Asynchronous operation was cancelled.                                | 异步操作已取消。                       |
| 7012 | napi_escape_called_twice                        | Called napi_escape_handle twice on same handle.                      | 在同一handle上调用了两次napi_escape_handle。 |
| 7013 | napi_handle_scope_mismatch                      | Handle scope mismatch detected.                                      | 检测到Handle作用域不匹配。               |
| 7014 | napi_callback_scope_mismatch                    | Callback scope mismatch detected.                                    | 检测到回调作用域不匹配。                  |
| 7015 | napi_queue_full                                 | Work queue is full.                                                  | 工作队列已满。                        |
| 7016 | napi_closing                                    | Environment is closing and cannot complete operation.                | 环境正在关闭，无法完成操作。                |
| 7017 | napi_bigint_expected                            | Expected BigInt but got different type.                              | 预期BigInt类型，但实际类型不同。              |
| 7018 | napi_date_expected                              | Expected Date object but got different type.                         | 预期Date对象类型，但实际类型不同。             |
| 7019 | napi_arraybuffer_expected                       | Expected ArrayBuffer but got different type.                        | 预期ArrayBuffer类型，但实际类型不同。           |
| 7020 | napi_detachable_arraybuffer_expected            | Expected detachable ArrayBuffer.                                     | 预期可分离的ArrayBuffer。                |
| 7021 | napi_would_deadlock                             | Operation would cause deadlock.                                     | 操作会导致死锁。                       |
| 7022 | napi_create_ark_runtime_too_many_envs           | Exceeded maximum allowed environments.                               | 超出最大允许的环境数量。                   |
| 7023 | napi_create_ark_runtime_only_one_env_per_thread | Only one environment per thread allowed.                             | 每个线程只允许一个环境。                   |
| 7024 | napi_destroy_ark_runtime_env_not_exist          | Environment does not exist for destruction.                          | 要销毁的环境不存在。                     |
| 7025 | NAPI_PARAM_NUMBER_ERROR                         | Native input param number error.                                     | 原生输入参数数量错误。                    |
| 7026 | NAPI_PARAM_TYPE_ERROR                           | Expected param type error.                                           | 预期参数类型错误。                      |
| 7027 | NAPI_INVALID_RAW_STR                            | The error occurs when parsing a raw string that represents a number. | 解析表示数字的原始字符串时发生错误。              |
| 7028 | MEMCPY_S_ERROR                                  | Call memcpy_s failed.                                                | 调用memcpy_s失败。                     |
| 7029 | SPRINTF_S_ERROR                                 | Call sprintf_s failed.                                               | 调用sprintf_s失败。                    |
| 7030 | OUT_OF_MEMORY                                   | Out of memory.                                                       | 内存不足。                          |
| 7031 | INVALID_NAMESPACE                               | Invalid namespace provided for message descriptor. %s.              | 为消息描述符提供的命名空间无效。                |
| 7032 | MESSAGE_CREATION_FAILED                         | Failed to create message from MiniTable.                             | 从MiniTable创建消息失败。                |
| 7033 | REQUIRED_FIELD_MISSING                          | Required field is missing, missing field: %s.                        | 必填字段缺失，缺失字段：%s。                |
| 7034 | BIGINT_OUT_OF_RANGE                             | BigInt value out of int64/uint64 range. field: %s.                  | BigInt值超出int64/uint64范围。字段：%s。     |
| 7035 | NUMBER_OUT_OF_RANGE                             | Number value out of int32/uint32 range. field: %s.                  | 数字值超出int32/uint32范围。字段：%s。       |
| 7036 | DECODE_CREATE_OBJECT_ERROR                      | Create Object failed,error is %s, type url is %s.                   | 创建对象失败，错误：%s，类型URL：%s。           |
| 7037 | ENCODE_ERROR                                    | upb encode error ,error code is %d,error message is %s, type url is %s. | upb编码错误，错误码：%d，错误消息：%s，类型URL：%s。 |
| 7038 | DECODE_ERROR                                    | upb decode error ,error code is %d,error message is %s, type url is %s. | upb解码错误，错误码：%d，错误消息：%s，类型URL：%s。 |
| 7039 | UPB_MESSAGE_NEW_ERROR                           | upb new message error , type url is %s.                             | upb创建新消息错误，类型URL：%s。               |

### TurboTransProtobuf框架插件错误码
| 错误码  | 枚举                      | 英文描述                                                               | 中文描述                            |
|------|-------------------------|--------------------------------------------------------------------|---------------------------------|
| 6000 | ERROR_STD_EXCEPTION     | Unexpected standard exception occurred.                            | 发生意外的标准异常。     
| 6001 | ERROR_UNKNOWN           | Unknown exception occurred.                                        | 发生未知异常。                        |          |
| 6002 | ERROR_SENDABLE_NESTED   | The 'Sendable' annotation cannot be applied to nested types.       | 'Sendable'注解不能应用于嵌套类型。         |
| 6003 | ERROR_TREE_NODE_ADD     | Failed to add a node to the tree.                                  | 无法将节点添加到树中。                   |
| 6004 | ERROR_UNKNOWN_FIELD     | Encountered an unknown field.                                      | 遇到未知字段。                        |
| 6020 | PROTOC_ERROR     | Protoc error.                                    | Protoc错误。                        |

# ArrayBuffer 转换为 collections.ArrayBuffer
## 通过NAPI

NAPI参考链接：[使用Node-API实现跨语言交互](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/using-napi-interaction-with-cpp)

该方法通过调用 NAPI 接口 napi_create_sendable_arraybuffer 实现 ArrayBuffer 到 collections.ArrayBuffer 的转换。转换过程中，会创建一个新的 collections.ArrayBuffer 对象，并将原始 ArrayBuffer 数据复制到新对象中。如果转换过程中发生错误，将返回 nullptr。

### 核心转换逻辑
```C++
napi_value turbo_trans::util::GetCollectionsArraybuffer(napi_env env, napi_callback_info info) {
    size_t argc = 1;
    napi_value args[1] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    void *originalData = nullptr;
    size_t byteLength = 0;
    napi_status status = napi_get_arraybuffer_info(env, args[0], &originalData, &byteLength);
    if (status != napi_ok)
        return nullptr;

    void *sendable_data = nullptr;
    napi_value arraybuffer;
    status = napi_create_sendable_arraybuffer(env, byteLength, &sendable_data, &arraybuffer);
    if (status != napi_ok)
        return nullptr;

    if (originalData != nullptr && sendable_data != nullptr) {
        memcpy(sendable_data, originalData, byteLength);
    }

    return arraybuffer;
}
```

### 对外暴露接口
```typescript
/**
 * Converts ArrayBuffer to collections.ArrayBuffer.
 * @param arraybuffer ArrayBuffer to convert
 * @returns collections.ArrayBuffer | undefined
 */
/**
 * 转换为collections.ArrayBuffer
 */
export const getCollectionsArraybuffer: (arraybuffer: ArrayBuffer | collections.ArrayBuffer) => collections.ArrayBuffer;
```
### 使用示例
```typescript
// 传入 ArrayBuffer 转换为 collections.ArrayBuffer
const arraybuffer = new ArrayBuffer(10);
const collectionsArraybuffer = getCollectionsArraybuffer(arraybuffer);
```



## 通过Uint8Array转换
该方法通过创建一个 Uint8Array 视图来实现 ArrayBuffer 到 collections.ArrayBuffer 的转换。转换过程中，会创建一个新的 collections.ArrayBuffer 对象，并将原始 ArrayBuffer 数据复制到新对象中。

### 核心转换逻辑
```typescript
export function arraybufferToCollectionsArraybuffer(arrayBuffer: ArrayBuffer): collections.ArrayBuffer {
  const uint8Array = new Uint8Array(arrayBuffer);
  const collectionsUint8Array = new collections.Uint8Array(arrayBuffer.byteLength);
  for (let index = 0; index < arrayBuffer.byteLength; index++) {
    collectionsUint8Array[index] = uint8Array[index];
  }
  return collectionsUint8Array.buffer;
}
```

### 使用示例
```typescript
// 传入 ArrayBuffer 转换为 collections.ArrayBuffer
const arraybuffer = new ArrayBuffer(10);
const collectionsArraybuffer = arraybufferToCollectionsArraybuffer(arraybuffer);
```

# collections.ArrayBuffer 转换为 ArrayBuffer

## 通过NAPI转换
该方法通过调用 NAPI 接口 napi_create_arraybuffer 实现 collections.ArrayBuffer 到 ArrayBuffer 的转换。转换过程中，会创建一个新的 ArrayBuffer 对象，并将原始 collections.ArrayBuffer 数据复制到新对象中。如果转换过程中发生错误，将返回 nullptr。

### 核心转换逻辑
```C++
napi_value turbo_trans::util::GetArraybuffer(napi_env env, napi_callback_info info) {
    size_t argc = 1;
    napi_value args[1] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    void *originalData = nullptr;
    size_t byteLength = 0;
    napi_status status = napi_get_arraybuffer_info(env, args[0], &originalData, &byteLength);
    if (status != napi_ok)
        return nullptr;

    void *sendable_data = nullptr;
    napi_value arraybuffer;
    status = napi_create_arraybuffer(env, byteLength, &sendable_data, &arraybuffer);
    if (status != napi_ok)
        return nullptr;

    if (originalData != nullptr && sendable_data != nullptr) {
        memcpy(sendable_data, originalData, byteLength);
    }

    return arraybuffer;
}
```
### 对外暴露接口
```typescript
/**
 * Converts collections.ArrayBuffer to ArrayBuffer.
 * @param collectionsArraybuffer collections.ArrayBuffer to convert
 * @returns ArrayBuffer | undefined
 */
/**
 * 转换为ArrayBuffer
 */
export const getArraybuffer: (collectionsArraybuffer: collections.ArrayBuffer | ArrayBuffer) => ArrayBuffer;
```
### 使用示例
```typescript
// 传入 collections.ArrayBuffer 转换为 ArrayBuffer
const collectionsArraybuffer = new collections.ArrayBuffer(10);
const arraybuffer = getArraybuffer(collectionsArraybuffer);
```

## 通过Uint8Array转换
该方法通过创建一个 Uint8Array 视图来实现 collections.ArrayBuffer 到 ArrayBuffer 的转换。转换过程中，会创建一个新的 ArrayBuffer 对象，并将原始 collections.ArrayBuffer 数据复制到新对象中。

### 核心转换逻辑
```typescript
export function collectionsArraybufferToArraybuffer(sendableArraybuffer: collections.ArrayBuffer): ArrayBuffer {
  const collectionsUint8Array = new collections.Uint8Array(sendableArraybuffer);
  const uint8Array = new Uint8Array(sendableArraybuffer.byteLength);
  for (let index = 0; index < sendableArraybuffer.byteLength; index++) {
    uint8Array[index] = collectionsUint8Array[index];
  }
  return uint8Array.buffer;
}
```
### 使用示例
```typescript
// 传入 collections.ArrayBuffer 转换为 ArrayBuffer
const collectionsArraybuffer = new collections.ArrayBuffer(10);
const arraybuffer = collectionsArraybufferToArraybuffer(collectionsArraybuffer);
```
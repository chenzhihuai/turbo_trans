# PBServiceCustomGenerator - 动态库自定义 Service 生成示例

本示例演示如何通过动态库方式自定义实现 protobuf 文件中定义的 Service 生成相应的 ArkTS 代码。

## 概述

通过动态库方式实现 Service 代码生成具有以下优势：

- **解耦逻辑**：将 RPC 代码生成逻辑从主插件中分离，保持插件核心功能简洁
- **独立更新**：动态库可独立更新迭代，无需重新编译整个插件
- **灵活扩展**：支持不同平台和版本的 gRPC 实现定制
- **易于维护**：代码生成逻辑集中管理，便于调试和维护

## 目录结构

```
PBServiceCustomGenerator/
├── CMakeLists.txt              # CMake 编译配置
├── README.md                   # 本文档
├── src/
│   ├── protobuf_grpc.h         # 动态库接口定义
│   └── protobuf_gprc.cpp       # 动态库实现代码
└── build/                      # 编译输出目录
    ├── libprotoc_arkts_grpc.dylib  # macOS 动态库
    ├── libprotoc_arkts_grpc.so     # Linux 动态库
    └── libprotoc_arkts_grpc.dll    # Windows 动态库
```

## 核心接口设计

### MethodInfo 结构体

用于传递 Service 方法信息：

```cpp
typedef struct MethodInfo {
    const char* name;           // 方法名称
    const char* inputType;     // 输入消息类型
    const char* outputType;     // 输出消息类型
    int clientStreaming;        // 是否客户端流式
    int serverStreaming;        // 是否服务端流式
} MethodInfo;
```

### 导出函数

动态库需要导出以下 C 接口函数：

```cpp
// 生成 import 语句
EXPORT char* GenerateImports();

// 生成 Service 定义
EXPORT char* GenerateServiceDefinition(
    const char* serviceName,
    const char* packageName,
    int methodCount,
    const MethodInfo* methods
);

// 释放动态库分配的内存
EXPORT void FreeGeneratedString(char* str);
```

**关键设计要点**：

1. **`extern "C"`**：防止 C++ name mangling，确保函数名可被 `dlsym` 动态查找
2. **`EXPORT` 宏**：Windows 平台需要 `__declspec(dllexport)` 导出声明，Linux/macOS 不需要
3. **内存管理约定**：动态库负责分配内存，调用者必须调用 `FreeGeneratedString` 释放

## 动态库实现指南

### 必须实现的接口

动态库必须实现以下三个 C 接口函数：

```cpp
// 1. 生成 import 语句
EXPORT char* GenerateImports();

// 2. 生成 Service 定义代码
EXPORT char* GenerateServiceDefinition(
    const char* serviceName,
    const char* packageName,
    int methodCount,
    const MethodInfo* methods
);

// 3. 释放内存（必须实现，避免内存泄漏）
EXPORT void FreeGeneratedString(char* str);
```

### 接口参数说明

**MethodInfo 结构体**

```cpp
typedef struct MethodInfo {
    const char* name;           // RPC 方法名称，如 "Add", "Compute"
    const char* inputType;     // 输入消息类型，如 "AddRequest"
    const char* outputType;     // 输出消息类型，如 "AddResponse"
    int clientStreaming;        // 0 = 非流式，1 = 客户端流式
    int serverStreaming;        // 0 = 非流式，1 = 服务端流式
} MethodInfo;
```

**GenerateServiceDefinition 参数**

- `serviceName`: Service 名称（不含 package），如 "CalculationService"
- `packageName`: proto 定义的 package，如 "calculation"
- `methodCount`: RPC 方法数量
- `methods`: 方法信息数组，包含每个 RPC 的详细信息

### 实现要点

#### 1. 导出宏定义

```cpp
#ifdef _WIN32
#define EXPORT __declspec(dllexport)  // Windows 必须使用
#else
#define EXPORT                        // macOS/Linux 不需要
#endif
```

#### 2. 防止 C++ Name Mangling

```cpp
#ifdef __cplusplus
extern "C" {  // 必须使用 extern "C"，确保函数名可被 dlsym 查找
#endif

EXPORT char* GenerateImports() {
    // 实现...
}

#ifdef __cplusplus
}
#endif
```

#### 3. 内存管理约定

```cpp
EXPORT char* GenerateImports() {
    std::string code = "import { grpc } from '@ohos/grpc';\n";
    
    // 使用 new char[] 分配，由调用者通过 FreeGeneratedString 释放
    char* buffer = new char[code.size() + 1];
    std::strcpy(buffer, code.c_str());
    return buffer;
}

EXPORT void FreeGeneratedString(char* str) {
    if (str) {
        delete[] str;  // 必须使用 delete[] 释放
    }
}
```

## 编译构建

### 编译命令

```bash
# 创建构建目录
mkdir build && cd build

# 生成构建文件
cmake -G Ninja ..

# 编译
ninja

# macOS 输出: libprotoc_arkts_grpc.dylib
# Linux 输出:  libprotoc_arkts_grpc.so
# Windows 输出: libprotoc_arkts_grpc.dll
```

### 快捷方式

项目提供了 npm scripts 快捷命令，简化编译和部署流程。根据操作系统选择相应的命令：

#### macOS/Linux

```bash
# 编译动态库（自动创建 build 目录、生成构建文件并编译）
npm run build:cmake

# 拷贝动态库到插件目录（编译完成后执行）
npm run copy
```

#### Windows

```bash
# 编译动态库（使用 Windows 交叉编译工具链）
npm run build:cmake:window

# 拷贝动态库到插件目录（编译完成后执行）
npm run copy:window
```

### 验证导出符号

```bash
# macOS/Linux
nm -g libprotoc_arkts_grpc.dylib | grep Generate

# 预期输出应包含:
# _GenerateImports
# _GenerateServiceDefinition
# _FreeGeneratedString
```

### 部署位置

编译后的动态库需放置在插件可执行文件所在目录：

```
.hvigor/cache/protoc-gen-ArkTS/
├── protoc-gen-ArkTS              # 主插件可执行文件
├── libprotoc_arkts_grpc.dylib    # 动态库 (macOS)
├── libprotoc_arkts_grpc.so       # 动态库 (Linux)
├── libprotoc_arkts_grpc.dll      # 动态库 (Windows)
└── protoc                        # protoc 编译器
```

## 示例：Proto 到 ArkTS 代码生成

### Proto 定义

```protobuf
syntax = "proto3";

package example;

service UserRpcService {
  // 1. 一元 RPC（普通一问一答）
  rpc Login(LoginRequest) returns (LoginResponse);
  
  // 2. 服务端流式 RPC
  rpc WatchUserLog(UserLogRequest) returns (stream UserLogResponse);
  
  // 3. 客户端流式 RPC
  rpc UploadFile(stream FileChunk) returns (UploadResult);
  
  // 4. 双向流式 RPC
  rpc Chat(stream UserLogResponse) returns (stream UserLogResponse);
}

message LoginRequest {
  string username = 1;
  string password = 2;
}

message LoginResponse {
  bool success = 1;
  string token = 2;
}

message UserLogRequest {
  string user_id = 1;
}

message UserLogResponse {
  string log_entry = 1;
  int64 timestamp = 2;
}

message FileChunk {
  bytes content = 1;
  string filename = 2;
}

message UploadResult {
  bool success = 1;
  string message = 2;
}
```

### 生成的 ArkTS Interface 代码

```typescript
// Auto-generated Service Interface

export interface UserRpcService {
  Login(request: LoginRequest): Promise<LoginResponse>;
  WatchUserLog(request: UserLogRequest): AsyncIterable<UserLogResponse>;
  UploadFile(request: AsyncIterable<FileChunk>): Promise<UploadResult>;
  Chat(request: AsyncIterable<UserLogResponse>): AsyncIterable<UserLogResponse>;
}
```

## RPC 类型映射

gRPC 支持四种 RPC 模式，动态库会将每种模式转换为相应的 ArkTS interface 方法签名：

### 四种 RPC 模式

| RPC 模式 | Proto 语法定义 | clientStreaming | serverStreaming | 生成的 Interface 方法签名 |
|---------|---------------|-----------------|-----------------|--------------------------|
| **一元 RPC**<br>(Unary) | `rpc Method(Request) returns (Response);` | false | false | `Method(request: Request): Promise<Response>;` |
| **服务端流 RPC**<br>(Server Streaming) | `rpc Method(Request) returns (stream Response);` | false | true | `Method(request: Request): AsyncIterable<Response>;` |
| **客户端流 RPC**<br>(Client Streaming) | `rpc Method(stream Request) returns (Response);` | true | false | `Method(request: AsyncIterable<Request>): Promise<Response>;` |
| **双向流 RPC**<br>(Bidirectional Streaming) | `rpc Method(stream Request) returns (stream Response);` | true | true | `Method(request: AsyncIterable<Request>): AsyncIterable<Response>;` |

### 类型映射规则

动态库根据 `clientStreaming` 和 `serverStreaming` 参数决定生成的方法签名：

1. **请求参数类型**
   - 非流式 (clientStreaming = false): `request: RequestType`
   - 流式 (clientStreaming = true): `request: AsyncIterable<RequestType>`

2. **返回值类型**
   - 非流式 (serverStreaming = false): `Promise<ResponseType>`
   - 流式 (serverStreaming = true): `AsyncIterable<ResponseType>`

### 设计理念

生成的 Interface 采用现代异步编程模型：

- **Promise**: 表示单个异步操作，用于一元 RPC 和客户端流 RPC
- **AsyncIterable**: 表示异步数据流，用于服务端流 RPC 和双向流 RPC

这种设计使得开发者可以用熟悉的 async/await 和 for-await-of 语法来调用 RPC 方法：

```typescript
// 一元 RPC - 使用 async/await
const response = await service.Login(request);

// 服务端流 RPC - 使用 for-await-of 遍历
for await (const log of service.WatchUserLog(request)) {
  console.log(log.log_entry);
}

// 客户端流 RPC - 传入 AsyncIterable
async function* generateChunks() {
  yield { content: chunk1, filename: 'test.txt' };
  yield { content: chunk2, filename: 'test.txt' };
}
const result = await service.UploadFile(generateChunks());

// 双向流 RPC - 双向异步流通信
const requestStream = createRequestStream();
const responseStream = service.Chat(requestStream);
for await (const msg of responseStream) {
  console.log(msg);
}
```

### 代码生成逻辑

```cpp
if (!method.clientStreaming && !method.serverStreaming) {
    // 一元 RPC: Method(request: InputType): Promise<OutputType>;
    oss << methodName << "(request: " << inputType << "): Promise<" << outputType << ">;\n";
} else if (!method.clientStreaming && method.serverStreaming) {
    // 服务端流 RPC: Method(request: InputType): AsyncIterable<OutputType>;
    oss << methodName << "(request: " << inputType << "): AsyncIterable<" << outputType << ">;\n";
} else if (method.clientStreaming && !method.serverStreaming) {
    // 客户端流 RPC: Method(request: AsyncIterable<InputType>): Promise<OutputType>;
    oss << methodName << "(request: AsyncIterable<" << inputType << ">): Promise<" << outputType << ">;\n";
} else {
    // 双向流 RPC: Method(request: AsyncIterable<InputType>): AsyncIterable<OutputType>;
    oss << methodName << "(request: AsyncIterable<" << inputType << ">): AsyncIterable<" << outputType << ">;\n";
}
```

## 实现自定义 Service 生成

### 核心步骤

开发者需要完成以下步骤实现自定义的 Service 代码生成：

1. **实现必需接口**：确保实现三个导出函数（GenerateImports、GenerateServiceDefinition、FreeGeneratedString）

2. **处理参数信息**：从 `MethodInfo` 结构体提取 Service 名称、方法名、输入输出类型、流式标记

3. **生成代码字符串**：根据业务需求生成自定义的 ArkTS 代码，使用字符串拼接或模板引擎

4. **内存管理**：返回的字符串必须使用 `new char[]` 分配，并在 `FreeGeneratedString` 中释放

### 关键注意事项

#### 内存管理

```cpp
// 分配内存
char* buffer = new char[code.size() + 1];
std::strcpy(buffer, code.c_str());
return buffer;

// 释放内存
EXPORT void FreeGeneratedString(char* str) {
    if (str) {
        delete[] str;  // 必须使用 delete[]
    }
}
```

**要点**：
- 使用 `new char[]` 分配，而非 `malloc`
- 返回的内存由调用者负责释放
- 必须实现 `FreeGeneratedString` 函数

#### 跨平台导出

```cpp
#ifdef _WIN32
#define EXPORT __declspec(dllexport)  // Windows 必须添加
#else
#define EXPORT                        // macOS/Linux 无需添加
#endif

#ifdef __cplusplus
extern "C" {  // 必须使用 extern "C" 防止 name mangling
#endif

EXPORT char* GenerateServiceDefinition(...);

#ifdef __cplusplus
}
#endif
```

### 自定义扩展方向

本示例展示了基础的 Service Interface 生成，开发者可以根据需求扩展：

- **生成服务端实现骨架**：生成 abstract class 或具体实现类
- **生成客户端调用代码**：生成完整的 Client 类和调用方法
- **生成路由配置**：服务端路由注册代码
- **自定义类型映射**：根据 proto 类型生成特定的 ArkTS 类型转换逻辑

### 调试技巧

1. **验证导出符号**：
   ```bash
   nm -g libprotoc_arkts_grpc.dylib | grep Generate
   # 应显示：_GenerateImports, _GenerateServiceDefinition, _FreeGeneratedString
   ```

2. **添加调试日志**：在实现中使用 `std::cerr` 输出参数信息和生成结果

3. **测试生成内容**：手动构造 `MethodInfo` 数组调用函数验证输出
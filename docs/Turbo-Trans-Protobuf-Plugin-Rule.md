# TurboTransProtobuf插件代码生成规则

## 目录

1. [概述](#1-概述)
2. [类型对应关系](#2-类型对应关系)
3. [Import生成规则](#3-import生成规则)
4. [Package生成规则](#4-package生成规则)
5. [Message生成规则](#5-message生成规则)
6. [字段类型详解](#6-字段类型详解)
7. [特殊类型处理](#7-特殊类型处理)
8. [默认值规则](#8-默认值规则)
9. [不支持的特性](#9-不支持的特性)
10. [Service生成规则](#10-service生成规则)

## 1. 概述

本文档详细描述了 TurboTransProtobufPlugin 的代码生成规则，包括 protobuf、ArkTS 之间的类型对应关系以及各种字段类型的处理方式。

## 2. 类型对应关系

### 2.1 基本类型映射

| protobuf类型 | ArkTS类型         | 说明                         |
|------------|-----------------|----------------------------|
| double | number          | 双精度浮点数                     |
| float | number          | 单精度浮点数                     |
| int32 | number          | 32位整数                      |
| int64 | number\|bigint  | 64位整数使用number\|bigint表示    |
| uint32 | number          | 无符号32位整数                   |
| uint64 | number\|bigint  | 无符号64位整数使用number\|bigint表示 |
| sint32 | number          | 有符号32位整数，使用变长编码            |
| sint64 | number\|bigint  | 有符号64位整数，使用变长编码，用number\|bigint表示     |
| fixed32 | number          | 固定长度的32位整数                 |
| fixed64 | number\|bigint  | 固定长度的64位整数，用number\|bigint表示          |
| sfixed32 | number          | 固定长度的有符号32位整数              |
| sfixed64 | number\|bigint  | 固定长度的有符号64位整数，用number\|bigint表示       |
| bool | boolean         | 布尔值                        |
| string | string          | 字符串                        |
| bytes | Uint8array      | 二进制数据                      |
| enum | number          | 枚举类型，使用数值表示                |
| message | interface/class | 消息类型，使用接口和类表示              |

### 2.2 整数类型转换

```protobuf
syntax = "proto3";

message integer_test_pb3 {
  int32 int32_value = 1;
  int64 int64_value = 2;
  uint32 uint32_value = 3;
  uint64 uint64_value = 4;
  sint32 sint32_value = 5;
  sint64 sint64_value = 6;
  fixed32 fixed32_value = 7;
  fixed64 fixed64_value = 8;
  sfixed32 sfixed32_value = 9;
  sfixed64 sfixed64_value = 10;
}
```

**生成 ArkTS：**

```arkts
export interface Iinteger_test_pb3 {
  int32_value?: number;
  int64_value?: number|bigint;
  uint32_value?: number;
  uint64_value?: number|bigint;
  sint32_value?: number;
  sint64_value?: number|bigint;
  fixed32_value?: number;
  fixed64_value?: number|bigint;
  sfixed32_value?: number;
  sfixed64_value?: number|bigint;
}
```

### 2.3 浮点数类型转换

```protobuf
syntax = "proto3";

message float_test_pb3 {
  double double_value = 1;
  float float_value = 2;
}
```

**生成 ArkTS：**

```arkts
export interface Ifloat_test_pb3 {
  double_value?: number;
  float_value?: number;
}
```

### 2.4 布尔类型转换

```protobuf
syntax = "proto3";

message bool_test_pb3 {
  bool bool_value = 1;
}
```

**生成 ArkTS：**

```arkts
export interface Ibool_test_pb3 {
  bool_value?: boolean;
}
```

### 2.5 字符串类型转换

```protobuf
syntax = "proto3";

message string_test_pb3 {
  string string_value = 1;
}
```

**生成 ArkTS：**

```arkts
export interface Istring_test_pb3 {
  string_value?: string;
}
```

### 2.6 字节类型转换

```protobuf
syntax = "proto3";

message bytes_test_pb3 {
  bytes bytes_value = 1;
}
```

**生成 ArkTS：**

```arkts
export interface Ibytes_test_pb3 {
  bytes_value?: Uint8Array;
}
```

### 2.7 枚举类型转换

```protobuf
syntax = "proto3";

enum enum_test_pb3_enum {
  ENUM_TEST_PB3_UNKNOWN = 0;
  ENUM_TEST_PB3_ACTIVE = 1;
  ENUM_TEST_PB3_INACTIVE = 2;
}

message enum_test_pb3 {
  enum_test_pb3_enum enum_value = 1;
}
```

**生成 ArkTS：**

```arkts
export enum enum_test_pb3_enum {
  ENUM_TEST_PB3_UNKNOWN = 0,
  ENUM_TEST_PB3_ACTIVE = 1,
  ENUM_TEST_PB3_INACTIVE = 2
}

export interface Ienum_test_pb3 {
  enum_value?: enum_test_pb3_enum;
}
```

## 3. Import生成规则

protobuf 的 import 语句在 ArkTS 中转换为对应的 import 语句。

## 4. Package生成规则

protobuf 的 package 语句在 ArkTS 中转换为对应的 namespace。
package命名规则如下：

- 由点分隔的标识符组成（如com.example.project)；
- 每个标识符只能包含：小写字母（a-z）、数字（0-9）、下划线（_)、点（.）、大写字母（A-Z，不建议但未限制）；
- 标识符不能包含：连字符（-）、空格、特殊符号（@、#、$ 等）；
- 禁止以数字或点开头，禁止以点结尾；
- 层级限制：用点（.）分隔层级，建议层级不超过 5 层（避免冗长，如 a.b.c.d.e.f 不推荐）。

## 5. Message生成规则

### 5.1 基础方法定义

#### constructor(默认生成)

**定义：**

```arkts
constructor(properties?: IclassName);
```

**参数：**

| 参数名 | 类型 | 必填 | 默认值 | 说明 |
|--------|------|------|--------|------|
| properties | IclassName | 否 | undefined | 消息对象的属性 |

**返回值：**

| 类型 | 说明 |
|------|------|
| className | 返回消息类的实例 |

**接口说明：**

构造一个新的 message 对象，properties 参数是可选的，可以传入一个包含消息字段的对象来初始化 message。

**使用示例：**

```arkts
const message = new className({
  field1: value1,
  field2: value2
});
```

#### create(默认不生成，可通过enableFunctions控制是否生成)

**定义：**

```arkts
public static create(properties?: IclassName): className;
```

**参数：**

| 参数名 | 类型 | 必填 | 默认值 | 说明 |
|--------|------|------|--------|------|
| properties | IclassName | 否 | undefined | 消息对象的属性 |

**返回值：**

| 类型 | 说明 |
|------|------|
| className | 返回消息类的实例 |

**接口说明：**

静态工厂方法，用于创建一个新的 message 对象。

**使用示例：**

```arkts
const message = className.create({
  field1: value1,
  field2: value2
});
```

#### encode(默认生成，可通过enableFunctions控制是否生成)

**定义：**

```arkts
public static encode(message:  IclassName): ArrayBuffer | undefined;
```

**参数：**

| 参数名 | 类型 | 必填 | 默认值 | 说明 |
|--------|------|------|--------|------|
| message | className/IclassName | 是 | - | 要编码的消息对象 |

**返回值：**

| 类型 | 说明 |
|------|------|
| Uint8Array | 返回编码后的二进制数据 |

**接口说明：**

将 message 对象编码为二进制数据。

**使用示例：**

```arkts
const binary = className.encode(message);
```

#### decode(默认生成，可通过enableFunctions控制是否生成)

**定义：**

```arkts
public static decode(buffer: collections.ArrayBuffer|ArrayBuffer): className | undefined;
```

**参数：**

| 参数名 | 类型 | 必填 | 默认值 | 说明 |
|--------|------|------|--------|------|
| buffer | collections.ArrayBuffer/ArrayBuffer | 是 | - | 要解码的二进制数据 |

**返回值：**

| 类型 | 说明 |
|------|------|
| className | 返回解码后的消息对象，解析失败返回undefined |

**接口说明：**

将二进制数据解码为 message 对象。

**使用示例：**

```arkts
const message = className.decode(arrayBuffer);
```

#### fromObject(默认生成，可通过enableFunctions控制是否生成)

**定义：**

```arkts
public static fromObject(object: Record<string, ESObject>): className;
```

**参数：**

| 参数名 | 类型 | 必填 | 默认值 | 说明 |
|--------|------|------|--------|------|
| object | Record<string, ESObject> | 是 | - | 普通 JavaScript 对象 |

**返回值：**

| 类型 | 说明 |
|------|------|
| className | 返回转换后的消息对象 |

**接口说明：**

将普通 JavaScript 对象转换为 message 对象。

**使用示例：**

```arkts
const message = className.fromObject({
  field1: value1,
  field2: value2
});
```

#### toObject(默认生成，可通过enableFunctions控制是否生成)

**定义：**

```arkts
public static toObject(message: className): Record<string, ESObject>;
```

**参数：**

| 参数名 | 类型 | 必填 | 默认值 | 说明 |
|--------|------|------|--------|------|
| message | className | 是 | - | 消息对象 |

**返回值：**

| 类型 | 说明 |
|------|------|
| Record<string, ESObject> | 返回转换后的普通 JavaScript 对象 |

**接口说明：**

将 message 对象转换为普通 JavaScript 对象。

**使用示例：**

```arkts
const object = className.toObject(message);
```

#### verify(默认生成，可通过enableFunctions控制是否生成)

**定义：**

```arkts
public static verify(message: Record<string, ESObject>): string | null;
```

**参数：**

| 参数名 | 类型 | 必填 | 默认值 | 说明 |
|--------|------|------|--------|------|
| message | Record<string, ESObject> | 是 | - | 要验证的对象 |

**返回值：**

| 类型 | 说明 |
|------|------|
| string/null | 如果验证失败，返回错误信息；否则返回 null |

**接口说明：**

验证对象是否符合 message 的格式要求。

**使用示例：**

```arkts
const error = className.verify(object);
if (error) {
  throw new Error(error);
}
```

#### getTypeUrl(默认生成，可通过enableFunctions控制是否生成)

**定义：**

```arkts
public static getTypeUrl(typeUrlPrefix?: string): string;
```

**参数：**

| 参数名 | 类型 | 必填 | 默认值 | 说明 |
|--------|------|------|--------|------|
| typeUrlPrefix | string | 否 | "type.googleapis.com" | 类型 URL 前缀 |

**返回值：**

| 类型 | 说明 |
|------|------|
| string | 返回消息类型的 URL |

**接口说明：**

获取消息类型的 URL，用于 Any 类型。

**使用示例：**

```arkts
const typeUrl = className.getTypeUrl();
```

## 6. 字段类型详解

### 6.1 Singular 字段

**生成规则：**

1. singular 的任何类型：用 private 修饰，名称改为 "_"+name，封装 get 和 set 方法。

#### 基本类型

```protobuf
singular string singular_string = 1;
```

**生成 ArkTS：**

```arkts
private _singular_string?: string;

get singular_string(): string | undefined {
    return this._singular_string === undefined ? "" : this._singular_string;
}

set singular_string(value: string | undefined) {
    this._singular_string = value;
}
```

#### 枚举

```protobuf
singular_test_pb3_enum singular_enum_no_default = 3;
```

**生成 ArkTS：**

```arkts
private _singular_enum_no_default?: singular_enum_no_default;

get singular_enum_no_default(): singular_enum_no_default | undefined {
    return this._singular_enum_no_default === undefined ? 0 : this._singular_enum_no_default;
}

set singular_enum_no_default(code: singular_enum_no_default | undefined) {
    if (code !== undefined && (code !== 0 && code !== 1 && code !== 2)) {
        throw new Error('invalid enum code');
    }
    this._singular_enum_no_default = code;
}
```

#### Message

```protobuf
singular_test_pb3_message singular_message = 4;
```

**生成 ArkTS：**

```arkts
private _singular_message?: Isingular_test_pb3_message;

get singular_message(): singular_test_pb3_message | undefined {
    return this._singular_message === undefined ? new singular_test_pb3_message() : this._singular_message;
}

set singular_message(value: singular_test_pb3_message | undefined) {
    this._singular_message = value;
}

public hasSingularMessage(): boolean {
    return this.singular_message !== undefined;
}
```

### 6.2 Optional 字段

**生成规则：**

1. optional 的任何类型：用 private 修饰，均为可选属性，名称修改为 "_"+name，封装 get、set 和 has 方法，默认值放在 get 方法内。

#### 基本类型（不带默认值）

```protobuf
optional string optional_string_no_default = 1;
```

**生成 ArkTS：**

```arkts
private _optional_string_no_default?: string;

get optional_string_no_default(): string | undefined {
    return this._optional_string_no_default === undefined ? "" : this._optional_string_no_default;
}

set optional_string_no_default(value: string | undefined) {
    this._optional_string_no_default = value;
}

public hasOptionalStringNoDefault(): boolean {
    return this._optional_string_no_default !== undefined;
}
```

#### 基本类型（带默认值）

```protobuf
optional string optional_string_has_default = 2 [default = "default_string"];
```

**生成 ArkTS：**

```arkts
private _optional_string_has_default?: string;

get optional_string_has_default(): string | undefined {
    return this._optional_string_has_default === undefined ? "default_string" : this._optional_string_has_default;
}

set optional_string_has_default(value: string | undefined) {
    this._optional_string_has_default = value;
}

public hasOptionalStringHasDefault(): boolean {
    return this._optional_string_has_default !== undefined;
}
```

#### 枚举（不带默认值）

```protobuf
optional optional_test_pb2_enum optional_enum_no_default = 3;
```

**生成 ArkTS：**

```arkts
private _optional_enum_no_default?: number;

get optional_enum_no_default(): number | undefined {
    return this._optional_enum_no_default;
}

set optional_enum_no_default(code: number | undefined) {
    if (code !== undefined && (code !== 0 && code !== 1 && code !== 2)) {
        throw new Error('invalid enum code');
    }
    this._optional_enum_no_default = code;
}

public hasOptionalEnumNoDefault(): boolean {
    return this._optional_enum_no_default !== undefined;
}
```

#### 枚举（带默认值）

```protobuf
optional optional_test_pb2_enum optional_enum_has_default = 4 [default = OPTIONAL_TEST_PB2_ACTIVE];
```

**生成 ArkTS：**

```arkts
private _optional_enum_has_default?: number;

get optional_enum_has_default(): number | undefined {
    return this._optional_enum_has_default === undefined ? 1 : this._optional_enum_has_default;
}

set optional_enum_has_default(code: number | undefined) {
    if (code !== undefined && (code !== 0 && code !== 1 && code !== 2)) {
        throw new Error('invalid enum code');
    }
    this._optional_enum_has_default = code;
}

public hasOptionalEnumHasDefault(): boolean {
    return this._optional_enum_has_default !== undefined;
}
```

#### Message

```protobuf
optional optional_test_pb2_message optional_message = 5;
```

**生成 ArkTS：**

```arkts
private _optional_message?: Ioptional_test_pb2_message;

get optional_message(): optional_test_pb2_message | undefined {
    return this._optional_message === undefined ? new optional_test_pb2_message() : this._optional_message;
}

set optional_message(value: optional_test_pb2_message | undefined) {
    this._optional_message = value;
}

public hasOptionalMessage(): boolean {
    return this._optional_message !== undefined;
}
```

### 6.3 Required 字段

**生成规则：**

1. required 的任何类型：属性均自带默认值，非可选属性，如果显式设置了就调整为设置的默认值，否则使用系统默认。
2. required 的除 enum 以外任何类型：均为 public+原名。

#### 基本类型（不带默认值）

```protobuf
required string required_string_no_default = 1;
```

**生成 ArkTS：**

```arkts
required_string_no_default: string = "";
```

#### 基本类型（带默认值）

```protobuf
required string required_string_has_default = 2 [default = "default_string"];
```

**生成 ArkTS：**

```arkts
required_string_has_default: string = "default_string";
```

#### 枚举（不带默认值）

```protobuf
required required_test_pb2_enum required_enum_no_default = 5;
```

**生成 ArkTS：**

```arkts
private _required_enum_no_default: number = 0;

get required_enum_no_default(): number {
    return this._required_enum_no_default;
}

set required_enum_no_default(code: number) {
    if (code !== 0 && code !== 1 && code !== 2) {
        throw new Error('invalid enum code');
    }
    this._required_enum_no_default = code;
}
```

#### 枚举（带默认值）

```protobuf
required required_test_pb2_enum required_enum_has_default = 6 [default = REQUIRED_TEST_PB2_ACTIVE];
```

**生成 ArkTS：**

```arkts
private _required_enum_has_default: number = 1;

get required_enum_has_default(): number {
    return this._required_enum_has_default;
}

set required_enum_has_default(code: number) {
    if (code !== 0 && code !== 1 && code !== 2) {
        throw new Error('invalid enum code');
    }
    this._required_enum_has_default = code;
}
```

#### Message

```protobuf
required required_test_pb2_message required_message = 7;
```

**生成 ArkTS：**

```arkts
required_message: Irequired_test_pb2_message = new required_test_pb2_message();
```

### 6.4 Repeated 字段

**生成规则：**

1. repeated 的任何类型：都有默认值，且默认值统一为空 array。
2. required 除 enum 以外的任何类型：均为 public+原名。

#### 基本类型

```protobuf
repeated string repeated_string = 1;
```

**生成 ArkTS：**

```arkts
repeated_string: collections.Array = new collections.Array();
```

#### 枚举

```protobuf
repeated repeated_test_pb3_enum repeated_enum = 3;
```

**生成 ArkTS：**

```arkts
private _repeated_enum: collections.Array = new collections.Array();

get repeated_enum(): collections.Array {
    return this._repeated_enum;
}

set repeated_enum(values: collections.Array) {
    if (values !== undefined) {
        for (let code of values) {
            if (code !== 0 && code !== 1 && code !== 2) {
                throw new Error('invalid enum code');
            }
        }
        this._repeated_enum = values;
    }
}
```

#### Message

```protobuf
repeated repeated_test_pb3_message repeated_message = 4;
```

**生成 ArkTS：**

```arkts
repeated_message: collections.Array<Irepeated_test_pb3_message> = new collections.Array();
```

### 6.5 Map 字段

**生成规则：**

1. 对于所有类型，默认值均为空 map。
2. 对于 map 的除 value 为枚举以外的所有类型：均用 public+原名。

#### 基本类型

```protobuf
map<string, double> map_string_double = 14;
```

**生成 ArkTS：**

```arkts
map_string_double: collections.Map<string, number> = new collections.Map();
```

#### 枚举

```protobuf
map<string, map_test_pb3_enum> map_string_enum = 16;
```

**生成 ArkTS：**

```arkts
private _map_string_enum: collections.Map<string, number> = new collections.Map();

get map_string_enum(): collections.Map<string, number> {
    return this._map_string_enum;
}

set map_string_enum(enumMap: collections.Map<string, number>) {
    if (enumMap !== undefined) {
        enumMap.forEach((code: number, key: string) => {
            if (code !== 0 && code !== 1 && code !== 2) {
                throw new Error('invalid enum code');
            }
        });
        this._map_string_enum = enumMap;
    }
}
```

#### Message

```protobuf
map<string, map_test_pb3_inner> map_string_message = 17;
```

**生成 ArkTS：**

```arkts
map_string_message: collections.Map<string, Imap_test_pb3_inner> = new collections.Map();
```

### 6.6 Oneof 字段

**生成规则：**

1. 对于 oneof 的所有类型：均用 private 修饰，名称改为 "_"+name。
2. 对于 oneof 的顶层字段：非可选，类型为 oneof 内部所有字段的类型联合。封装 get 方法。
3. 对于 oneof 内部的所有字段：均为可选字段，封装 set、get、has 方法。

#### 基本类型

```protobuf
oneof string_int32 {
    string string_int32_0 = 1;
    int32 string_int32_1 = 2;
}
```

**生成 ArkTS：**

```arkts
set string_int32_0(value: string | undefined) {
    this._string_int32_1 = undefined;
    this._string_int32_0 = value;
    this._string_int32 = value;
}

get string_int32_0(): string | undefined {
    return this._string_int32_0;
}

public hasStringInt32_0(): boolean {
    return this._string_int32_0 !== undefined;
}

set string_int32_1(value: number | undefined) {
    this._string_int32_0 = undefined;
    this._string_int32_1 = value;
    this._string_int32 = value;
}

get string_int32_1(): number | undefined {
    return this._string_int32_1;
}

public hasStringInt32_1(): boolean {
    return this._string_int32_1 !== undefined;
}

get string_int32(): string | number | undefined {
    return this._string_int32;
}
```

#### 枚举

```protobuf
oneof string_enum {
    string string_enum_0 = 3;
    oneof_test_pb3_enum string_enum_1 = 4;
}
```

**生成 ArkTS：**

```arkts
set string_enum_0(value: string | undefined) {
    this._string_enum_1 = undefined;
    this._string_enum_0 = value;
    this._string_enum = value;
}

get string_enum_0(): string | undefined {
    return this._string_enum_0;
}

public hasStringEnum_0(): boolean {
    return this._string_enum_0 !== undefined;
}

set string_enum_1(value: number | undefined) {
    this._string_enum_0 = undefined;
    if (value !== 0 && value !== 1 && value !== 2) {
        throw new Error('invalid enum code');
    }
    this._string_enum_1 = value;
    this._string_enum = value;
}

get string_enum_1(): number | undefined {
    return this._string_enum_1;
}

public hasStringEnum_1(): boolean {
    return this._string_enum_1 !== undefined;
}

get string_enum(): string | number | undefined {
    return this._string_enum;
}
```

#### Message

```protobuf
oneof string_message {
    string string_message_0 = 7;
    oneof_test_pb3_message string_message_1 = 8;
}
```

**生成 ArkTS：**

```arkts
set string_message_0(value: string | undefined) {
    this._string_message_1 = undefined;
    this._string_message_0 = value;
    this._string_message = value;
}

get string_message_0(): string | undefined {
    return this._string_message_0;
}

public hasStringMessage_0(): boolean {
    return this._string_message_0 !== undefined;
}

set string_message_1(value: Ioneof_test_pb3_message | undefined) {
    this._string_message_0 = undefined;
    this._string_message_1 = value;
    this._string_message = value;
}

get string_message_1(): Ioneof_test_pb3_message | undefined {
    return this._string_message_1;
}

public hasStringMessage_1(): boolean {
    return this._string_message_1 !== undefined;
}

get string_message(): string | Ioneof_test_pb3_message | undefined {
    return this._string_message;
}
```

#### 只有一个 oneof 字段（处理为 optional）

```protobuf
oneof onlyone {
    string onlyone_0 = 9;
}
```

**生成 ArkTS：**

```arkts
private _onlyone_0?: string;

get onlyone_0(): string | undefined {
    return this._onlyone_0 === undefined ? "" : this._onlyone_0;
}

set onlyone_0(value: string | undefined) {
    this._onlyone_0 = value;
}

public hasOnlyone_0(): boolean {
    return this._onlyone_0 !== undefined;
}
```

## 7. 特殊类型处理

### 7.1 枚举类型

**生成规则：**

1. 对于所有枚举字段，均用 private 修饰，名称改为 "_"+name，类型用 number，封装 get 和 set 方法。
2. setter 方法中会检查设置的值是否属于枚举类型中的值，存在就正常设置，不存在就抛异常。

**示例：**

```protobuf
syntax = "proto3";
enum enum_test_pb3_enum {
    ENUM_TEST_PB3_UNKNOWN = 0;
    ENUM_TEST_PB3_ACTIVE = 1;
    ENUM_TEST_PB3_INACTIVE = 2;
}

message enum_test_pb3 {
    enum_test_pb3_enum singular_integer_enum = 1;
}
```

**生成 ArkTS：**

```arkts
export class enum_test_pb3 implements Ienum_test_pb3 {
    private _singular_integer_enum?: number;

    get singular_integer_enum(): number | undefined {
        return this._singular_integer_enum === undefined ? 0 : this._singular_integer_enum;
    }

    set singular_integer_enum(code: number | undefined) {
        if (code !== undefined && (code !== 0 && code !== 1 && code !== 2)) {
            throw new Error('invalid enum code');
        }
        this._singular_integer_enum = code;
    }
}
```

### 7.2 类型嵌套

**生成规则：**

当 message 内部存在嵌套 message 或者嵌套 enum 时，生成与 message 的 namespace，将嵌套类型定义在该 namespace 下。

```protobuf
message nested_test_pb3 {
    message nested_test_pb3_message {
        string content = 1;
    }
    nested_test_pb3_message nested_message = 1;
    enum nested_test_pb3_enum {
        UNKNOWN = 0;
        ACTIVE = 1;
        INACTIVE = 2;
    }
    nested_test_pb3_enum nested_enum = 2;
}
```

**生成 ArkTS：**

```arkts
export class nested_test_pb3 implements Inested_test_pb3 {
    private _nested_message?: nested_test_pb3.Inested_test_pb3_message;
    private _nested_enum?: number;
}

export namespace nested_test_pb3 {
    export enum nested_test_pb3_enum {
    }

    export class nested_test_pb3_message implements Inested_test_pb3_message {
    }
}
```

### 7.3 Any 类型

**生成规则：**

google.protobuf.Any为系统对象，Any生成的对象存放在核心库中，生成规则和其他Message类型类似。核心库提供Sendable的Any和非Sendable的Any，如下所示

1、支持Sendable的Any
```typescript
/** Properties of a Any. */
export interface IAny extends ISendable {
/** Any type_url. */
type_url?: string | undefined;

/** Any value. */
value?: collections.Uint8Array | undefined;
}

/** Represents a Any. */
@Sendable
export class Any implements IAny {
  /** Any type_url. */
  type_url?: string = '';
  /** Any value. */
  value?: collections.Uint8Array = new collections.Uint8Array();
  //其他代码
}
```

2、非sendable的Any
```typescript
/** Properties of a Any. */
export interface IAny {
/** Any type_url. */
type_url?: string | undefined;

/** Any value. */
value?: Uint8Array | undefined;
}

/** Represents a Any. */
export class Any implements IAny {
  /** Any type_url. */
  type_url?: string = '';
  /** Any value. */
  value?: Uint8Array = new Uint8Array();
  //其他代码
}
```

3、对外暴露的Any接口
```typescript
export { addAnyOption as addSendableAnyOption,
  IAny as ISendableAny,
  Any as SendableAny } from './src/main/ets/protobufs/SendableAny';

export { addAnyOption as addAnyOption, IAny as IAny, Any as Any } from './src/main/ets/protobufs/Any';
```


## 8. 默认值规则

1. proto3 中不允许使用 default 设置默认值，proto2 支持。
2. 不允许为 repeated、map、message 显式设置默认值。

## 9. 不支持的特性

### 9.1 Extensions（不支持）

proto2 支持 extensions，保留一块区域用于后续扩展。

**示例：**

```protobuf
syntax = "proto2";
package userpkg;

message user {
    extensions 100 to 199;
}

extend user {
    optional string extra_info = 101;
}
```

**竞品实现：**

```arkts
".userpkg.extraInfo"?: (string|null);
user.prototype[".userpkg.extraInfo"] = "";
```

### 9.2 Option（暂不支持）

option 用来描述配置信息，例如生成模式、package 名、类名等。

**示例：**

```protobuf
option optimize_for = LITE_RUNTIME;
option java_package = "tencent.im.msg"
option java_outer_classname = "nt_msg_common";
```

和 ArkTS 生成无关。

| 字段 | 类型 | 说明 |
|------|------|------|
| java_package | string | 指定生成的 Java 包 |
| java_outer_classname | string | Java 生成器使用的外部类名 |
| java_multiple_files | bool | Java 每个 message 生成独立文件 |
| java_generate_equals_and_hash | bool | Java 生成 equals/hashCode 方法 |
| java_string_check_utf8 | bool | Java 生成 UTF-8 检查 |
| optimize_for | enum (SPEED/CODE_SIZE/LITE_RUNTIME) | 生成代码优化方式 |
| go_package | string | Go 生成包路径 |
| cc_generic_services | bool | C++ 是否生成通用 service |
| java_generic_services | bool | Java 是否生成通用 service |
| py_generic_services | bool | Python 是否生成通用 service |
| deprecated | bool | 标记整个文件为废弃 |
| cc_enable_arenas | bool | C++ 是否启用 arena 内存优化 |
| objc_class_prefix | string | Objective-C 类前缀 |
| csharp_namespace | string | C# 命名空间 |
| php_namespace | string | PHP 命名空间 |
| swift_prefix | string | Swift 类名前缀 |
| ruby_package | string | Ruby 模块名 |
| uninterpreted_option | repeated | 未知或自定义 option，会保留 |

## 10. Service生成规则

service 是用于定义 RPC（Remote Procedure Call）接口的机制，它描述了客户端可以调用的远程方法及其请求和响应消息类型。service 并不生成数据结构，而是生成接口（stub）用于网络调用。

**生成规则：**

1. service 生成对应 interface，属性包含所有 rpc 方法。
2. 每个 rpc 方法生成回调版本和 promise 版本。
3. 仅支持接口，GRPC 的完整功能不支持。

**示例：**

```protobuf
syntax = "proto3";
package service;

service UserService {
    rpc CreateUser (CreateUserRequest) returns (CreateUserResponse);
}

message CreateUserRequest {
    string name = 1;
    int32 age = 2;
}

message CreateUserResponse {
    string user_id = 1;
}
```

**生成 ArkTS：**

```arkts
export interface UserService {
    CreateUser(request: service.ICreateUserRequest, callback: (error: Error | null, response?: service.ICreateUserResponse) => void): void;
    CreateUser(request: service.ICreateUserRequest): Promise<service.ICreateUserResponse>;
}
```

### 自定义 Service 生成规则

除了默认的 Service 生成规则，插件还支持通过动态库方式自定义生成 Service 接口代码。开发者可以实现自定义的代码生成逻辑，以满足特定的业务需求。

**自定义生成的优势：**
- 可根据业务需求定制代码结构和命名规则
- 支持生成RPC服务端实现骨架、客户端调用代码等扩展功能

更多详细信息和实现指南，请参考：[PBServiceCustomGenerator 示例项目](../TurboTransSample/PBServiceCustomGenerator/README.md)
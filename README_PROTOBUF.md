# TurboTransProtobuf

TurboTrans 作为高性能序列化解决方案，为开发者提供了功能完备、性能高效的序列化框架。TurboTransProtobuf为TurboTrans的子模块，为开发者提供高性能、易用性强的Protobuf语法生成库，对标竞品平台，满足开发者对Protobuf解析的性能、功能、实现简便的诉求

## 特性

- 支持简单类型序列化
- 支持map、oneof、any等类型
- 支持proto2和proto3
- 支持singular、optional、required、repeated等proto关键字
- 支持sendable
- 支持转换命名空间


## 依赖系统版本

SDK: API 12 Release及以上

## 快速开始

### 1. 安装依赖

#### 使用 ohpm 安装

```shell
# 安装序列化框架核心库
ohpm install @hadss/turbo-trans-protobuf
```

### 2. 配置编译插件

#### 依赖配置

修改工程根目录下的 `hvigor/hvigor-config.json` 文件，加入序列化编译插件：

```json5
{
  "modelVersion": "6.0.0",
  "dependencies": {
    "@hadss/turbo-trans-protobuf-plugin": "^1.0.0"
    // 使用npm仓版本号
  }
  // ...其余配置
}
```

#### 插件配置

修改工程根目录下的 `hvigorfile.ts`，使用序列化编译插件：

```typescript
// 工程根目录/hvigorfile.ts
import { turboTransProtobufPlugin } from "@hadss/turbo-trans-protobuf-plugin"
export default {
  system: appTasks,
  plugins: [
    turboTransProtobufPlugin({
      saveDir: 'src/generated/ArkTS', // 保存路径
      ignoreModuleNames: ['TurboTransCore' , 'PerformanceBaseline'], // 忽略模块
      sendable: false,// 是否开启sendable
      debug:false,// 是否debug模式
      scanDir: ['protofile', 'src/main'],//
    }),
  ]
}
```

### 3. 编写proto文件

按照proto规范编写proto文件,参考链接https://protobuf.com.cn/programming-guides/editions/

```proto
syntax = "proto3";

enum optional_test_pb3_enum {
  OPTIONAL_TEST_PB3_UNKNOWN = 0;
  OPTIONAL_TEST_PB3_ACTIVE = 1;
  OPTIONAL_TEST_PB3_INACTIVE = 2;
}

message optional_test_pb3_message {
    string content = 1;
}

message optional_test_pb3 {
  optional string optional_string = 1;
  optional optional_test_pb3_enum optional_enum = 2;
  optional optional_test_pb3_message optional_message = 3;
}

```

生成的代码
```
// Auto-generated ArkTS file: protofile/optional_test_pb3

import { lang } from '@kit.ArkTS';
import { addFileDescriptor, encode, decode } from '@hadss/turbo-trans-protobuf';

let addFileDescriptorSuccess: boolean = false;
let DESC_BASE64: string = 
        "CucDCiFwcm90b2ZpbGUvb3B0aW9uYWxfdGVzdF9wYjMucHJvdG8iNQoZb3B0aW9uYWxfdGVzdF9wYjNfbWVzc2FnZRIYCgdjb250" +
        "ZW50GAEgASgJUgdjb250ZW50IosCChFvcHRpb25hbF90ZXN0X3BiMxIsCg9vcHRpb25hbF9zdHJpbmcYASABKAlIAFIOb3B0aW9u" +
        "YWxTdHJpbmeIAQESQQoNb3B0aW9uYWxfZW51bRgCIAEoDjIXLm9wdGlvbmFsX3Rlc3RfcGIzX2VudW1IAVIMb3B0aW9uYWxFbnVt" +
        "iAEBEkoKEG9wdGlvbmFsX21lc3NhZ2UYAyABKAsyGi5vcHRpb25hbF90ZXN0X3BiM19tZXNzYWdlSAJSD29wdGlvbmFsTWVzc2Fn" +
        "ZYgBAUISChBfb3B0aW9uYWxfc3RyaW5nQhAKDl9vcHRpb25hbF9lbnVtQhMKEV9vcHRpb25hbF9tZXNzYWdlKnUKFm9wdGlvbmFs" +
        "X3Rlc3RfcGIzX2VudW0SHQoZT1BUSU9OQUxfVEVTVF9QQjNfVU5LTk9XThAAEhwKGE9QVElPTkFMX1RFU1RfUEIzX0FDVElWRRAB" +
        "Eh4KGk9QVElPTkFMX1RFU1RfUEIzX0lOQUNUSVZFEAJiBnByb3RvMw==";

if (!addFileDescriptorSuccess) {
  addFileDescriptorSuccess = addFileDescriptor(DESC_BASE64);
}

export enum optional_test_pb3_enum {
  OPTIONAL_TEST_PB3_UNKNOWN = 0,
  OPTIONAL_TEST_PB3_ACTIVE = 1,
  OPTIONAL_TEST_PB3_INACTIVE = 2
}

type ISendable = lang.ISendable;
export interface Ioptional_test_pb3_message extends ISendable {
  content?: string | undefined;
}

@Sendable
export class optional_test_pb3_message implements Ioptional_test_pb3_message {
  content?: string = "";

  constructor(properties?: Ioptional_test_pb3_message) {
    if (properties !== undefined) {
      this.content = properties.content;
    }
  }

  public static create(properties?: Ioptional_test_pb3_message): optional_test_pb3_message {
    return new optional_test_pb3_message(properties);
  }

  public static encode(message: Ioptional_test_pb3_message): ArrayBuffer {
    return encode(message, "optional_test_pb3_message");
  }

  public static decode(buffer: ArrayBuffer): Ioptional_test_pb3_message {
    const plainObject: ESObject = decode(buffer, "optional_test_pb3_message");
    return plainObject as Ioptional_test_pb3_message;
  }

  public static fromObject(object: Record<string, ESObject>): optional_test_pb3_message {
    let res: optional_test_pb3_message = new optional_test_pb3_message();
    if (object['content'] !== undefined) {
      if (typeof object['content'] !== 'string') throw new Error('optional_test_pb3_message.content: string expected');
        res.content = object['content'];
    }
    return res;
  }

  public static toObject(message: optional_test_pb3_message, options?: ESObject): Record<string, ESObject> {
    let res: Record<string, ESObject> = {};
    res['content'] = message.content;
    return res;
  }

  public toJSON(): Record<string, ESObject> {
    return optional_test_pb3_message.toObject(this, undefined);
  }

  public static verify(plainObject: Record<string, ESObject>): string | null {
    if (plainObject['content'] !== undefined) {
      if (typeof plainObject['content'] !== 'string') return 'optional_test_pb3_message.content: string expected';
    }
    return null;
  }

  public static getTypeUrl(typeUrlPrefix?: string): string {
    if (typeUrlPrefix === undefined) {
      typeUrlPrefix = "type.googleapis.com";
    }
    return typeUrlPrefix + "/optional_test_pb3_message";
  }

}
type ISendable = lang.ISendable;
export interface Ioptional_test_pb3 extends ISendable {
  optionalString?: string | undefined;
  optionalEnum?: number | undefined;
  optionalMessage?: Ioptional_test_pb3_message | undefined;
}

@Sendable
export class optional_test_pb3 implements Ioptional_test_pb3 {
  private _optionalString?: string;
  private _optionalEnum?: number;
  private _optionalMessage?: Ioptional_test_pb3_message;

  get optionalString(): string | undefined {
    return this._optionalString === undefined ? "" : this._optionalString;
  }

  set optionalString(value: string | undefined) {
    this._optionalString = value;
  }

  public hasOptionalString(): boolean {
    return this._optionalString !== undefined;
  }

  get optionalEnum(): number | undefined {
    return this._optionalEnum === undefined ? 0 : this._optionalEnum;
  }

  set optionalEnum(code: number | undefined) {
    if (code !== undefined && (code !== 0 && code !== 1 && code !== 2)) {
      throw new Error('invalid enum code');
    }
    this._optionalEnum = code;
  }

  public hasOptionalEnum(): boolean {
    return this._optionalEnum !== undefined;
  }

  get optionalMessage(): Ioptional_test_pb3_message | undefined {
    return this._optionalMessage === undefined ? new optional_test_pb3_message() : this._optionalMessage;
  }

  set optionalMessage(value: Ioptional_test_pb3_message | undefined) {
    this._optionalMessage = value;
  }

  public hasOptionalMessage(): boolean {
    return this._optionalMessage !== undefined;
  }

  constructor(properties?: Ioptional_test_pb3) {
    if (properties !== undefined) {
      this.optionalString = properties.optionalString;
      this.optionalEnum = properties.optionalEnum;
      this.optionalMessage = properties.optionalMessage;
    }
  }

  public static create(properties?: Ioptional_test_pb3): optional_test_pb3 {
    return new optional_test_pb3(properties);
  }

  public static encode(message: Ioptional_test_pb3): ArrayBuffer {
    return encode(message, "optional_test_pb3");
  }

  public static decode(buffer: ArrayBuffer): Ioptional_test_pb3 {
    const plainObject: ESObject = decode(buffer, "optional_test_pb3");
    return plainObject as Ioptional_test_pb3;
  }

  public static fromObject(object: Record<string, ESObject>): optional_test_pb3 {
    let res: optional_test_pb3 = new optional_test_pb3();
    if (object['optionalString'] !== undefined) {
      if (typeof object['optionalString'] !== 'string') throw new Error('optional_test_pb3.optionalString: string expected');
        res.optionalString = object['optionalString'];
    }
    if (object['optionalEnum'] !== undefined) {
      if (object['optionalEnum'] !== 0 && object['optionalEnum'] !== 1 && object['optionalEnum'] !== 2) throw new Error('optional_test_pb3.optionalEnum: valid enum code expected');
        res.optionalEnum = object['optionalEnum'];
    }
    if (object['optionalMessage'] !== undefined) {
      if (typeof object['optionalMessage'] !== 'object') throw new Error('optional_test_pb3.optionalMessage: object expected');
        res.optionalMessage = optional_test_pb3_message.fromObject(object['optionalMessage'])}
    return res;
  }

  public static toObject(message: optional_test_pb3, options?: ESObject): Record<string, ESObject> {
    let res: Record<string, ESObject> = {};
    if (message.hasOptionalString() === true) {
      res['optionalString'] = message.optionalString;
    }
    if (message.hasOptionalEnum() === true) {
      res['optionalEnum'] = message.optionalEnum;
    }
    if (message.hasOptionalMessage() === true) {
      res['optionalMessage'] = message.optionalMessage;
    }
    return res;
  }

  public toJSON(): Record<string, ESObject> {
    return optional_test_pb3.toObject(this, undefined);
  }

  public static verify(plainObject: Record<string, ESObject>): string | null {
    if (plainObject['optionalString'] !== undefined) {
      if (typeof plainObject['optionalString'] !== 'string') return 'optional_test_pb3.optionalString: string expected';
    }
    if (plainObject['optionalEnum'] !== undefined) {
      if (plainObject['optionalEnum'] !== 0 && plainObject['optionalEnum'] !== 1 && plainObject['optionalEnum'] !== 2) return 'optional_test_pb3.optionalEnum: valid enum code expected';
    }
    if (plainObject['optionalMessage'] !== undefined) {
      if (typeof plainObject['optionalMessage'] !== 'object') return 'optional_test_pb3.optionalMessage: object expected';
      const err_optionalMessage = optional_test_pb3_message.verify(plainObject['optionalMessage']);
      if (err_optionalMessage) return 'optional_test_pb3' + '.' + err_optionalMessage;
    }
    return null;
  }

  public static getTypeUrl(typeUrlPrefix?: string): string {
    if (typeUrlPrefix === undefined) {
      typeUrlPrefix = "type.googleapis.com";
    }
    return typeUrlPrefix + "/optional_test_pb3";
  }

}


```

### 4. 使用生成代码进行序列化操作

框架提供静态类实现序列化功能：

```extendtypescript
import { Ioptional_test_pb3, optional_test_pb3 } from '../../../generated/ArkTS/optional_test_pb3';

const  obj: optional_test_pb3 = optional_test_pb3.create();
const arrayBuffer =optional_test_pb3.encode(obj);
```


### 5. 使用生成代码进行反序列化操作

框架提供静态类实现反序列化功能：

```extendtypescript
import { Ioptional_test_pb3, optional_test_pb3 } from '../../../generated/ArkTS/optional_test_pb3';
let arrayBuffer:ArrayBuffer = ;//从其他地方获取arrayBuffer
const obj:Ioptional_test_pb3 =optional_test_pb3.decode(arrayBuffer);
```



## API参考

[API参考](https://gitcode.com/hadss/turbo_trans/wiki/TruboTransProtobuf%E7%9A%84API%E5%8F%82%E8%80%83.md)
## 插件使用说明
[插件使用说明](https://gitcode.com/hadss/turbo_trans/wiki/TurboTransProtobufPlugin%E4%BD%BF%E7%94%A8%E4%BB%8B%E7%BB%8D.md)


## FAQ

## Sample参考



## 贡献代码



## 开源协议


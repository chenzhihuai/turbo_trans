# TurboTransJSON

TurboTransJSON 作为高性能 JSON 序列化解决方案，为开发者提供了功能完备、性能高效的序列化框架。

## 特性

- 支持简单类型序列化
- 支持数组、Map、Set序列化
- 支持嵌套类型、泛型、多态、联合类型
- 支持通过装饰器覆盖类和属性名称、将某个属性设为必须验证、忽略某个属性
- 支持Sendable
- 支持状态变量V2
- 支持自定义序列化器
- 支持大文件解析
- 支持JsonNode懒加载

## 依赖系统版本

SDK: API 12 Release及以上

## 快速开始

### 1. 安装依赖

#### 使用 ohpm 安装

```shell
ohpm install @hadss/turbo-trans-core
ohpm install @hadss/turbo-trans-json
```

### 2. 配置编译插件

#### 依赖配置

修改工程根目录下的 `hvigor/hvigor-config.json` 文件，加入序列化编译插件：

```json5
{
  "modelVersion": "6.0.0",
  "dependencies": {
    "@hadss/turbo-trans-json-plugin": "latest"
    // 使用npm仓版本号
  }
  // ...其余配置
}
```

#### 插件配置

修改工程根目录下的 `hvigorfile.ts`，使用序列化编译插件：

```typescript
// 工程根目录/hvigorfile.ts
import { hvigor } from "@ohos/hvigor";
import { appTasks } from '@ohos/hvigor-ohos-plugin';
import { turboTransJsonPlugin } from "@hadss/turbo-trans-json-plugin";

export default {
  system: appTasks,
  plugins: [
    turboTransJsonPlugin(hvigor, {
      ignoreModuleNames: [/** 不需要扫描的模块名，如: 'SomeLibModule' */],
      scanDir: ['src/main/ets'],
      deserializationMode: 'performance', // 反序列化模式，可选值: 'performance' | 'strict'
    }),
  ]
}
```

#### 同步模块配置

配置插件后，建议执行同步任务以确保模块配置正确：

```shell
hvigorw jsonSync
```

该命令会扫描项目中使用 `@Serializable` 注解的模块，自动配置 `build-profile.json5` 文件并生成序列化器代码。

### 3. 标记序列化类

为需要序列化的类添加 `@Serializable` 装饰器：

```extendtypescript
import { Serializable } from '@hadss/turbo-trans-core';

@Serializable()
export class Person {
  public gender: boolean;
  public age: number;
  public name: string;

  constructor(gender: boolean, age: number, name: string) {
    this.gender = gender;
    this.age = age;
    this.name = name;
  }
}
```

### 4. 使用TJSON进行序列化操作

框架提供TJSON默认实例实现序列化功能：

```extendtypescript
import { TJSON } from '@hadss/turbo-trans-json';

class UserSerialization {
  toString(): string {
    const person = new Person(true, 28, 'Member 1');
    const personStr = TJSON.toString(person, Person);
    return personStr;
  }
}
```

也可以创建TJSON对象实现序列化功能：

```extendtypescript
import { ITJSON, json } from '@hadss/turbo-trans-json';

class UserSerialization {
  toString(): string {
    const person = new Person(true, 28, 'Member 1');
    const myJSON: ITJSON = json();
    const personStr = myJSON.toString(person, Person);
    return personStr;
  }
}
```

### 5. 使用TJSON进行反序列化操作

框架提供TJSON默认实例实现反序列化功能：

```extendtypescript
import { TJSON } from '@hadss/turbo-trans-json';

class UserSerialization {
  fromString(): Person {
    const personStr = `{"gender":true,"age":30,"name":"jim"}`;
    const person = TJSON.fromString<Person>(personStr, Person);
    return person;
  }
}
```

也可以创建TJSON对象实现反序列化功能：

```extendtypescript
import { ITJSON, json } from '@hadss/turbo-trans-json';

class UserSerialization {
  fromString(): Person {
    const personStr = `{"gender":true,"age":30,"name":"jim"}`;
    const myJSON: ITJSON = json();
    const person = myJSON.fromString<Person>(personStr, Person);
    return person;
  }
}
```

### 6. 使用装饰器进行配置

#### @SerialName 自定义字段名

当JSON字段名与属性名不一致时使用：

```extendtypescript
@Serializable()
export class Person {
  public gender: boolean;
  @SerialName({ name: 'user_age' })
  public age: number;
  @SerialName({ name: 'user_name' })
  public name: string;
}
```

使用该装饰器后，序列化时，JSON字符串中'user_age'的值会转换成age属性的值；反序列化时，age的属性会转成JSON字符串中'user_age'
属性。

#### @Required 必须验证的字段

使用 `@Required` 装饰器之后，在反序列化时会检验该属性是否存在，不存在时会抛出异常，即使该属性存在默认值：

```typescript
@Serializable()
export class Person {
  public gender: boolean;
  @Required()
  public age: number = 18;
  @Required()
  public name: string;
}
```

#### @Transient 排除字段

使用 `@Transient` 装饰器之后，不会对该属性进行序列化和反序列化，该装饰器要求对应的属性必须要有默认值：

```typescript
@Serializable()
export class Person {
  public gender: boolean;
  public age: number;
  public name: string;
  @Transient()
  public password: string = '';
}
```

## API参考

[查看详情](https://gitcode.com/openharmony-sig/turbo_trans/wiki/API-Reference.md)

## 插件使用说明

[查看详情](TurboTransJSONPlugin/README.md)

## FAQ

## Sample参考

开发者可以参考使用 [TurboTransSample](https://gitcode.com/openharmony-sig/turbo_trans/tree/master/TurboTransSample) 的代码

## 项目运行

### 1. 获取代码
> **项目内包含子仓库以及LFS大文件，请勿直接下载ZIP!**

获取项目代码参考下述方式：
1. 安装Git LFS：`git lfs install`
2. 克隆仓库：
```bash
// 自动拉取LFS文件以及子仓库代码
git clone --recursive https://gitcode.com/openharmony-sig/turbo_trans.git

// 或者采用下述
git clone https://gitcode.com/openharmony-sig/turbo_trans.git
cd turbo_trans
git submodule update --init
```

### 2. 编译运行
连接设备之后，使用DevEco Studio 6.0 release及以上版本打开项目，选择SampleEntry模块编译安装。


## 贡献代码

使用过程中发现任何问题都可以提 [Issue](https://gitcode.com/openharmony-sig/turbo_trans/issues)
，当然，也非常欢迎发 [PullRequest](https://gitcode.com/openharmony-sig/turbo_trans/pulls) 共建。

## 开源协议

本项目基于 [Apache License 2.0](https://gitcode.com/openharmony-sig/turbo_trans/blob/master/LICENSE)，请自由地享受和参与开源。
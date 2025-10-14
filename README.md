# TurboTrans

TurboTrans 作为高性能序列化解决方案，为开发者提供了功能完备、性能高效的序列化框架。

## 特性

- 支持简单类型序列化
- 支持数组、Map、Set序列化
- 支持嵌套类型、泛型、多态、联合类型
- 注解参数支持覆盖类和属性名称、强制默认属性、忽略某个属性
- 支持sendable
- 支持状态变量V2
- 支持自定义序列化器
- 支持流式数据解析
- 支持JSONNode懒加载

## 依赖系统版本

SDK: API 12 Release及以上

## 快速开始

### 1. 安装依赖

#### 使用 ohpm 安装

```shell
# 安装序列化框架核心库
ohpm install @hadss/turbo-trans-json
```

### 2. 配置编译插件

#### 依赖配置

修改工程根目录下的 `hvigor/hvigor-config.json` 文件，加入序列化编译插件：

```json5
{
  "modelVersion": "6.0.0",
  "dependencies": {
    "@hadss/turbo-trans-json-plugin": "^1.0.0"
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
import { serializationJsonGenerator } from "@hadss/turbo-trans-json-plugin";

export default {
  system: appTasks,
  plugins: [
    serializationJsonGenerator(hvigor, {
      ignoreModuleNames: [/** 不需要扫描的模块名，如: 'SomeLibModule' */],
      scanDir: ['src/main/ets'],
      saveGeneratedFile: false, // 是否保存生成的序列化文件
      deserializationMode: 'performance', // 反序列化模式，可选值: 'performance' | 'strict'
    }),
  ]
}
```

### 3. 标记序列化类

为需要序列化的类添加 `@Serializable` 装饰器：

```extendtypescript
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

框架提供TJSON静态类实现序列化功能：

```extendtypescript
import { TJSON } from '@hadss/turbo-trans-json';

class UserSerialization {
  encodeToString(): string {
    const person = new Person(true, 28, 'Member 1');
    const personStr = TJSON.encodeToString(person, Person);
    return personStr;
  }
}
```

也可以创建TJSON对象实现序列化功能：

```extendtypescript
import { ITJSON, json } from '@hadss/turbo-trans-json';

class UserSerialization {
  encodeToString(): string {
    const person = new Person(true, 28, 'Member 1');
    const TJSON: ITJSON = json();
    const personStr = TJSON.encodeToString(person, Person);
    return personStr;
  }
}
```

### 5. 使用TJSON进行反序列化操作

框架提供TJSON静态类实现反序列化功能：

```extendtypescript
import { TJSON } from '@hadss/turbo-trans-json';

class UserSerialization {
  decodeFromString(): Person {
    const personStr = `{"gender":true,"age":30,"name":"jim"}`;
    const person = TJSON.decodeFromString<Person>(personStr, Person);
    return person;
  }
}
```

也可以创建TJSON对象实现反序列化功能：

```extendtypescript
import { ITJSON, json } from '@hadss/turbo-trans-json';

class UserSerialization {
  decodeFromString(): Person {
    const personStr = `{"gender":true,"age":30,"name":"jim"}`;
    const TJSON: ITJSON = json();
    const person = TJSON.decodeFromString<Person>(personStr, Person);
    return person;
  }
}
```

### 6. 使用注解属性进行配置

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

使用该注解后，序列化时，JSON字符串中'user_age'的值会转换成 person age属性的值；反序列化时，age的属性会转成JSON字符串中'user_age'属性。

#### @Required 必须验证的字段

使用 `@Required` 标签之后，在序列化时会检验该属性是否存在，不存在会抛出异常：

```typescript
@Serializable()
export class Person {
  public gender: boolean;
  @Required()
  public age: number;
  @Required()
  public name: string;
}
```

#### @Transient 排除字段

使用 `@Transient` 标签之后，不会对该属性进行序列化：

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

## 反序列化模式

为解决反序列化时的性能开销，针对可序列化类在编译期提供性能模式和严格模式两种类型，该模式通过以下两种方式指定，未配置时默认采用性能模式：

1. 序列化插件配置，参考[插件基础配置](docs/PluginConfig.md#41-基础配置)，通过 `deserializationMode` 参数配置
2. 序列化注解配置，参考[序列化注解 @Serializable](docs/Reference.md#序列化注解-serializable)，通过 `deserializationMode` 参数配置

序列化插件提供严格模式和性能模式两种模板，通过上述配置，影响编译期间序列化类的模版生成；间接影响JSON字符串的反序列化过程。

### 严格模式

在严格模式下，会严格校验JSON字符串和反序列化类的属性对应关系：

- 当序列化数据中的字段在反序列化类中不存在时，反序列化过程中会抛出异常，错误信息如下：

```shell
code: 1501
message: 'Encounter unknown property `%s` when deserialize `%s`.'
```

针对严格模式下可能出现的上述异常，通过设置初始化 `json` 对象配置 `ignoreUnkownKeys` 为 `true` 处理，参考[TJSON序列化参数配置](docs/Reference.md#tjsonoptions)

- 当反序列化类定义的非空且不存在默认值的属性，在序列化数据中不存在时，反序列化过程中也会抛出异常，错误信息如下：

```shell
code: 1502
message: 'Missing required properties `%s` when deserialize `%s`.'
```

该异常无法通过其它手段消除，建议在定义可序列化类时，根据实际数据定义属性是否可空。

### 性能模式

性能模式下，在反序列化过程中，不会校验序列化数据和序列化类中属性的一一对应关系，会通过遍历序列化类的属性方式，取序列化数据中对应数据，当取出数据为空时，采用类中定义的默认值。

## API参考

[查看详情](docs/Reference.md)

## 插件使用说明

[查看详情](docs/PluginConfig.md)

## FAQ

## Sample参考

- 开发者可以参考使用 [TurboTransSample](TurboTransSample) 的代码

## 贡献代码

使用过程中发现任何问题都可以提 [Issue]，当然，也非常欢迎发 [PullRequest] 共建。

## 开源协议

本项目基于 [Apache License 2.0]，请自由地享受和参与开源。
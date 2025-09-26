# HMSerialization

HMSerialization 作为高性能序列化解决方案，为开发者提供了功能完备、性能高效的序列化框架。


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

SDK: API 18 Release及以上

## 快速开始

### 1. 安装依赖

#### 使用 ohpm 安装

```shell
# 安装序列化框架核心库
ohpm install @hadss/HMSerialization

```

### 2. 配置编译插件

#### 依赖配置

修改工程根目录下的`hvigor/hvigor-config.json` 文件，加入路由编译插件

```json5
{
  "modelVesion": "6.0.0",
  "dependencies": {
    "@hadss/HMSerialization": "^1.0.0"  // 使用npm仓版本号
  },
  // ...其余配置
}
```

#### 插件配置
修改工程根目录下的`hvigorfile.ts`，使用路由编译插件

```typescript
// 工程根目录/hvigorfile.ts
import { hvigor } from "@ohos/hvigor";
import { appTasks } from '@ohos/hvigor-ohos-plugin';
import { serializationJsonGenerator } from "@hadss/hmserialization-json-plugin";

export default {
  system: appTasks,
  plugins: [
    serializationJsonGenerator(hvigor, {
      ignoreModuleNames: [/** 不需要扫描的模块名， 如: 'SomeLibaModule' */],
      scanDir: ['src/main/ets'],
      saveGeneratedFile: false,
      deserializationMode: 'coarse', // 反序列化模式，可选值: ''coarse' | 'precise'
    }),
  ]
}
```

### 3. 标记序列化类

为需要序列化的类添加@Serializable装饰器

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


### 4.使用HMJson进行序列化操作

框架提供HMJson静态类实现序列化功能

```extendtypescript
import { HMJSON } from '@hadss/hmserialization-json';
class UserSerialization {
  encodeToString(): string {
    const person = new Person(true, 28, 'Member 1');
    const personStr = HMJSON.encodeToString(person, Person);
    return personStr;
  }
}
```
也可以创建HMJson对象实现序列化功能

```extendtypescript
import { IHMJSON, json } from '@hadss/hmserialization-json';
class UserSerialization {
  encodeToString(): string {
    const person = new Person(true, 28, 'Member 1');
    const hmJson: IHMJSON = json();
    const personStr = hmJson.encodeToString(person, Person);
    return personStr;
  }
}
```


### 5. 使用HMJson进行反序列化操作

框架提供HMJson静态类实现反序列化功能

```extendtypescript
import { HMJSON } from '@hadss/hmserialization-json';
class UserSerialization {
  decodeFromString(): Person {
    const personStr = `{"gender":true,"age":30,"name":"jim"}`;
    const person = HMJSON.decodeFromString(person, Person);
    return person;
  }
}
```
也可以创建HMJson对象实现序列化功能

```extendtypescript
import { IHMJSON, json } from '@hadss/hmserialization-json';
class UserSerialization {
  decodeFromString(): string {
    const personStr = `{"gender":true,"age":30,"name":"jim"}`;
    const hmJson: IHMJSON = json();
    const userStr = hmJson.decodeFromString(person, Person);
    return userStr;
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
  @SerialName({name : 'user_age'})
  public age: number;
  @SerialName({name : 'user_name'})
  public name: string;
}
```
使用该注解后，序列化时，JSON字符串中'user_age'的值会转换成 person age属性的值；
反序列化时，age的属性会转成JSON字符串中'user_age'属性

#### @Required 必须验证的字段

使用`@Required`标签之后，在序列化时会检验该属性是否存在，不存在会抛出异常

```extendtypescript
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

使用`@Transient`标签之后，不会对该属性进行序列化

```extendtypescript
@Serializable()
export class Person {
  public gender: boolean;
  public age: number;
  public name: string;
  @Transient()
  public password: string = '';
}
```

## 混淆说明


## API参考

[查看详情][Reference.md](docs/Reference.md)

## 插件使用说明

[查看详情][PluginConfig.md](docs/PluginssConfig.md)

## FAQ


## Sample参考

- 开发者可以参考使用[HMSerializationSample](HMSerializationSample)的代码


## 贡献代码

使用过程中发现任何问题都可以提 [Issue]，当然，也非常欢迎发 [PullRequest] 共建。

## 开源协议

本项目基于 [Apache License 2.0] ，请自由地享受和参与开源。
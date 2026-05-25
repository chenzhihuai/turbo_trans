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

- 编译工程要求的SDK版本: Ohos_sdk_public 6.1.0 (API 23 Release)及以上
- 应用运行要求的SDK版本: Ohos_sdk_public 5.0.0 (API 12 Release)及以上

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

```typescript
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

```typescript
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

```typescript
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

```typescript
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

```typescript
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

#### 6.1 使用装饰器对类进行配置

##### @Serializable 配置类的序列化

###### generateSendable 配置是否为该类生成Sendable版本的类

默认为 `false`, 设置为 `true` 时的用法详见[与Sendable对象的协作方式#方式1](#71-方式1)

###### with 配置类的自定义序列化器入口

> 该配置影响序列化和反序列化

```typescript
import {
  Decoder,
  Encoder,
  PrimitiveKind,
  PrimitiveSerialDescriptor,
  Serializable,
  Serializer,
} from '@hadss/turbo-trans-core';
import { TJSON } from '@hadss/turbo-trans-json';

const SERIAL_NAME = 'PersonCustomSerializer';

class PersonCustomSerializer extends Serializer<Person> {
  public static readonly INSTANCE = new PersonCustomSerializer();
  public serialName = SERIAL_NAME;
  public serialDescriptor = new PrimitiveSerialDescriptor(SERIAL_NAME, PrimitiveKind.STRING);

  private constructor() {
    super();
  }

  serialize(encoder: Encoder, value: Person): ESObject {
    const formattedValue = `${value.gender}_${value.age}_${value.name}`;
    return encoder.encodeString(formattedValue);
  }

  deserialize(decoder: Decoder, plain: ESObject): Person {
    const formattedValue = decoder.decodeString(plain);
    const splits = formattedValue.split('_');
    const gender = Boolean(splits[0]);
    const age = Number(splits[1]);
    const name = splits[2];
    return new Person(gender, age, name);
  }
}

@Serializable({ with: PersonCustomSerializer.INSTANCE })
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

const person = new Person(true, 22, 'Hello World');
const personJson = TJSON.toString(person);
// `personJson` 为 '"true_22_Hello World"'

const decodedPerson = TJSON.fromString<Person>(personJson, Person);
// `decodedPerson` 为 { gender: true, age: 22, name: 'Hello World' }
```

适用场景:
- 为类定制全局的序列化/反序列化逻辑

###### deserializationMode 配置类的反序列化模式

> 该配置只影响反序列化  
> 该配置优先级高于插件配置中的全局反序列化模式, 缺省值为全局反序列化模式  
> 反序列化模式通过影响插件的代码生成, 从而影响运行时的反序列化表现

- 性能模式:
  - 不会判断是否有不存在于类中的键
  - 不会判断必需属性
  - `ignoreUnknownKeys` 选项无效, 功能等效于选项值为 `true`
  - `coerceInputValues` 选项无效, 功能等效于选项值为 `false`

- 严格模式:
  - 当序列化数据中有不存在于类中的键时, 将会抛出异常
  - 当类中的必须属性在序列化数据中缺失时, 将会抛出异常
  - `ignoreUnknownKeys` 选项正常工作
  - `coerceInputValues` 选项正常工作

##### @SerialName 自定义类的序列化名称

> 类的序列化名称, 在类参与多态序列化、联合类型序列化时, 用作类的类型标记, 即用来注明这些场景中, 具体使用的是什么类型, 该序列化名称需要在同一个 `ITSJON` 实例范围内唯一

```typescript
import { Serializable, SerialName } from '@hadss/turbo-trans-core';
import { TJSON } from '@hadss/turbo-trans-json';

// 类型定义
@SerialName({ name: 'User' })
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

// 以联合类型序列化为例
const person = new Person(true, 25, 'Hello World');

// 以联合类型 `Person | string` 序列化 `Person` 类的实例, 得到的JSON字符串中, 会包含联合类型标记
const encodedPersonViaUnionType = TJSON.toString(person, [Person, 'string']);
// encodedPersonViaUnionType的值为: 
// '{"gender":true,"age":25,"name":"Hello World","union_type":"User"}'

// 以联合类型 `Person | string` 反序列化前述步骤中得到的JSON字符串, 能够正确地识别为 `Person` 类型       
const decodedPersonViaUnionType: Person | string = TJSON.fromString<Person | string>(encodedPersonViaUnionType, [Person, 'string']);
// decodedPersonViaUnionType的类型为 `Person`
```

#### 6.2 使用装饰器对属性进行配置

##### @SerialName 自定义属性名

> 该装饰器影响序列化和反序列化

```typescript
import { Serializable, SerialName } from '@hadss/turbo-trans-core';
import { TJSON } from '@hadss/turbo-trans-json';

@Serializable()
export class Person {
  public gender: boolean;
  @SerialName({ name: 'user_age' })
  public age: number;
  @SerialName({ name: 'user_name' })
  public name: string;

  constructor(gender: boolean, age: number, name: string) {
    this.gender = gender;
    this.age = age;
    this.name = name;
  }
}

const person = new Person(true, 22, 'Hello World');
const personJson = TJSON.toString(person);
// `personJson` 为 '{"gender":true,"user_age":22,"user_name":"Hello World"}'

const decodedPerson = TJSON.fromString<Person>(personJson, Person);
// `decodedPerson` 为 { gender: true, age: 22, name: 'Hello World' }
```

适用场景:
- 类中属性的命名与序列化数据中对应的字段名不一致时

##### @Required 反序列化必须存在的属性

> 该装饰器只在严格模式下生效, 只影响反序列化

使用 `@Required` 装饰器之后，在反序列化时会检验该属性是否存在，不存在时会抛出异常，即使该属性存在默认值：

```typescript
import { Required, Serializable } from '@hadss/turbo-trans-core';
import { TJSON } from '@hadss/turbo-trans-json';

@Serializable({ deserializationMode: 'strict' })
export class Person {
  public gender: boolean;
  @Required()
  public age: number = 18;
  public name: string;

  constructor(gender: boolean, age: number, name: string) {
    this.gender = gender;
    this.age = age;
    this.name = name;
  }
}

const missingAgeJson = '{"gender":true,"name":"Hello World"}';
const decodedMissingAgePerson = TJSON.fromString<Person>(missingAgeJson, Person); // ❌ 会抛出异常

const hasAgeJson = '{"gender":true,"age":22,"name":"Hello World"}';
const decodedHasAgePerson = TJSON.fromString<Person>(hasAgeJson, Person); // ✅ decodedHasAgePerson.age 属性的值为 22
```

##### @Transient 排除属性

> 该装饰器影响序列化和反序列化

使用 `@Transient` 装饰器之后，不会对该属性进行序列化和反序列化，该装饰器要求对应的属性必须要有默认值：

```typescript
import { Serializable, Transient } from '@hadss/turbo-trans-core';
import { TJSON } from '@hadss/turbo-trans-json';

@Serializable({ deserializationMode: 'performance' })
export class Person {
  public gender: boolean;
  public age: number;
  public name: string;
  @Transient()
  public pwd: string = '';

  constructor(gender: boolean, age: number, name: string) {
    this.gender = gender;
    this.age = age;
    this.name = name;
  }
}

const person = new Person(true, 22, 'Hello World');
const personJson = TJSON.toString(person); // `personJson` 中不包含 `pwd` 字段

const noPwdJson = '{"gender":true,"age":22,"name":"Hello World"}';
const decodedNoPwdPerson = TJSON.fromString<Person>(noPwdJson, Person); // ✅ `decodedNoPwdPerson.pwd` 属性的值为''

const hasPwdJson = '{"gender":true,"age":22,"name":"Hello World","pwd":"sensitive"}';
const decodedHasPwdPerson = TJSON.fromString<Person>(hasPwdJson, Person); // ✅ `decodedHasPwdPerson.pwd` 属性的值仍为''
```

##### @PlainValue 反序列化时属性直接使用简单值

> 该装饰器只影响反序列化

使用 `@PlainValue` 装饰器之后，该属性反序列化时会直接使用序列化数据中的简单值，旨在为性能关键路径减少转换开销：

```typescript
import { PlainValue, Serializable } from '@hadss/turbo-trans-core';
import { TJSON } from '@hadss/turbo-trans-json';

@Serializable()
export class Instrumentation {
  @PlainValue()
  public readings: number[][][];

  constructor(readings: number[][][]) {
    this.readings = readings;
  }
}

const superHugeJson = '{"readings":[...]}';
const decoded = TJSON.fromString<Instrumentation>(superHugeJson, Instrumentation);
// 本来在反序列化处理 `Instrumentation.readings` 属性时, 会经过将序列化数据中的简单值进行 逐层拆分 - 类型转换 - 重新组装 的步骤, 
// 当数据量大时, 可能会成为性能瓶颈. 如果能够确保序列化数据中字段的数据类型符合类定义中的类型, 则可以将属性标记为 `@PlainValue`,
// 从而减少性能开销.
```

适用场景:
- 属性类型为多维数组(如 `number[][][]` ), 且序列化数据类型与目标类型匹配
- 属性类型为自定义类, 且**不需要**访问类的方法、**不需要**与状态变量系统协作或者依赖于类相关的逻辑(需要小心使用)

##### @Serializable 使用 `with` 参数配置属性的自定义序列化器入口

> 当 `@Serializable` 装饰器应用在属性上时, 只有 `with` 参数生效

```typescript
import {
  Decoder,
  Encoder,
  PrimitiveKind,
  PrimitiveSerialDescriptor,
  Serializable,
  Serializer
} from '@hadss/turbo-trans-core';

const SERIAL_NAME = 'BooleanAsGenderString';

class BooleanAsGenderStringSerializer extends Serializer<boolean> {
  public static readonly INSTANCE = new BooleanAsGenderStringSerializer();
  public serialName = SERIAL_NAME;
  public serialDescriptor = new PrimitiveSerialDescriptor(SERIAL_NAME, PrimitiveKind.STRING);

  private constructor() {
    super();
  }

  serialize(encoder: Encoder, value: boolean): ESObject {
    const genderString = value ? 'male' : 'female';
    return encoder.encodeString(genderString);
  }

  deserialize(decoder: Decoder, plain: ESObject): boolean {
    const genderString = decoder.decodeString(plain);
    return genderString === 'male';
  }
}

@Serializable()
export class Person {
  @Serializable({ with: BooleanAsGenderStringSerializer.INSTANCE })
  public gender: boolean;
  public age: number;
  public name: string;

  constructor(gender: boolean, age: number, name: string) {
    this.gender = gender;
    this.age = age;
    this.name = name;
  }
}

const person = new Person(true, 22, 'Hello World');
const personJson = TJSON.toString(person);
// `personJson` 中的 `gender` 字段的值为 'male'

const decodedPerson = TJSON.fromString<Person>(personJson, Person);
// `decodedPerson.gender` 的值为 true
```

适用场景:
- 类内目标属性的序列化/反序列化逻辑，与该类型的全局逻辑不一致时：为该属性定制局部序列化逻辑（无需修改全局配置，仅作用于当前类的该属性）
- 目标属性的类型无法被 TurboTransJSON 库自动识别时，自行实现该属性的序列化与反序列化逻辑

### 7. 与Sendable对象的协作方式

#### 7.1 方式1:

业务类自身**非Sendable类**, 通过设置 `@Serializable({ generateSendable: true })` 配置, 来自动生成业务类的Sendable版本的类,
并可以便捷地在业务类和Sendable版本的类的对象之间进行转换

```typescript
import { lang } from '@kit.ArkTS';
import { Serializable } from '@hadss/turbo-trans-core';
import { TJSON } from '@hadss/turbo-trans-json';

// 业务类定义
@Serializable({ generateSendable: true })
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

// 业务类对象 转换为 Sendable版本类对象
const person = new Person(true, 28, 'Member 1');
const sendablePerson: SendablePerson = person.toSendable(); // 其中 `SendablePerson` 类为自动生成的Sendable版本的 `Person` 类

// Sendable版本类对象 转换为 业务类对象
const sendablePerson: SendablePerson;
const originPerson = sendablePerson.toOrigin();
// 或者
const sendablePerson: lang.ISendable;
const originPerson = TJSON.toOrigin<Person>(sendablePerson);
```

适用场景:

- 业务类结构较为简单
- 业务类需要与其他装饰器(如 `@ObservedV2` )配合使用

#### 7.2 方式2

业务类自身**为Sendable类**, 通过实现 `ITSendable` 接口, 来启用业务类的序列化能力

```typescript
import { ITSendable, PropertyConfig, SerializationConfig } from '@hadss/turbo-trans-core';
import { ArkTSUtils } from '@kit.ArkTS';

// 业务类定义
@Sendable
export class Person implements ITSendable {
  public gender: boolean;
  public age: number;
  public name: string;
  public account: string;
  public monthlySalaries: ArkTSUtils.SendableLruCache<number, number>;
  public money: number = 0;
  private workedHours: number = 0;
  private readonly lock: ArkTSUtils.locks.AsyncLock;

  constructor(
    gender: boolean,
    age: number,
    name: string,
    account: string,
    monthlySalaries: ArkTSUtils.SendableLruCache<number, number>
  ) {
    this.gender = gender;
    this.age = age;
    this.name = name;
    this.account = account;
    this.monthlySalaries = monthlySalaries;
    this.lock = new ArkTSUtils.locks.AsyncLock();
  }

  async getWorkedHours(): Promise<number> {
    return this.lock.lockAsync<number>(() => this.workedHours);
  }

  async incrementAndGetWorkedHours(deltaHours: number): Promise<number> {
    return this.lock.lockAsync<number>(() => {
      this.workedHours += deltaHours;
      return this.workedHours;
    });
  }
}

// 可以通过一个可选的配置对象, 对业务类的序列化进行配置,
// 其中 `SerializationConfig` 是TurboTransJSON库提供的辅助类型, 用于简化配置对象的编写
const PersonSerializationConfig: SerializationConfig<Person> = {
  cls: {
    // 等效于在业务类上添加 `@SerialName({ name: 'Person' })` 装饰器配置
    serialName: 'Person',
    // 等效于在业务类上添加 `@Serializable({ with: PersonCustomSerializer.INSTANCE })` 装饰器配置,
    // `PersonCustomSerializer` 仅为示意, 需自行实现
    customSerializer: PersonCustomSerializer.INSTANCE,
    // 等效于在业务类上添加 `@Serializable({ deserializationMode: 'strict' })` 装饰器配置
    deserializationMode: 'strict'
  },
  properties: [
    // 等效于在属性上添加 `@SerialName({ name: 'user_gender' })` 装饰器配置
    ['gender', { serialName: 'user_gender' }],
    ['age', { serialName: 'user_age' }],
    ['name', { serialName: 'user_name' }],
    // 等效于在属性上添加 `@PlainValue()` 装饰器
    ['account', { isPlainValue: true }],
    // 等效于在属性上添加 `@Serializable({ with: new SendableLruCacheCustomSerializerFactory() })` 装饰器配置,
    // `SendableLruCacheCustomSerializerFactory` 仅为示意, 需自行实现
    ['monthlySalaries', { customSerializer: new SendableLruCacheCustomSerializerFactory() }],
    // 等效于在属性上添加 `@Required()` 装饰器
    ['money', { isRequired: true }],
    // 等效于在属性上添加 `@Transient()` 装饰器
    ['workedHours', { isTransient: true }] as [ESObject, PropertyConfig],
    ['lock', { isTransient: true }] as [ESObject, PropertyConfig]
  ]
};

// 业务类自身已经是Sendable类了, 无需再进行Sendable转换
```

<details>
<summary>配置对象兼容写法（不推荐，点击展开）</summary>

```typescript
// 不推荐的写法
const PersonSerializationConfig = new Object({
  cls: new Object({
    serialName: 'Person',
    customSerializer: PersonCustomSerializer.INSTANCE,
    deserializationMode: 'strict'
  }),
  properties: [
    ['gender', new Object({ serialName: 'user_gender' })],
    ['age', new Object({ serialName: 'user_age' })],
    ['name', new Object({ serialName: 'user_name' })],
    ['account', new Object({ isPlainValue: true })],
    ['monthlySalaries', new Object({ customSerializer: new SendableLruCacheCustomSerializerFactory() })],
    ['money', new Object({ isRequired: true })],
    ['workedHour', new Object({ isTransient: true })], // ❌ 拼写错误：应为 'workedHours'
    ['lock', new Object({ isTransient: true })]
  ]
});
```

> ⚠️ 兼容性说明：插件仅解析配置对象结构，不做类型检查，因此以上写法能正常工作；  
> ❌ 不推荐原因：
> 1. 核心风险：new Object() 写法会导致类型检查完全失效；  
> 2. 易出错：编写错误的概率大幅提升（比如示例中 'workedHour' 应为 'workedHours'，类型检查本可提前发现，但此处无任何提示）；  
> 3. 维护性差：无类型提示，后续类型结构发生变化时, 可能遗漏同步修改配置对象。   

</details></br>

适用场景:

- 业务类结构较为复杂
- 已有Sendable业务类, 不希望再将Sendable业务类改写为 `@Serializable({ generateSendable: true })` 业务类
- 业务类**不需要**与其他装饰器(如 `@ObservedV2` )配合使用

#### 7.3 方式3

> 该方式要求在API>=22上启用 `disableSendableCheckRules: [arkts-sendable-class-decorator]` 配置才能使用  
> 详见[工程级build-profile.json5#strictMode](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/ide-hvigor-build-profile-app#section13181758123312)
中的 `disableSendableCheckRules` 字段说明

业务类自身**为Sendable类**, 且直接配合 `@Serializable()` 装饰器使用

```typescript
import { Serializable, SerialName } from '@hadss/turbo-trans-core';

// 业务类定义
@SerialName({ name: 'Person' })
@Serializable()
@Sendable
export class Person {
  @SerialName({ name: 'user_gender' })
  public gender: boolean;
  @SerialName({ name: 'user_age' })
  public age: number;
  public name: string;

  constructor(gender: boolean, age: number, name: string) {
    this.gender = gender;
    this.age = age;
    this.name = name;
  }
}

// 业务类自身已经是Sendable类了, 无需再进行Sendable转换
```

适用场景:

- 具有在API>=22上启用 `disableSendableCheckRules: [arkts-sendable-class-decorator]` 配置的条件
- 业务类**不需要**与其他装饰器(如 `@ObservedV2` )配合使用

## API参考

[查看详情](https://gitcode.com/openharmony-sig/turbo_trans/wiki/API-Reference.md)

## 插件使用说明

[查看详情](TurboTransJSONPlugin/README.md)

## FAQ 常见问题

**问题1：TurboTransJSON使用自定义序列化器使用如下方式声明中含有`?`的属性报错：**
```typescript
sampleChild?: Decimal = undefined; 
```
**插件生成的序列化类型和赋值报错提示不正确，应该如何处理？**

解决方式：声明含 `?` 属性的问题正在处理中，当前可参考如下联合类型定义：
```typescript
sampleChild : Decimal | undefined;  
```

[更多FAQ](docs/FAQ)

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
连接设备之后，使用DevEco Studio 6.1 release及以上版本打开项目，选择SampleEntry模块编译安装。

## 兼容性矩阵

| turbo_trans_json运行库<br/>[查看日志](TurboTransJSON/CHANGELOG.md) | 映射 | turbo_trans_json插件<br/>[查看日志](TurboTransJSONPlugin/CHANGELOG.md) | 映射 | turbo_trans_core核心库<br/>[查看日志](TurboTransCore/CHANGELOG.md) |
| :----------------------------------------------------------: | :--: | :----------------------------------------------------------: | :--: | :----------------------------------------------------------: |
|                     1.0.0-rc.3(推荐版本)                     |  →   |                     1.0.0-rc.3(推荐版本)                     |  →   |                     1.0.0-rc.3(推荐版本)                     |
|                          1.0.0-rc.2                          |  →   |                          1.0.0-rc.2                          |  →   |                          1.0.0-rc.2                          |
|                          1.0.0-rc.1                          |  →   |                          1.0.0-rc.1                          |  →   |                          1.0.0-rc.1                          |
|                          1.0.0-rc.0                          |  →   |                          1.0.0-rc.0                          |  →   |                          1.0.0-rc.0                          |


## 贡献代码

使用过程中发现任何问题都可以提 [Issue](https://gitcode.com/openharmony-sig/turbo_trans/issues)
，当然，也非常欢迎发 [PullRequest](https://gitcode.com/openharmony-sig/turbo_trans/pulls) 共建。

## 开源协议

本项目基于 [Apache License 2.0](https://gitcode.com/openharmony-sig/turbo_trans/blob/master/LICENSE)，请自由地享受和参与开源。
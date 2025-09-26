# HMSerialization-json-plugin


## 1.插件简介

### 1.1功能简介
HMSerialization JSON插件是专门为HarmonyOS项目设计的自动化JSON序列化工具。通过简单的装饰器标注，即可为开发者的数据模型生成高性能的序列化
和反序列化代码，无需手写繁琐的转换逻辑

### 1.2核心特性
**装饰器驱动** -零配置使用体验，只需添加@Serializable装饰器  
**复杂类型支持** -完整支持泛型、继承、枚举、联合类型等复杂类型结构  
**自动给导入重写** -智能重写导入语句，开发者无感知集成生成的序列化代码  
**高性能生成** -基于模板引擎的代码生成，确保最优性能  
## 2插件安装与配置

### 2.1插件安装

在工程的根目录下`hvigor/hvigor-config.json`文件中添加路由编译插件：

```json5
{
  "modelVersion": "6.0.0",
  "dependencies": {
    "@hadss/hmserialization-json-plugin": "^1.0.0"
  },
  // ...其余配置
}
```
### 2.1Hvigor集成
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


## 3、基础使用

### 3.1装饰器使用
#### @Serializable - 标记序列化类
为需要序列化的类添加@Serializable装饰器

```extendtypescript
@Serializable()
export class User {
  name: string = '';
  age: number = 0;
  email: string = '';
}
```

#### @Serializable - 标记序列化类
为需要序列化的类添加@Serializable装饰器

```extendtypescript
@Serializable()
export class User {
  name: string = '';
  age: number = 0;
  email: string = '';
}
```

#### @SerialName - 自定义字段名
当JSON字段名与属性名不一致时使用：

```extendtypescript
@Serializable()
export class User {
  @SerialName({name: 'user_name'})
  name: string = '';
  @SerialName({name: 'user_age'})
  age: number = 0;
  email: string = '';
}
```
#### @Required - 必须字段验证
标记必须存在的字段：

```extendtypescript
@Serializable()
export class User {
  @Required()
  id: string = '';
  name: string = '';
  age: number = 0;
  email: string = '';
}
```

#### @Transient - 排除字段
排除不需要序列化的字段：

```extendtypescript
@Serializable()
export class User {
  name: string = '';
  age: number = 0;
  email: string = '';
  @Transient()
  unUsed: string = '';
}
```

### 3.2 快速上手示例
**步骤1：定义模型类** 

```extendtypescript
@Serializable()
export class User {
  @Required()
  id: string = '';
  @SerialName({name:'user_name'})
  name: string = '';
  age: number = 0;
  @Transient()
  isActive: boolean = false
}
```

**步骤2：构建项目**

```bash
hvigorw assembleHap
```

**步骤3：使用生成得序列化代码**

```extendtypescript
import {User} from '../model/User'

// 使用序列化功能
const user = new User();  
user.id = '123';
user.name = 'John';
user.age = 25;

// 序列化为JSON
const json = user.toJson();        

// 从JSON反序列化
const userInstance = HMJSON.decodeFromString(user, User);     

```

### 3.3常见类型支持
#### 基础类型
```extendtypescript
@Serializable()
export class BasicType {
  text: string = '';
  count: number = 0;
  flag: boolean = false;
  items: string[] = [];
}
```
#### 基础类型
```extendtypescript
@Serializable()
export class BasicType {
  text: string = '';
  count: number = 0;
  flag: boolean = false;
  items: string[] = [];
}
```
#### 泛型类
```extendtypescript
@Serializable()
export class Container<T> {
  value: T;
  items: Array<T> = [];
}

@Serializable()
export class UserContainer extends Container<User> {
  // 自动处理泛型类型参数
}
```

#### 继承类
```extendtypescript
@Serializable()
export class Person {
  name: string = '';
  age: name = 0;
}

@Serializable()
export class Employee extends Person {
  employeeId: string = '';
  departmentId: string = '';
}
```
#### 枚举类型
```extendtypescript
export enum UserRole {
  Admin = 'admin',
  User = 'user',
  Guest = 'guest'
}

@Serializable()
export class User {
  name: string = '';
  age: name = 0;
  role: UserRole = UserRole.Guest;
}

```
## 4.配置选项
### 4.1基础配置

| 配置项                   | 类型                   | 默认值              | 说明                                                            |
|-----------------------|----------------------|------------------|---------------------------------------------------------------|
| `deserializationMode` | 'coarse'\| 'precise' | 'coarse'         | 反序列化模式：coarse-性能优先，precise-验证优先                               |
| `ignoreModuleNames`   | string[]             | []               | 跳过处理的模块名称列表                                                   |
| `scanDir`             | string[]             | ['src/main/ets'] | 扫描源码的目录列表                                                     |
| `saveGenerateFile`    | boolean              | false            | 是否保存生成的代码到磁盘                                                  |

### 4.2导入重写配置


| 配置项                       | 类型        | 默认值              | 说明           |
|---------------------------|-----------|------------------|--------------|
| `enableImportRewrite`     | boolean   | true             | 启用自动导入重写功能   |
| `scanPaths`               | string[]  | ['src/main/ets'] | 导入重写的扫描路径    |
| `preserveOriginalImports` | boolean   | false            | 保留原始导入语句组为注释 |

### 4.3高级选项

```extendtypescript
serializationJsonGenerator(hvigor, {
  // 基础配置
  ignoreModuleNames:[/** 不需要扫描的模块名，如"SomeModule" */],
  scanDir: ['src/main/ets'],
  saveGeneratedFile: false,
  deserializationMode: 'coarse',
  
  importRewrite: {
    enableImportRewrite: true,
    scanPaths: ['src/main/ets'],
    preserveOriginalImports: false
  }
})
```
## 5.常见问题
### 5.1编译错误处理
**Q:提示"找不到装饰器"错误**
A:确保已正确导入装饰器
```extendtypescript
import {Serializable, SerialName, Required, Transient } from '@ohos/hmser-core';
```
**Q: 生成的代码编译失败**  
A:检查以下项目  
1.`enableImportRewrite`是否为true
2.`scanPaths`是否包含正确路径  
3.build-profile.json是否包含正确添加sourceRoots

### 5.2使用注意事项
**1.项目结构要求：** 源码文件应放置在配置的`scanDir`目录下  
**2.类型支持：** 复杂的高阶类型可能需要手动处理

## 6.完整示例
### 6.1使用注意事项
**项目结构：**
```
├─/src/main/ets                         
├── model/                           
|   ├── User.ets
|   ├── Product.ets
|   └── Order.ets
├── pages/
|   └── MainPages.ets                       
└── ...
```
**模型定义（User.ets）**
```extendtypescript
import {Serializable, SerialName, Required, Transient} from '@ohos/hmser-core';

export enum UserRole {
Admin = 'admin',
User = 'user',
Guest = 'guest'
}

@Serializable({generateSendable: true})
export class User {

  @Required()
  @SerialName(name:'user_id')
  id: string = '';

  @Required()
  name: string = '';

  email: string = '';
  age: number = 0;
  role: UserRole = UserRole.Guest;
  @Transient()
  password: string = '';
  createdAt: Date = new Date();
}
```
**hvigorfile.ts配置**
```extendtypescript
import { hapTasks } from '@ohos/hvigor-ohos-plugin';
import { serializationJsonGenerator } from "@hadss/hmserialization-json-plugin";

export default {
  system: hapTasks,
  plugins: [
    serializationJsonGenerator(hvigor, {
      ignoreModuleNames: ['HMSerializationJSON', 'HMSerializationCore'],
      scanDir: ['src/main/ets'],
      saveGeneratedFile: false,
      deserializationMode: 'coarse',
      importRewrite: {
        enableImportRewrite: true,
        scanPaths: ['src/main/ets', 'src/ohosTest/ets'],
        preserveOriginalImports: false
      }
    })
  ]
}
```
**使用示例(MainPage.ets)**

```extendtypescript
import { User, UserRole } from '../model/User'

@Entry
@Component
struct MainPage {

build() {
  Column() {
    Button('测试序列化')
      .onClick(() => {
        const user = new User();
        user.id = '123';
        user.name = 'John Doe';
        user.email = 'john@example.com';
        user.age = 25;
        user.role = UserRole.User;
        // 序列化为JSON
        const jsonString = HMJSON.encodeToString(user, User);
        // 反序列化为实体类
        const userInstance = HMJSON.decodeFromString<User>(jsonString, User);
      })
  }
}
}
```
**构建和验证**
```bash
#构建项目
hvigorw assembleHap
#检查生成的代码
#插件会自动处理导入和代码生成
#确认编译无错误后表示集成成功
```
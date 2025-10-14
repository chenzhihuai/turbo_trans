# TurboTransJSONPlugin 配置指南

## 1. 插件简介

### 1.1 功能简介

TurboTransJSONPlugin 是一个基于 Hvigor 构建系统的编译时插件，专门为项目提供自动化 JSON 序列化代码生成能力。该插件通过静态分析项目中的 `@Serializable` 装饰器，在编译期自动生成高性能的序列化和反序列化代码，让开发者无需手写繁琐的对象转换逻辑。

### 1.2 核心特性

- **装饰器驱动** - 零配置使用体验，只需添加 `@Serializable` 装饰器
- **复杂类型支持** - 完整支持泛型、继承、枚举、联合类型等复杂类型结构
- **自动导入重写** - 智能重写导入语句，开发者无感知集成生成的序列化代码
- **高性能生成** - 基于模板引擎的代码生成，确保最优性能

## 2. 插件安装与配置

### 2.1 插件安装

在工程的根目录下 `hvigor/hvigor-config.json` 文件中添加序列化插件：

```json5
{
  "modelVersion": "6.0.0",
  "dependencies": {
    "@hadss/turbo-trans-json-plugin": "^1.0.0"
  }
  // ...其余配置
}
```

### 2.2 Hvigor 集成

修改工程根目录下的 `hvigorfile.ts`，使用序列化插件：

```extendtypescript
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
      saveGeneratedFile: false,
      deserializationMode: 'performance', // 反序列化模式，可选值: 'performance' | 'strict'
    }),
  ]
}
```

## 3. 基础使用

### 3.1 装饰器使用

#### @Serializable - 标记序列化类

为需要序列化的类添加 `@Serializable` 装饰器：

```extendtypescript
@Serializable()
export class User {
  name: string = '';
  age: number = 0;
  email: string = '';
}
```

#### @SerialName - 自定义字段名

当 JSON 字段名与属性名不一致时使用：

```extendtypescript
@Serializable()
export class User {
  @SerialName({ name: 'user_name' })
  name: string = '';
  @SerialName({ name: 'user_age' })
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
  @SerialName({ name: 'user_name' })
  name: string = '';
  age: number = 0;
  @Transient()
  isActive: boolean = false;
}
```

**步骤2：构建项目**

```bash
hvigorw assembleHap
```

**步骤3：使用生成的序列化代码**

```extendtypescript
import { User } from '../model/User';
import { TJSON } from '@hadss/turbo-trans-json';

// 使用序列化功能
const user = new User();
user.id = '123';
user.name = 'John';
user.age = 25;

// 序列化为 JSON
const json = TJSON.encodeToString(user, User);

// 从 JSON 反序列化
const userInstance = TJSON.decodeFromString<User>(json, User);
```

### 3.3 常见类型支持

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
  age: number = 0;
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
  age: number = 0;
  role: UserRole = UserRole.Guest;
}
```

## 4. 配置选项

### 4.1 基础配置

| 配置项                   | 类型                      | 默认值                | 说明                                  |
|-----------------------|-------------------------|--------------------|-------------------------------------|
| `deserializationMode` | `performance \| strict` | `performance`      | 反序列化模式：performance-性能优先，strict-验证优先 |
| `ignoreModuleNames`   | `string[]`              | `[]`               | 跳过处理的模块名称列表                         |
| `scanDir`             | `string[]`              | `['src/main/ets']` | 扫描源码的目录列表                           |
| `saveGeneratedFile`   | `boolean`               | `false`            | 是否保存生成的代码到磁盘                        |
| `importRewrite`       | `ImportRewriteOptions`  | `空`                | 重写源代码中序列化类的导入路径                     |

### 4.2 `ImportRewriteOptions` 导入重写配置

| 配置项 | 类型 | 默认值 | 说明 |
|--------|------|--------|------|
| `enableImportRewrite` | `boolean` | `true` | 启用自动导入重写功能 |
| `scanPaths` | `string[]` | `['src/main/ets']` | 导入重写的扫描路径 |
| `preserveOriginalImports` | `boolean` | `false` | 保留原始导入语句组为注释 |

### 4.3 高级选项

``extendtypescript
serializationJsonGenerator(hvigor, {
  // 基础配置
  ignoreModuleNames: [/** 不需要扫描的模块名，如"SomeModule" */],
  scanDir: ['src/main/ets'],
  saveGeneratedFile: false,
  deserializationMode: 'performance',
  importRewrite: {
    enableImportRewrite: true,
    scanPaths: ['src/main/ets'],
    preserveOriginalImports: false
  }
})
```

## 5. 完整示例

### 5.1 项目结构

```
├─/src/main/ets                         
├── model/                           
│   ├── User.ets
│   ├── Product.ets
│   └── Order.ets
├── pages/
│   └── MainPages.ets                       
└── ...
```

### 5.2 模型定义（User.ets）

```extendtypescript
import { Serializable, SerialName, Required, Transient } from '@hadss/turbo-trans-core';

export enum UserRole {
  Admin = 'admin',
  User = 'user',
  Guest = 'guest'
}

@Serializable({ generateSendable: true })
export class User {
  @Required()
  @SerialName({ name: 'user_id' })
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

### 5.3 hvigorfile.ts 配置

```extendtypescript
import { hapTasks } from '@ohos/hvigor-ohos-plugin';
import { serializationJsonGenerator } from "@hadss/turbo-trans-json-plugin";

export default {
  system: hapTasks,
  plugins: [
    serializationJsonGenerator(hvigor, {
      ignoreModuleNames: ['HMSerializationJSON', 'HMSerializationCore'],
      scanDir: ['src/main/ets'],
      saveGeneratedFile: false,
      deserializationMode: 'performance',
      importRewrite: {
        enableImportRewrite: true,
        scanPaths: ['src/main/ets', 'src/ohosTest/ets'],
        preserveOriginalImports: false
      }
    })
  ]
}
```

### 5.4 使用示例（MainPage.ets）

```extendtypescript
import { User, UserRole } from '../model/User';
import { TJSON } from '@hadss/turbo-trans-json';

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
          
          // 序列化为 JSON
          const jsonString = TJSON.encodeToString(user, User);
          
          // 反序列化为实体类
          const userInstance = TJSON.decodeFromString<User>(jsonString, User);
        })
    }
  }
}
```

### 5.5 构建和验证

```
# 构建项目
hvigorw assembleHap

# 检查生成的代码
# 插件会自动处理导入和代码生成
# 确认编译无错误后表示集成成功
```

序列化插件额外提供命令，使用方式：

``shell
hvigorw [taskNames...]
```

| 任务 | 说明 |
|------|------|
| `generateSerialization` | 生成序列化器 |
| `cleanSerialization` | 清空生成的序列化器 |
| `watchSerialization` | 监听 @Serializable 注解文件修改，重新生成序列化器 |

## 6. 常见问题

### 6.1 编译错误处理

**Q: 提示"找不到装饰器"错误**

A: 确保已正确导入装饰器：

``extendtypescript
import { Serializable, SerialName, Required, Transient } from '@hadss/turbo-trans-core';
```

**Q: 生成的代码编译失败**

A: 检查以下项目：
1. `enableImportRewrite` 是否为 true
2. `scanPaths` 是否包含正确路径
3. `build-profile.json` 是否包含正确添加 sourceRoots

### 6.2 使用注意事项

1. **项目结构要求：** 源码文件应放置在配置的 `scanDir` 目录下
2. **类型支持：** 复杂的高阶类型可能需要手动处理

## 7. 错误码

| 错误码  | 枚举 | 英文描述 | 中文描述                                           |
|------|--|--|------------------------------------------------|
| 3000 | INTERNAL_ERROR | Internal unknown error | 内部未知错误                                         |
| 3011 | TEMPLATE_NOT_FOUND | Template not found	 | 没有找到模板                                         |
| 3012 | TEMPLATE_REGISTER_FAIL | Performance and strict mode template registration failed	 | 性能和严格模式模板注册失败                                  |
| 3021 | ROOT_DIRECTROY_NOT_FOUND | Source root directory lookup failed | 源码根目录查找失败                                      |
| 3022 | INVALID_OUTPUT_FAIL | Template file output path is invalid	 | 模板文件输出路径无效                                     |
| 3023 | INVALID_FILE_CONTENT | File content is invalid, e.g. empty | 查找文件内容无效，例如为空的时候                               |
| 3031 | HANDLER_NOT_FOUND | Data type corresponding handler processor lookup failed | 数据类型对应handler处理器查找失败                           |
| 3032 | CLASS_DECLARATION_NOT_FOUND | ClassDeclaration not found for the class (ts-morph concept for obtaining class basic information) | 未查找到类对应ClassDeclaration（ts-morph库的概念，用于获取类的基本信息） |
| 3033 | IS_NOT_ENUM | Enum parser resolved a non-enum type | 枚举解析器解析到非枚举类型                                  |
| 3034 | ENUM_STRUCTURE_NOT_FOUND | Enum type corresponding structure parsing structure not found | 未查找到枚举类型对应structure解析结构                        |
| 3041 | TYPE_NOT_SUPPORT | Custom class property field type not supported | 自定义类中属性字段类型不支持                                 |
| 3042 | LITERAL_NOT_SOPPORT | Literal type not supported | 字面量类型不支持                                       |
| 3043 | TRANSIENT_ATTR_OPTIONAL | @Transient decorated property must be optional or have a default value | @Transient装饰属性必须是可选，或者存在默认值                    |
| 3044 | ANNOTATION_CONFLICT | Multiple Serialization property decorators exist on the same property | 同一个属性存在多个Serialization属性装饰器                    |
| 3051 | UNEXPECTED_GENERIC | Unsupported generic definition | 不支持的泛型定义                                       |
| 3052 | GENERIC_NOT_MATCH | Number of defined generics does not match | 定义的泛型个数不匹配                                     |
| 3061 | UNION_STRUCTURE_NOT_FOUND | Union type corresponding structure parsing structure not found | 未查找到联合类型对应structure解析结构                        |
| 3062 | UNION_EXPEDTED_TWO | When a union type has one part undefined or null, the generic length is 2, and the other part can support a custom class with generic parameters | 当联合类型一部分undefined或者nul时，泛型长度为2，另一部分可以支持带泛型参数的自定义class |
| 3063 | UNION_INNER_NOT_FOUND | When a union type has one part undefined or null with generic length of 2, the other non-null or non-undefined part definition was not found | 当联合类型一部分undefined或者nul时，泛型长度为2时，未查找到另一部分非null或者undefined定义 |
| 3071 | REWRITE_IMPORT_FAIL | Failed to rewrite source file import | 重写源文件import失败                                  |
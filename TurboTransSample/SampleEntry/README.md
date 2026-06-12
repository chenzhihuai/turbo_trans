# 模块介绍
## 简介
本示例展示了使用TurboTrans实现高性能JSON解析操作，覆盖场景包括：

- 原始类型初始化
- 实体类序列化
- 自引用类型序列化
- 使用注解序列化
- 嵌套类型序列化
- 数组、Map、Set序列化
- 泛型序列化
- 多态序列化
- 联合类型序列化
- JSON大文件解析
- 懒加载（JsonNode）
- ITSendable序列化
- 跨模块序列化

## 效果图预览
<img src="./screenshots/device/main.png" width="320">

## 工程目录结构

```
TurboTransSample\SampleEntry\src/main/ets  // 代码区
├── entryability  
│   └── EntryAbility.ets                   // 应用入口ability
├── features                               // 功能实现模块
│   ├── AnnotationSerialization.ets        // 注解序列化测试
│   ├── ArrayMapSetSerialization.ets       // Array/Map/Set 序列化测试
│   ├── CrossModuleSerialization.ets       // 跨模块序列化测试
│   ├── EntityClassSerialization.ets       // 实体类序列化测试
│   ├── GenericsSerialization.ets          // 泛型序列化测试
│   ├── ITSendableSerialization.ets        // IT/Sendable 接口序列化测试
│   ├── NestedTypeSerialization.ets        // 嵌套类型序列化测试
│   ├── PolymorphicSerialization.ets       // 多态序列化测试
│   ├── PrimitiveTypeSerialization.ets     // 基础类型序列化测试
│   ├── SelfReferenceTypeSerialization.ets // 自引用类型序列化测试
│   └── UnionTypeSerialization.ets         // 联合类型序列化测试
├── model                                  // 数据模型
│   ├── CrossModule                        // 跨模块类型
│   │   ├── CrossModuleUser.ets                  
│   │   ├── NestedClassTest.ets         
│   │   ├── OrderWithProduct.ets   
│   │   └── SimpleEnumTest.ets  
│   ├── GenericsType                       // 泛型类型
│   │   ├── GroupModel.ets                
│   │   └── PersonWithDefaults.ets     
│   ├── NestedType                         // 嵌套类型
│   │   ├── CustomGeo.ets                  
│   │   ├── CustomGeoFeature.ets           
│   │   └── Geometry.ets                   
│   ├── polymorphic                        // 多态类型
│   │   ├── Child.ets                      
│   │   ├── Grandchild.ets                 
│   │   └── Root.ets                 
│   ├── UnionType                          // 联合类型
│   │   ├── CoercelInputValuesModel.ets                 
│   │   └── EnumOwner.ets                       
│   ├── Person.ets                         // 普通实体类型
│   ├── SelfReferenceType.ets              // 自引用类型
│   ├── SendablePerson.ets                 // Sendable类型
│   ├── SerialNameModel.ets                // 使用注解类型
│   └── TabStateManager.ets                // Tab 状态管理类型
└── pages
    ├── Index.ets                          // 应用入口页面
    ├── JsonFunctionDemo.ets               // Json 功能演示页面
    ├── LazyLoadJsonnodePage.ets           // JsonNode 懒加载页面
    └── MainPage.ets                       // 主页面实现
```

## 参考资料
[TurboTransJSON](https://gitcode.com/openharmony-sig/turbo_trans/wiki/json%2FHome.md)

## 相关权限
不涉及

## 约束与限制
1. 本示例仅支持标准系统上运行，支持设备：手机、平板、PC/2in1。
2. HarmonyOS系统：HarmonyOS 6.0.0 Release及以上。
3. DevEco Studio版本：DevEco Studio 6.0.0 Release及以上。
4. HarmonyOS SDK版本：HarmonyOS 6.0.0 Release SDK及以上。
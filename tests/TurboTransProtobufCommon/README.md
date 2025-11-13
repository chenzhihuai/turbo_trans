# 模块介绍
本模块主要存放turbo_trans_protobuf用到的一些proto文件以及生成的代码文件

```c
├─ArkTS
│  ├─camelCaseAndNoSendable //存放ArkTS插件生成的代码，使用camelCase参数和不开启sendable
│  ├─camelCaseAndSendable   //存放ArkTS插件生成的代码，使用camelCase参数和开启sendable
│  ├─defaultPatternAndNoSendable //存放ArkTS插件生成的代码，使用defaultPattern参数和不开启sendable
│  └─defaultPatternAndSendable   //存放ArkTS插件生成的代码，使用defaultPattern参数和开启sendable
├─cpp //存放C++生成的代码
├─pbjs //存放protobufjs生成的代码
└─protofile //存放proto原始文件

```

# ArkTS代码生成指南
## 使用插件生成
## 使用命令行生成
### 编译插件
1. 切换到TurboTransProtobufPlugin目录
```shell
cd TurboTransProtobufPlugin 
```
2.创建build目录

```shell
mkdir build
```
3.编译（需要cmake和Ninja）
```shell
cd build
cmake -G "Ninja" ..
ninja
```
4.执行命令，生成ArkTS代码


```shell
# -I表示proto搜索路径 
# --plugin表示加载turboTransProto插件
# --ArkTSPlugin_out指定输出路径
# --ArkTSPlugin_opt=指定输出参数
#生成代码defaultPatternAndNoSendable
./bin/protoc.exe -I ../../third_party/protobuf/src -I ../../tests/TurboTransProtobufCommon/protobufs/protofile --plugin protoc-gen-ArkTSPlugin=./bin/protoc-gen-ArkTSPlugin.exe  --ArkTSPlugin_out ../../tests/TurboTransProtobufCommon/protobufs/ArkTS/defaultPatternAndNoSendable --ArkTSPlugin_opt=namePattern=DefaultPattern,sendable=false ../../tests/TurboTransProtobufCommon/protobufs/protofile/*.proto
#生成代码defaultPatternAndSendable,注意不支持嵌套message，需要去掉对应嵌套message的proto文件
./bin/protoc.exe -I ../../third_party/protobuf/src -I ../../tests/TurboTransProtobufCommon/protobufs/protofile --plugin protoc-gen-ArkTSPlugin=./bin/protoc-gen-ArkTSPlugin.exe  --ArkTSPlugin_out ../../tests/TurboTransProtobufCommon/protobufs/ArkTS/defaultPatternAndSendable --ArkTSPlugin_opt=namePattern=DefaultPattern,sendable=true ../../tests/TurboTransProtobufCommon/protobufs/protofile/*.proto
#生成代码camelCaseAndSendable,注意不支持嵌套message，需要去掉对应嵌套message的proto文件
./bin/protoc.exe -I ../../third_party/protobuf/src -I ../../tests/TurboTransProtobufCommon/protobufs/protofile --plugin protoc-gen-ArkTSPlugin=./bin/protoc-gen-ArkTSPlugin.exe  --ArkTSPlugin_out ../../tests/TurboTransProtobufCommon/protobufs/ArkTS/camelCaseAndSendable --ArkTSPlugin_opt=namePattern=CamelCase,sendable=true ../../tests/TurboTransProtobufCommon/protobufs/protofile/*.proto
#生成代码camelCaseAndNoSendable
./bin/protoc.exe -I ../../third_party/protobuf/src -I ../../tests/TurboTransProtobufCommon/protobufs/protofile --plugin protoc-gen-ArkTSPlugin=./bin/protoc-gen-ArkTSPlugin.exe  --ArkTSPlugin_out ../../tests/TurboTransProtobufCommon/protobufs/ArkTS/camelCaseAndNoSendable --ArkTSPlugin_opt=namePattern=CamelCase,sendable=false ../../tests/TurboTransProtobufCommon/protobufs/protofile/*.proto
```

# C++代码生成
```shell
./bin/protoc.exe  -I ../../third_party/protobuf/src -I ../../tests/TurboTransProtobufCommon/protobufs/protofile --cpp_out ../../tests/TurboTransProtobufCommon/protobufs/cpp ../../tests/TurboTransProtobufCommon/protobufs/protofile/*.proto
```
# java代码生成
```shell
./bin/protoc.exe  -I ../../third_party/protobuf/src -I ../../tests/TurboTransProtobufCommon/protobufs/protofile --java_out ../../tests/TurboTransProtobufCommon/protobufs/java ../../tests/TurboTransProtobufCommon/protobufs/protofile/*.proto
```

# pbjs代码生成(需要node环境)
```shell
#切换到TurboTransProtobufPlugin目录
node ./PBPlugin/node_modules/protobufjs-cli/bin/pbjs -t static-module -w es6 -o ../tests/TurboTransProtobufCommon/protobufs/pbjs/pbjs.js ../tests/TurboTransProtobufCommon/protobufs/protofile/*.proto
node ./PBPlugin/node_modules/protobufjs-cli/bin/pbts ../tests/TurboTransProtobufCommon/protobufs/pbjs/pbjs.js -o ../tests/TurboTransProtobufCommon/protobufs/pbjs/pbjs.d.ts
```
注意pbjs需要修改生成的代码
pbjs.d.ts修改为如下所示
```javascript
import $protobuf from "@ohos/protobufjs"
```
pbjs.js前四行修改为如下所示
```javascript
import $protobuf from "@ohos/protobufjs";
import Long from 'long';
$protobuf.util.Long=Long
$protobuf.configure()
```

# 需要重新生成代码场景
## 修改插件代码
需要根据ArkTS代码生成指南重新生成代码
## 新增proto场景
需要生成新增的proto对应语言的代码
## 升级protobuf库场景
需要重新生成ArkTS、CPP、Java的代码
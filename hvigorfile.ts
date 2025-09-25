import { hvigor } from "@ohos/hvigor";
import { appTasks } from '@ohos/hvigor-ohos-plugin';
import { serializationJsonGenerator } from "@hadss/hmserialization-json-plugin";
import { appPlugin } from "@hadss/hmrouter-plugin";
import { ClassTransformerCodeGenPlugin } from 'quick-transformer-codegen-plugin';

export default {
  system: appTasks,
  plugins: [
    serializationJsonGenerator(hvigor, {
      ignoreModuleNames: ['HMSerializationJSON', 'HMSerializationCore', 'PerformanceBaseline'],
      scanDir: ['src/main/ets'],
      saveGeneratedFile: false,
      deserializationMode: 'coarse',
      importRewrite: {
        enableImportRewrite: true,
        scanPaths: ['src/main/ets', 'src/ohosTest/ets'],
        preserveOriginalImports: false
      }
    }),
    appPlugin({ ignoreModuleNames: ['HMSerializationCore', 'HMSerializationJSON', 'PerformanceBaseline'] }),
    ClassTransformerCodeGenPlugin(hvigor, {
      enable: true,
      preventModifySourceCode: false, //是否避免修改源码, 默认 true
      // whiteDirList: 源代码文件**父**路径白名单, 从工程根目录开始
      whiteDirList: ['/HMSerializationSample/PerformanceBaseline/src/main/ets/models/'],
      // blackDirList: 源代码文件**父**路径黑名单, 从工程根目录开始
      blackDirList: []
      // whiteDirList 和 blackDirList 都不配置的情况, 默认对工程进行全扫描
    })
  ]
};
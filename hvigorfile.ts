import { hvigor } from "@ohos/hvigor";
import { appTasks } from '@ohos/hvigor-ohos-plugin';
import { serializationJsonGenerator } from "@hadss/hmserialization-json-plugin";
import { appPlugin } from "@hadss/hmrouter-plugin";

export default {
  system: appTasks,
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
    }),
    appPlugin({ ignoreModuleNames: ['HMSerializationCore', 'HMSerializationJSON'] })
  ]
}
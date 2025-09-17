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
      saveGeneratedFile: false
    }),
    appPlugin({ ignoreModuleNames: ['HMSerializationCore', 'HMSerializationJSON'] })
  ]
}
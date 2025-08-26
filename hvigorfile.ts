import { hvigor } from "@ohos/hvigor";
import { appTasks } from '@ohos/hvigor-ohos-plugin';
import { serializationJsonGenerator } from "./HMSerializationJSONPlugin/dist/index.js";

export default {
  system: appTasks,
  plugins: [
    serializationJsonGenerator(hvigor, {
      ignoreModuleNames: ['HMSerializationJSON', 'HMSerializationCore'],
      scanDir: ['src/main/ets'],
      saveGeneratedFile: false
    })
  ]
}
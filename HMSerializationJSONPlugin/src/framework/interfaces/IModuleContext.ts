import { HvigorNode } from '@ohos/hvigor'
import { ModuleBuildProfile } from '@ohos/hvigor-ohos-plugin/src/options/build/module-build-profile'
import { ModuleJson } from '@ohos/hvigor-ohos-plugin/src/options/configure/module-json-options'
import { OhosModuleContext } from '@ohos/hvigor-ohos-plugin/src/plugin/context/plugin-context'
export interface IModuleContext {
  readonly node: HvigorNode
  readonly moduleContext: OhosModuleContext
  readonly moduleJsonOpt: ModuleJson.ModuleOptObj
  readonly buildProfileOpt: ModuleBuildProfile.ModuleBuildOpt
  readonly scanFiles: string[]

  initScanFiles(scanDir: string[]): void
}

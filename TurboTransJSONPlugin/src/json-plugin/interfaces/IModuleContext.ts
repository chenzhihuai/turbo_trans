import { HvigorNode } from '@ohos/hvigor'
import { ModuleBuildProfile } from '@ohos/hvigor-ohos-plugin/src/options/build/module-build-profile'
import { OhosModuleContext } from '@ohos/hvigor-ohos-plugin/src/plugin/context/plugin-context'

export interface IModuleContext {
  readonly node: HvigorNode
  readonly moduleContext: OhosModuleContext
  readonly buildProfileOpt: ModuleBuildProfile.ModuleBuildOpt
  readonly scanFiles: string[]

  initScanFiles(scanDir: string[]): void
}
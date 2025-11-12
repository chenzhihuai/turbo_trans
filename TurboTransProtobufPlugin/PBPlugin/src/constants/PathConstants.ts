import { Config } from './TypesConfig';

export const PathConstants: Config ={
  exePath: 'TurboTransProtobufPlugin/bin/protoc',
  pluginPath: 'TurboTransProtobufPlugin/bin/protoc-gen-ArkTSPlugin.exe',
  saveDir: 'src/generated/ArkTS',
  optInfo: {
    namePattern: 'DefaultPattern',
    sendable: true,
    debug: false
  },
  scanDir: ['src/main'],
  ignoreModuleNames: [],
}
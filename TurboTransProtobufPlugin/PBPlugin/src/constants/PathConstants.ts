import { Config } from './TypesConfig';
import path from 'path';
import os from 'os'

const exeDir = path.resolve(__dirname, '../../../bin')
const platform = os.platform();
const exeExtension = platform =='win32' ? '.exe' : '';

export const PathConstants: Config ={
  exePath: path.join(exeDir, `/protoc${exeExtension}`),
  pluginPath: path.join(exeDir, `/protoc-gen-ArkTSPlugin${exeExtension}`),
  saveDir: 'src/generated/ArkTS',
  optInfo: {
    namePattern: 'DefaultPattern',
    sendable: true,
    debug: false
  },
  scanDir: ['src/main'],
  ignoreModuleNames: [],
}
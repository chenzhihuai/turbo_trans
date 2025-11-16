import { Config } from './TypesConfig';
import path from 'path';
import os from 'os';
import fs from 'fs';

const platform = os.platform();
const exeExtension = platform === 'win32' ? '.exe' : '';

// 根据平台决定执行文件目录
let exeDir = path.resolve(__dirname, '../../../bin');
if (platform === 'win32') {
  const targetDir = '.hvigor/cache';
  const protocSource = path.join(exeDir, `protoc${exeExtension}`);
  const protocTarget = path.join(targetDir, `protoc${exeExtension}`);
  const pluginSource = path.join(exeDir, `protoc-gen-ArkTSPlugin${exeExtension}`);
  const pluginTarget = path.join(targetDir, `protoc-gen-ArkTSPlugin${exeExtension}`);

  // 确保目标目录存在
  if (!fs.existsSync(targetDir)) {
    fs.mkdirSync(targetDir, { recursive: true });
  }

  // 复制文件
  fs.copyFileSync(protocSource, protocTarget);
  fs.copyFileSync(pluginSource, pluginTarget);

  exeDir = targetDir;
}

export const PathConstants: Config = {
  exePath: path.join(exeDir, `/protoc${exeExtension}`),
  pluginPath: path.join(exeDir, `/protoc-gen-ArkTSPlugin${exeExtension}`),
  saveDir: 'src/generated/ArkTS',
  optInfo: {
    namePattern: 'DefaultPattern',
    sendable: true,
    debug: false,
    generateFunctions:[]
  },
  scanDir: ['src/main'],
  ignoreModuleNames: [],
};
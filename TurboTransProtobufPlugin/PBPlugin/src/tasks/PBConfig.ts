import { hvigor } from '@ohos/hvigor';
import path from 'path';
import fs from 'fs';
import { PathConstants } from '../constants/PathConstants';
import { OptInfo } from '../constants/TypesConfig';

export class PBConfig {
  exePath: string;
  pluginPath: string;
  scanDir: Array<string>;
  saveDir: string;
  ignoreModuleNames: Array<string>;
  optInfo: OptInfo;
  otheMap: Map<string, string> = new Map<string, string>();
  paras: Record<string, any> = {};

  public setParas(paras: Record<string, any>) {
    this.paras = paras;
  }

  constructor() {
    this.exePath = PathConstants.exePath;
    this.scanDir = PathConstants.scanDir;
    this.ignoreModuleNames = PathConstants.ignoreModuleNames;
    this.saveDir = PathConstants.saveDir;
    this.optInfo = PathConstants.optInfo;
    this.pluginPath = PathConstants.pluginPath;
  }

  public parseParas() {
    Object.entries(this.paras).forEach(([key, value]) => {
      if (key == "exePath") {
        this.exePath = value;
      } else if (key == "scanDir") {
        this.scanDir = value;
      } else if (key == "saveDir") {
        this.saveDir = value;
      } else if (key == "optInfo") {
        Object.assign(this.optInfo, value);
      } else if (key == "pluginPath") {
        this.pluginPath = value;
      } else if (key == "ignoreModuleNames") {
        this.ignoreModuleNames = value;
      } else {
        this.otheMap.set(key, value);
      }
    });
  }

  public getExeParaStr(): Array<string> {
    if (this.exePath == "") {
      this.exePath = this.getDefaultExePath();
    }
    let strList: Array<string> = [];
    hvigor.getRootNode().subNodes(subNode => {
      const subNodeName = subNode.getNodeName();
      if (this.ignoreModuleNames.includes(subNodeName)) {
        return;
      }
      let str: string = '\"' + this.exePath + '\"';

      const scanPath = this.getScanPath(subNodeName);
      if (scanPath === '') {
        console.log(`${subNodeName}模块扫描路径,proto文件为空`);
        return; // 立即返回，跳过当前子节点
      }

      str += this.getPluginPath();
      str += this.getSavePath(subNodeName);
      str += this.getOptInfo();
      str += scanPath;

      this.otheMap.forEach((value, key) => {
        str += " " + key;
        if ((value != null) && (value != "")) {
          str += "=" + value;
        }
      });
      strList.push(str);
    });
    return strList;
  }

  private getDefaultExePath(): string {
    const rootNode = hvigor.getRootNode();
    const moduleFile = rootNode.nodeDir;
    let exePath = path.join(moduleFile.getPath(), PathConstants.exePath);
    return exePath;
  }

  private getPluginPath(): string {
    let pluginPathStr = " --plugin=protoc-gen-ArkTSPlugin=";
    return pluginPathStr += this.pluginPath;
  }

  private getSavePath(subNodeName: string): string {
    let savePathStr = " --ArkTSPlugin_out=";
    const saveDir = path.join(subNodeName, this.saveDir);
    return savePathStr += saveDir;

  }

  private _scanDirectory(currentPath: string, rootPath: string): string[] {
    const protoFiles: string[] = [];
    const files = fs.readdirSync(currentPath);

    for (const file of files) {
      const fullPath = path.join(currentPath, file);
      const stat = fs.statSync(fullPath);

      if (stat.isDirectory()) {
        // 递归扫描子目录
        const subDirResults = this._scanDirectory(fullPath, rootPath);
        protoFiles.push(...subDirResults);
      } else if (stat.isFile() && file.endsWith('.proto')) {
        // 获取文件相对于根路径的相对路径
        const relativePath = path.relative(rootPath, fullPath);
        protoFiles.push(relativePath);
      }
    }
    return protoFiles;
  }

  private getScanPath(subNodeName: string): string{
    let scanPathStr = " -I=";
    const protoFiles: string[] = [];
    const rootNode = hvigor.getRootNode();
    const moduleFile = rootNode.nodeDir;
    // 遍历 scanDir 中的每个子目录
    for (const dir of this.scanDir) {
      const fullPath = path.join(subNodeName, dir);
      // 检查目录是否存在
      if (!fs.existsSync(fullPath)) {
        continue;
      }
      // 递归扫描目录
      const scanResults = this._scanDirectory(fullPath, moduleFile.getPath());
      if (scanResults.length !== 0) {
        scanPathStr += fullPath+' ';
      }
      protoFiles.push(...scanResults);
    }
    // 如果没有找到任何 .proto 文件，立即返回空字符串
    if (protoFiles.length === 0) {
      return '';
    } else {
      try {
        const saveDir = path.join(moduleFile.getPath(), subNodeName, this.saveDir);
        if (!fs.existsSync(saveDir)) {
          fs.mkdirSync(saveDir, { recursive: true });
          console.log(`目录创建成功: ${saveDir}`);
        }
      } catch (error: any) {
        console.error(`目录创建失败: ${error}`);
      }
    }
    console.log(`${subNodeName}模块，共找到 ${protoFiles.length}个proto文件：`);
    // 用空格拼接所有文件的路径
    return scanPathStr += protoFiles.join(' ');
  }

  private getOptInfo(): string {
    let optInfoStr = " --ArkTSPlugin_opt=";
      const transformedOptInfo: Record<string, any> = {};
    // 遍历原始 optInfo 对象
    Object.entries(this.optInfo).forEach(([key, val]) => {
      if (key === 'debug') {
        // 将 debug 转换为 logPattern
        transformedOptInfo['logPattern'] = val ? 'Debug' : 'DefaultLog';
      } else {
        // 其他键值对保持不变
        transformedOptInfo[key] = val;
      }
    });

    optInfoStr += Object.entries(transformedOptInfo)
      .map(([key, val]) => `${key}=${val}`)
      .join(',');
    return optInfoStr;
  }
}
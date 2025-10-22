import { hvigor } from '@ohos/hvigor'

const defaultProtocPath = "/TurboTransProtobufPlugin/bin/protoc.exe";
const defaultPluginPath = "./TurboTransProtobufPlugin/bin/protoc-gen-ArkTSPlugin.exe";
const defaultOptInfo = "namePattern=CamelCase,sendable=true";
const defaultSaveInfo = "./TurboTransProtobufPlugin/generated/ArkTS";

export class PBConfig {
  exePath: string;
  pluginPath: string;
  scanDir: string;
  saveDir: string;
  optInfo: string;
  otheMap: Map<string, string> = new Map<string, string>();
  paras: Record<string, string> = {};

  public setParas(paras: Record<string, string>) {
    this.paras = paras;
  }

  constructor() {
    this.exePath = "";
    this.scanDir = "";
    this.saveDir = "";
    this.optInfo = "";
    this.pluginPath =  "";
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
        this.optInfo = value;
      } else if (key == "pluginPath") {
        this.pluginPath = value;
      } else {
        this.otheMap.set(key, value);
      }
    })
  }

  public getExeParaStr(): string {
    if (this.exePath == "") {
      this.exePath = this.getDefaultExePath();
    }

    let str: string = '\"' + this.exePath + '\"';

    str += this.getPluginPath();
    str += this.getSavePath();
    str += this.getoptInfo();

    this.otheMap.forEach((value, key) => {
      str += " " + key;
      if ((value != null) && (value != "")) {
        str += "=" + value;
      }
    });
    console.log('str:' + str);
    return str;
  }

  private getDefaultExePath(): string {
    const rootNode = hvigor.getRootNode();
    const moduleFile = rootNode.nodeDir;
    let exePath = moduleFile.getPath() + defaultProtocPath;
    return exePath;
  }

  private getPluginPath(): string {
    let pluginPathStr = " --plugin=protoc-gen-ArkTSPlugin=";

    if (this.pluginPath == "") {
      pluginPathStr += defaultPluginPath;
    } else {
      pluginPathStr += this.pluginPath;
    }
    return pluginPathStr;
  }

  private getSavePath(): string {
    let savePathStr = " --ArkTSPlugin_out=";

    if (this.saveDir == "") {
      savePathStr += defaultSaveInfo;
    } else {
      savePathStr += this.saveDir;
    }
    return savePathStr;
  }

  private getoptInfo(): string {
    let optInfoStr = " --ArkTSPlugin_opt=";

    if (this.optInfo == "") {
      optInfoStr += defaultOptInfo;
    } else {
      optInfoStr += this.optInfo;
    }
    return optInfoStr;
  }
}
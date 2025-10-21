import { hvigor } from '@ohos/hvigor'

const defaultPath = "/TurboTransProtobufPlugin/bin/protoc-gen-ArkTSPlugin.exe";

export class PBConfig {
  exePath: string;
  scanDir: string;
  saveDir: string;
  sendableFlag: boolean;
  otheMap: Map<string, string> = new Map<string, string>();
  paras: Record<string, string> = {};

  public setParas(paras: Record<string, string>) {
    this.paras = paras;
  }

  constructor(sendableFlag: boolean = true) {
    this.exePath = "";
    this.scanDir = "";
    this.saveDir = "";
    this.sendableFlag = sendableFlag;
  }

  public parseParas() {
    Object.entries(this.paras).forEach(([key, value]) => {
      if (key == "exePath") {
        this.exePath = value;
      } else if (key == "scanDir") {
        this.scanDir = value;
      } else if (key == "saveDir") {
        this.saveDir = value;
      } else if (key == "sendable") {
        if (value == "false") {
          this.sendableFlag = false;
        } else {
          this.sendableFlag = true;
        }
      } else {
        if (typeof value == "string") {
          this.otheMap.set(key, value);
        } else {
          console.log('type unknown.');
        }
      }
    })
  }

  public getExeParaStr(): string {
    if (this.exePath == "") {
      this.exePath = this.getDefaultExePath();
    }
    if (this.scanDir == "") {
      console.log('scanDir is lost.');
      return "";
    }
    if (this.saveDir == "") {
      console.log('saveDir is lost.');
      return "";
    }

    let str: string = '\"' + this.exePath + '\"';
    str += " scanDir=" + this.scanDir;
    str += " saveDir=" + this.saveDir;
    if (this.sendableFlag) {
      str += " sendable";
    }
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
    let exePath = moduleFile.getPath() + defaultPath;
    return exePath;
  }
}
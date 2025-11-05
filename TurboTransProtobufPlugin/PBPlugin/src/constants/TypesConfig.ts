export interface OptInfo {
  namePattern: string;
  sendable: boolean;
  debug: boolean;
}

export interface Config {
  exePath: string;
  pluginPath: string;
  saveDir: string;
  optInfo: OptInfo;
  scanDir: string[];
  ignoreModuleNames: string[];
}
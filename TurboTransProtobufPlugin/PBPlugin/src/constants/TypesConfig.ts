export interface OptInfo {
  namePattern: string;
  sendable: boolean;
  debug: boolean;
  generateFunctions: string[];
}

export interface Config {
  exePath: string;
  pluginPath: string;
  saveDir: string;
  optInfo: OptInfo;
  scanDir: string[];
  srcDir: string;
  ignoreModuleNames: string[];
}
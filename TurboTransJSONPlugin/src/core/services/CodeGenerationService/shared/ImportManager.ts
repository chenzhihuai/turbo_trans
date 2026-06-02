/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import SerializationPathUtil from '../../../utils/SerializationPathUtil';
import { DecoratorConstants, ITaskContext, NamedImport } from '../../..';

interface ImportInfo {
  modulePath: string;
  importedNames: NamedImport[];
  isDefaultImport: boolean;
  isNamespaceImport: boolean;
}

export class ImportManager {
  private imports: Map<string, ImportInfo> = new Map();
  private defaultImports: Map<string, string> = new Map();
  // 跟踪类型名称到模块路径的映射，用于去重
  private typeToModulePath: Map<string, string> = new Map();
  // 路径映射器
  private context: ITaskContext | null = null;

  registerCoreImports(interfaceNames: string[]): void {
    const coreModule = DecoratorConstants.TURBO_TRANS_CORE_PACKAGE;

    for (const interfaceName of interfaceNames) {
      this.registerCustomImport(coreModule, interfaceName);
    }
  }

  registerJsonImports(names: string[]): void {
    const jsonModule = '@hadss/turbo-trans-json';

    for (const name of names) {
      this.registerCustomImport(jsonModule, name);
    }
  }

  registerArkTSImports(names: string[]): void {
    const arkTSModule = '@kit.ArkTS';

    for (const name of names) {
      this.registerCustomImport(arkTSModule, name);
    }
  }

  registerCustomImport(modulePath: string, importedName: string, aliasName?: string): void {
    // 智能去重：检查是否已有同名类型的更好路径
    if (this.typeToModulePath.has(importedName)) {
      const existingModulePath = this.typeToModulePath.get(importedName)!;

      // 如果当前路径是模块化路径，而已存在的是相对路径，则替换
      if (this.isModularPath(modulePath) && this.isRelativePath(existingModulePath)) {
        // 移除旧的相对路径导入
        this.removeImportFromModule(existingModulePath, importedName, aliasName);
        // 更新映射
        this.typeToModulePath.set(importedName, modulePath);
      } else if (this.isRelativePath(modulePath) && this.isModularPath(existingModulePath)) {
        // 如果当前是相对路径，已存在的是模块化路径，则忽略当前注册
        return;
      }
    } else {
      // 首次注册该类型
      this.typeToModulePath.set(importedName, modulePath);
    }

    this.appendNamedImportToModulePath(modulePath, importedName, aliasName);
  }

  private appendNamedImportToModulePath(
    modulePath: string,
    importedName: string,
    aliasName: string | undefined
  ): void {
    const namedImport: NamedImport = { name: importedName, alias: aliasName };
    if (!this.imports.has(modulePath)) {
      this.imports.set(modulePath, {
        modulePath,
        importedNames: [namedImport],
        isDefaultImport: false,
        isNamespaceImport: false
      });
      return;
    }
    const existingInfo = this.imports.get(modulePath)!;
    this.imports.set(modulePath, {
      ...existingInfo,
      importedNames: this.distinct([...existingInfo.importedNames, namedImport])
    });
  }

  private distinct(namedImports: readonly NamedImport[]): NamedImport[] {
    const tokens = new Set<string>();
    const result: NamedImport[] = [];
    namedImports.forEach(ni => {
      // 这里隐含了一个信息, name和alias中不会出现 # 和 : 字符
      const token = ni.alias === undefined ? `#${ni.name}` : `${ni.name}:${ni.alias}`;
      if (tokens.has(token)) {
        return;
      }
      tokens.add(token);
      result.push(ni);
    });
    return result;
  }

  registerDefaultImport(modulePath: string, importedName: string): void {
    if (this.defaultImports.has(modulePath)) {
      return;
    }

    this.defaultImports.set(modulePath, importedName);
  }

  /**
   * 判断是否为模块化路径（不以 . 或 / 开头，不是 @开头的包名）
   */
  private isModularPath(modulePath: string): boolean {
    return !modulePath.startsWith('.') &&
      !modulePath.startsWith('/') &&
      !modulePath.startsWith('@') &&
    modulePath.includes('/');
  }

  private isRelativePath(modulePath: string): boolean {
    return modulePath.startsWith('./') || modulePath.startsWith('../');
  }

  private removeImportFromModule(modulePath: string, importedName: string, aliasName?: string): void {
    if (!this.imports.has(modulePath)) {
      return;
    }
    const existingInfo = this.imports.get(modulePath)!;
    const otherNames = existingInfo.importedNames.filter(namedImport => {
      return !(namedImport.name === importedName && namedImport.alias === aliasName);
    });
    if (otherNames.length === 0) {
      // 如果该模块没有其他导入，则删除整个模块
      this.imports.delete(modulePath);
      return;
    }
    // 否则只更新导入列表
    this.imports.set(modulePath, {
      ...existingInfo,
      importedNames: otherNames
    });
  }

  getImportDeclarations(): Array<{ specifier: string, names: NamedImport[] }> {
    const imports: Array<{ specifier: string, names: NamedImport[] }> = [];
    for (const [specifier, infos] of this.imports) {
      imports.push({ specifier: specifier, names: infos.importedNames });
    }
    return imports;
  }

  getDefaultImport(): Array<{ specifier: string, name: string }> {
    const defaultImports: Array<{ specifier: string, name: string }> = [];
    for (const [specifier, info] of this.defaultImports) {
      defaultImports.push({ specifier: specifier, name: info });
    }
    return defaultImports;
  }

  clear(): void {
    this.imports.clear();
    this.defaultImports.clear();
    this.typeToModulePath.clear();
  }

  /**
   * 设置路径映射器
   *
   * @param context 任务上下文
   */
  setContext(context: ITaskContext): void {
    this.context = context;
  }

  /**
   * 注册自定义类型导入（使用模块化路径）
   * @param customTypeFilePath 自定义类型文件的绝对路径
   * @param typeName 类型名称
   */
  registerCustomTypeImport(customTypeFilePath: string, typeName: string, aliasName?: string): void {
    // 使用路径映射器计算模块化路径
    const modularImportPath = SerializationPathUtil.calculateModularImportPath(customTypeFilePath, this.context!);

    this.registerCustomImport(modularImportPath, typeName, aliasName);
  }

  /**
   * 注册跨模块类型导入（直接使用原始导入路径）
   * @param importPath 原始导入路径，如 'common' 或 '@hadss/turbo-trans-core'
   * @param typeName 类型名称
   */
  registerCrossModuleImport(importPath: string, typeName: string): void {
    this.registerCustomImport(importPath, typeName);
  }

  /**
   * 注册临时序列化器导入（从 tempSerializer/index.ets）
   * @param serializerName 序列化器名称（如 "PersonSerializer"）
   */
  registerTempSerializerImport(serializerName: string): void {
    // 计算 tempSerializer 目录的模块化路径
    const outputRoot = this.context!.getOutputRoot();
    const tempSerializerPath = SerializationPathUtil.pathResolve(outputRoot, 'tempSerializer');
    const modularImportPath = SerializationPathUtil.calculateModularImportPath(tempSerializerPath, this.context!);

    this.registerCustomImport(modularImportPath, serializerName);
  }
}

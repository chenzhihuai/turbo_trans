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

import { SourceFile } from 'ts-morph';
import { ClassAnalysis, InterfaceAnalysis, ITaskContext, StringConstants } from '../../..';
import { ImportManager } from '../shared/ImportManager';
import { SerializerGenerator } from './SerializerGenerator';
import SerializationPathUtil from '../../../utils/SerializationPathUtil';
import { TsMorphUtil } from '../../../utils/TsMorphUtil';
import * as ImportHelper from '../shared/ImportHelper';

/**
 * 临时序列化器入口信息
 */
interface TempSerializerEntryInfo {
  className: string; // 类名（如 "Person"）
  isGeneric: boolean;
  sourceFile: SourceFile; // ts-morph SourceFile
  importManager: ImportManager; // 独立的导入管理器
  uniqueFileName: string; // 唯一文件名（如 "model_user_PersonSerializer.ets"）
  serializerEntryName: string; // 序列化器入口名称
  serializerEntryExportAlias: string | undefined; // 序列化器入口在index.ets中导出时使用的别名
}

export class TempSerializerGenerator {
  private static INSTANCE: TempSerializerGenerator = new TempSerializerGenerator();
  private readonly TEMP_SERIALIZER_DIR_NAME: string = 'tempSerializer';
  private context: ITaskContext | null = null;
  private readonly classUniqueKeyToSerializerEntryImportNameMap: Map<string, string> = new Map();
  private readonly seenSerializerEntryImportNames: Set<string> = new Set();
  /**
   * 注意 classUniqueKeyToSerializerEntryImportNameMap seenSerializerEntryNames classUniqueKeyToSerializerEntryInfoMap
   * 的更新时机是不一样的, classUniqueKeyToSerializerEntryImportNameMap 和 seenSerializerEntryNames 更新更早,
   * 而 classUniqueKeyToSerializerEntryInfoMap 则因为需要递归生成属性的临时序列化器入口, 而更新较晚,
   * 所以判断是否已经处理过 classUniqueKey 时, 不应该使用 classUniqueKeyToSerializerEntryInfoMap
   */
  private readonly classUniqueKeyToSerializerEntryInfoMap: Map<string, TempSerializerEntryInfo> = new Map();

  private constructor() {
  }

  static getInstance(): TempSerializerGenerator {
    return this.INSTANCE;
  }

  init(context: ITaskContext): void {
    this.context = context;
    // 确保 tempSerializer 目录存在
    const tempDir = this.getTempSerializerDir();
    if (!SerializationPathUtil.exist(tempDir)) {
      SerializationPathUtil.ensureDirSync(tempDir);
    }

    // 清空文件映射（支持多次调用init）
    this.classUniqueKeyToSerializerEntryImportNameMap.clear();
    this.seenSerializerEntryImportNames.clear();
    this.classUniqueKeyToSerializerEntryInfoMap.clear();
  }

  private getTempSerializerDir(): string {
    return SerializationPathUtil.pathResolve(this.context!.getOutputRoot(), this.TEMP_SERIALIZER_DIR_NAME);
  }

  /**
   * 生成单个类的序列化器文件
   * @param classAnalysis 类分析结果
   * @param crossModuleImportPath 跨模块导入路径（如 'common'），用于跨模块类的导入
   * @return 为该类生成的临时序列化器入口的导入名称
   */
  generateSerializer(classAnalysis: ClassAnalysis | InterfaceAnalysis, crossModuleImportPath?: string): string {
    const classUniqueKey = this.getUniqueKey(classAnalysis);
    // 检查是否已生成，避免重复
    if (this.classUniqueKeyToSerializerEntryImportNameMap.has(classUniqueKey)) {
      return this.classUniqueKeyToSerializerEntryImportNameMap.get(classUniqueKey)!;
    }

    const serializerEntryName = this.generateSerializerEntryName(classAnalysis);
    const serializerEntryExportAlias =
      this.generateSerializerEntryExportAlias(serializerEntryName, classAnalysis, crossModuleImportPath);
    const serializerEntryImportName = serializerEntryExportAlias ?? serializerEntryName;
    // 先更新 classUniqueKeyToSerializerEntryImportNameMap 和 seenSerializerEntryImportNames,
    // 避免在递归处理属性临时序列化器入口时, 陷入死循环
    this.classUniqueKeyToSerializerEntryImportNameMap.set(classUniqueKey, serializerEntryImportName);
    this.seenSerializerEntryImportNames.add(serializerEntryImportName);

    // 生成唯一文件名
    const uniqueFileName = this.generateUniqueFileName(classAnalysis, crossModuleImportPath);
    const filePath = SerializationPathUtil.pathResolve(this.getTempSerializerDir(), uniqueFileName);

    // 创建独立的 SourceFile 和 ImportManager
    const sourceFile = TsMorphUtil.getProject().createSourceFile(filePath, '', { overwrite: true });
    const importManager = new ImportManager();
    importManager.setContext(this.context!);

    // 注册导入
    this.registerImports(classAnalysis, importManager, crossModuleImportPath);

    // 生成序列化器代码
    const serializerGenerator = new SerializerGenerator(importManager);
    const serializableGeneratorContext = serializerGenerator.generate(sourceFile, classAnalysis, this.context!);
    serializerGenerator.generateRegistration(sourceFile, serializableGeneratorContext);

    const info: TempSerializerEntryInfo = {
      className: classAnalysis.className,
      isGeneric: classAnalysis.generics.isGeneric,
      sourceFile,
      importManager,
      uniqueFileName,
      serializerEntryName,
      serializerEntryExportAlias
    };
    // 最后更新序列化器入口信息
    this.classUniqueKeyToSerializerEntryInfoMap.set(classUniqueKey, info);
    return serializerEntryImportName;
  }

  private getUniqueKey(classAnalysis: ClassAnalysis | InterfaceAnalysis): string {
    return `${classAnalysis.sourceFilePath}#${classAnalysis.className}`;
  }

  private generateSerializerEntryName(analysis: ClassAnalysis | InterfaceAnalysis): string {
    const entryName = analysis.generics.isGeneric ? StringConstants.SERIALIZER_FACTORY : StringConstants.SERIALIZER;
    return `${analysis.className}${entryName}`;
  }

  /**
   * 生成序列化器入口的导出别名（用于冲突情况）
   * 示例：
   * model_user_PersonSerializer → ModelUserPersonSerializer
   * model_user_PersonSerializerFactory → ModelUserPersonSerializerFactory
   */
  private generateSerializerEntryExportAlias(
    serializerEntryName: string,
    analysis: ClassAnalysis | InterfaceAnalysis,
    crossModuleImportPath: string | undefined
  ): string | undefined {
    if (!this.seenSerializerEntryImportNames.has(serializerEntryName)) {
      return undefined;
    }
    const pathPrefix = this.extractPathPrefix(analysis.sourceFilePath, crossModuleImportPath);
    if (!pathPrefix) {
      return serializerEntryName;
    }
    // 将路径前缀转换为 PascalCase
    const pascalPrefix = pathPrefix
      .split('_')
      .map((part) => part.charAt(0).toUpperCase() + part.slice(1))
      .join('');
    return `${pascalPrefix}${serializerEntryName}`;
  }

  /**
   * 从源文件路径提取唯一前缀
   * 使用 context.calculateSourceRootToModuleRoot() 计算相对路径
   * @param sourceFilePath 源文件绝对路径
   * @param crossModuleImportPath 跨模块导入路径（如 'common'）
   * @returns 相对路径的父目录名称（如 "model_user" 或 "common_models"）
   */
  private extractPathPrefix(sourceFilePath: string, crossModuleImportPath?: string): string {
    // 跨模块场景：使用模块名 + 相对路径
    if (crossModuleImportPath) {
      return this.extractCrossModulePathPrefix(sourceFilePath, crossModuleImportPath);
    }

    // 同模块场景：使用 context 计算
    return this.extractSameModulePathPrefix(sourceFilePath);
  }


  /**
   * 生成唯一的序列化器文件名
   * 示例：model/user/Person.ets → model_user_PersonSerializer.ets
   * 跨模块示例：common模块的Address → common_models_AddressSerializer.ets
   */
  private generateUniqueFileName(
    classAnalysis: ClassAnalysis | InterfaceAnalysis,
    crossModuleImportPath?: string
  ): string {
    const prefix = this.extractPathPrefix(classAnalysis.sourceFilePath, crossModuleImportPath);

    if (prefix) {
      return `${prefix}_${classAnalysis.className}${StringConstants.SERIALIZER}.ets`;
    } else {
      return `${classAnalysis.className}${StringConstants.SERIALIZER}.ets`;
    }
  }

  private registerImports(
    classAnalysis: ClassAnalysis | InterfaceAnalysis,
    importManager: ImportManager,
    crossModuleImportPath?: string
  ): void {
    // 注册源文件导入：跨模块使用模块路径，同模块计算相对路径
    if (crossModuleImportPath) {
      importManager.registerCrossModuleImport(crossModuleImportPath, classAnalysis.className);
    } else {
      importManager.registerCustomTypeImport(classAnalysis.sourceFilePath, classAnalysis.className);
    }
    // 拷贝源文件导入
    let sourceFile: SourceFile;
    if ((classAnalysis as ClassAnalysis).originalClass) {
      sourceFile = (classAnalysis as ClassAnalysis).originalClass!.getSourceFile();
    } else {
      sourceFile = (classAnalysis as InterfaceAnalysis).originalInterface!.getSourceFile();
    }

    sourceFile.getSourceFile().getImportDeclarations().forEach(importDecl => {
      ImportHelper.registerSingleImportDeclaration(importDecl, classAnalysis.sourceFilePath, importManager);
    });
  }

  saveFile(): void {
    // 1. 保存所有序列化器文件
    for (const [_, fileInfo] of this.classUniqueKeyToSerializerEntryInfoMap) {
      // 添加导入语句
      ImportHelper.applyImportDeclarations(fileInfo.importManager, fileInfo.sourceFile);

      // 格式化代码
      fileInfo.sourceFile.formatText();
      // 保存文件
      fileInfo.sourceFile.saveSync();
    }

    // 2. 生成 index.ets 统一导出文件
    this.generateIndexFile();
  }

  private generateIndexFile(): void {
    const indexSourceFile = this.createIndexSourceFile();
    const exportStatements = this.generateExportStatements();
    // 添加导出语句到 index.ets
    indexSourceFile.addStatements(exportStatements.join('\n'));
    indexSourceFile.formatText();
    indexSourceFile.saveSync();
  }

  private createIndexSourceFile(): SourceFile {
    const indexFilePath = SerializationPathUtil.pathResolve(this.getTempSerializerDir(), 'index.ets');
    return TsMorphUtil.getProject().createSourceFile(indexFilePath, '', { overwrite: true });
  }

  private generateExportStatements(): string[] {
    return [...this.classUniqueKeyToSerializerEntryInfoMap.values()].map(this.generateSerializerEntryExportStatement);
  }

  private generateSerializerEntryExportStatement(info: TempSerializerEntryInfo): string {
    const moduleSpecifier = `./${info.uniqueFileName.replace('.ets', '')}`;
    let namedExport: string;
    if (info.serializerEntryExportAlias === undefined) {
      namedExport = info.serializerEntryName;
    } else {
      namedExport = `${info.serializerEntryName} as ${info.serializerEntryExportAlias}`;
    }
    return `export { ${namedExport} } from '${moduleSpecifier}';`;
  }

  /**
   * 提取跨模块类的路径前缀
   * 例如：common模块的 ets/models/Address.ets → common_models
   * 支持 src/main/ 和 src/generated/ 两种路径格式
   */
  private extractCrossModulePathPrefix(sourceFilePath: string, crossModuleImportPath: string): string {
    // 统一路径分隔符
    const normalizedPath = sourceFilePath.replace(/\\/g, '/');

    // 从源文件路径中提取 src/main 或 src/generated 后的相对路径
    let relativePath = '';
    const srcMainIndex = normalizedPath.indexOf('src/main/');
    if (srcMainIndex !== -1) {
      relativePath = normalizedPath.substring(srcMainIndex + 'src/main/'.length);
    } else {
      // 后续编译可能找到 src/generated/
      const srcGeneratedIndex = normalizedPath.indexOf('src/generated/');
      if (srcGeneratedIndex !== -1) {
        relativePath = normalizedPath.substring(srcGeneratedIndex + 'src/generated/'.length);
      }
    }

    if (!relativePath) {
      // 无法提取，使用模块名作为前缀
      return crossModuleImportPath.replace(/[^a-zA-Z0-9]/g, '_');
    }

    const dirPath = SerializationPathUtil.dirname(relativePath);

    // 去掉 ets/ 前缀
    let cleanedDirPath = dirPath;
    if (cleanedDirPath.startsWith('ets/') || cleanedDirPath.startsWith('ets\\')) {
      cleanedDirPath = cleanedDirPath.substring(4);
    }

    // 构建前缀：模块名_目录路径
    const modulePart = crossModuleImportPath.replace(/[^a-zA-Z0-9]/g, '_');
    if (cleanedDirPath && cleanedDirPath !== '.' && cleanedDirPath !== '') {
      const dirPart = cleanedDirPath.replace(/[\\/]/g, '_').replace(/[^a-zA-Z0-9_]/g, '_');
      return `${modulePart}_${dirPart}`;
    }
    return modulePart;
  }

  /**
   * 提取同模块类的路径前缀
   */
  private extractSameModulePathPrefix(sourceFilePath: string): string {
    // 使用 context 的方法计算相对路径（自动剔除 src/main 等前缀）
    // 例如：E:\project\module\src\main\ets\model\user\Person.ets → ets/model/user/Person.ets
    const relativePath = this.context!.calculateSourceRootToModuleRoot(sourceFilePath);

    // 提取父目录路径（去掉文件名）
    const dirPath = SerializationPathUtil.dirname(relativePath);

    // 如果在根目录（例如 ets 或 .），返回空字符串
    if (dirPath === '.' || dirPath === '' || dirPath === 'ets') {
      return '';
    }

    // 去掉 ets/ 前缀（如果存在）
    let cleanedDirPath = dirPath;
    if (cleanedDirPath.startsWith('ets/') || cleanedDirPath.startsWith('ets\\')) {
      cleanedDirPath = cleanedDirPath.substring(4); // 移除 "ets/" 或 "ets\"
    }

    // 如果清理后为空，返回空字符串
    if (cleanedDirPath === '' || cleanedDirPath === '.') {
      return '';
    }

    // 转换路径分隔符为下划线，仅保留字母数字和下划线
    return cleanedDirPath.replace(/[\\/]/g, '_').replace(/[^a-zA-Z0-9_]/g, '_');
  }
}

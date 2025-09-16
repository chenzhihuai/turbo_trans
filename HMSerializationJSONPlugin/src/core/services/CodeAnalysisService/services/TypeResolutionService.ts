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

import { SourceFile, Project } from 'ts-morph';
import { PropertyKind } from '../../../Types';
import SerializationPathUtil from '../../../utils/SerializationPathUtil';

interface TypeSearchOptions<T> {
  searchType: 'class' | 'interface' | 'enum' | 'any';
  resultMapper: (sourceFile: SourceFile, targetName: string, foundType: 'class' | 'interface' | 'enum') => T | null;
  enableCache?: boolean;
  cacheKeyPrefix?: string;
}

interface TypeSearchResult<T> {
  result: T;
  foundIn: 'current-file' | 'imports' | 'cross-module';
  filePath: string;
}

/**
 * TypeResolutionService - 类型解析服务
 * 
 * 负责解析和查找类型定义，包括：
 * - 导入路径解析
 * - 文件路径验证
 * - 模块内类型查找
 * - 跨模块类型查找
 */
export class TypeResolutionService {
  private project: Project;
  private searchCache = new Map<string, TypeSearchResult<any> | null>();

  constructor(project: Project) {
    this.project = project;
  }

  private resolveImportPath(moduleSpecifier: string, sourceFile: SourceFile): string | null {
    const currentFilePath = sourceFile.getFilePath();
    const currentDir = SerializationPathUtil.dirname(currentFilePath);

    // 处理相对路径导入
    if (moduleSpecifier.startsWith('./') || moduleSpecifier.startsWith('../')) {
      const resolvedPath = SerializationPathUtil.pathResolve(currentDir, moduleSpecifier);

      // 尝试不同的文件扩展名
      const extensions = ['.ets', '.d.ets'];
      for (const ext of extensions) {
        const fullPath = resolvedPath + ext;
        if (SerializationPathUtil.exist(fullPath)) {
          return fullPath;
        }
      }
    }

    return null;
  }

  private getOrLoadSourceFile(filePath: string): SourceFile | null {
    const existingFile = this.project.getSourceFile(filePath);
    if (existingFile) {
      return existingFile;
    }

    if (SerializationPathUtil.exist(filePath)) {
      return this.project.addSourceFileAtPath(filePath);
    }

    return null;
  }

  /**
   * 查找对象类型（类或接口）的来源信息
   * @param targetName 目标类型名称
   * @param sourceFile 起始源文件
   * @returns 查找结果包含来源信息，未找到时返回 null
   */
  findObjectWithSourceFile(targetName: string, sourceFile: SourceFile): TypeSearchResult<{sourceFile: SourceFile, objectType: 'class' | 'interface'}> | null {
    return this.findDefinition(targetName, sourceFile, {
      searchType: 'any',
      resultMapper: (foundSourceFile, name, foundType) => {
        if (foundType === 'class' || foundType === 'interface') {
          return { sourceFile: foundSourceFile, objectType: foundType };
        }
        return null;
      },
      enableCache: true,
      cacheKeyPrefix: 'object'
    });
  }

  /**
   * 类型查找方法-实现本文件-->本模块-->跨模块三步走查找逻辑
   *
   * @param targetName 目标类型名称
   * @param sourceFile 起始源文件
   * @param options 查找配置选项
   * @returns 查找结果，未找到时返回 null
   */
  private findDefinition<T>(targetName: string, sourceFile: SourceFile, options: TypeSearchOptions<T>): TypeSearchResult<T> | null {
    const cacheKey = options.enableCache ? 
      `${options.cacheKeyPrefix || 'default'}:${sourceFile.getFilePath()}:${targetName}` : null;
    
    // 检查缓存
    if (cacheKey && this.searchCache.has(cacheKey)) {
      const cached = this.searchCache.get(cacheKey);
      return cached !== undefined ? cached : null;
    }

    let result: TypeSearchResult<T> | null;

    // 步骤1：在当前文件中查找
    result = this.findInCurrentFile(targetName, sourceFile, options);
    if (result) {
      if (cacheKey) this.searchCache.set(cacheKey, result);
      return result;
    }

    // 步骤2：根据导入语句查找本模块内的类型定义
    result = this.findInImports(targetName, sourceFile, options);
    if (result) {
      if (cacheKey) this.searchCache.set(cacheKey, result);
      return result;
    }

    // 步骤3：查找oh_modules中的跨模块类型定义
    result = this.findInCrossModule(targetName, sourceFile, options);
    if (result) {
      if (cacheKey) this.searchCache.set(cacheKey, result);
      return result;
    }

    // 缓存未找到的结果
    if (cacheKey) this.searchCache.set(cacheKey, null);
    return null;
  }

  private findInCurrentFile<T>(targetName: string, sourceFile: SourceFile, options: TypeSearchOptions<T>): TypeSearchResult<T> | null {
    const foundType = this.searchInSourceFile(targetName, sourceFile, options.searchType);
    if (foundType) {
      const result = options.resultMapper(sourceFile, targetName, foundType);
      if (result) {
        return {
          result,
          foundIn: 'current-file',
          filePath: sourceFile.getFilePath()
        };
      }
    }
    return null;
  }

  private findInImports<T>(targetName: string, sourceFile: SourceFile, options: TypeSearchOptions<T>): TypeSearchResult<T> | null {
    const imports = sourceFile.getImportDeclarations();
    
    for (const importDecl of imports) {
      // TODO:当前实现只处理命名导入，default导入和命名空间导入暂未支持
      const namedImports = importDecl.getNamedImports();
      
      // 检查是否在命名导入中找到了目标类型
      for (const namedImport of namedImports) {
        const importName = namedImport.getName();
        if (importName === targetName) {
          // 找到了导入的类型，现在需要解析文件路径
          const moduleSpecifier = importDecl.getModuleSpecifierValue();
          const resolvedPath = this.resolveImportPath(moduleSpecifier, sourceFile);
          
          if (resolvedPath && SerializationPathUtil.exist(resolvedPath)) {
            // 加载外部文件并查找类型定义
            const externalSourceFile = this.getOrLoadSourceFile(resolvedPath);
            if (externalSourceFile) {
              const foundType = this.searchInSourceFile(targetName, externalSourceFile, options.searchType);
              if (foundType) {
                const result = options.resultMapper(externalSourceFile, targetName, foundType);
                if (result) {
                  return {
                    result,
                    foundIn: 'imports',
                    filePath: resolvedPath
                  };
                }
              }
            }
          }
        }
      }
    }
    
    return null;
  }

  /**
   * 查找oh_modules中的跨模块类型定义(TODO:暂未实现)
   */
  private findInCrossModule<T>(targetName: string, sourceFile: SourceFile, options: TypeSearchOptions<T>): TypeSearchResult<T> | null {
    return null;
  }

  /**
   * 在源文件中搜索指定类型
   * @param targetName 目标类型名称
   * @param sourceFile 源文件
   * @param searchType 搜索类型范围
   * @returns 找到的类型种类，未找到时返回 null
   */
  private searchInSourceFile(targetName: string, sourceFile: SourceFile, searchType: 'class' | 'interface' | 'enum' | 'any'): 'class' | 'interface' | 'enum' | null {
    // 查找类定义
    if (searchType === 'class' || searchType === 'any') {
      const classes = sourceFile.getClasses();
      for (const classDecl of classes) {
        if (classDecl.getName() === targetName) {
          return 'class';
        }
      }
    }

    // 查找接口定义
    if (searchType === 'interface' || searchType === 'any') {
      const interfaces = sourceFile.getInterfaces();
      for (const interfaceDecl of interfaces) {
        if (interfaceDecl.getName() === targetName) {
          return 'interface';
        }
      }
    }

    // 查找枚举定义
    if (searchType === 'enum' || searchType === 'any') {
      const enums = sourceFile.getEnums();
      for (const enumDecl of enums) {
        if (enumDecl.getName() === targetName) {
          return 'enum';
        }
      }
    }

    return null;
  }

  findPropertyKind(targetName: string, sourceFile: SourceFile): PropertyKind | null {
    const result = this.findDefinition(targetName, sourceFile, {
      searchType: 'any',
      resultMapper: (sourceFile, targetName, foundType) => {
        switch (foundType) {
          case 'class':
          case 'interface':
            return PropertyKind.OBJECT;
          case 'enum':
            return PropertyKind.ENUM;
          default:
            return null;
        }
      },
      enableCache: true,
      cacheKeyPrefix: 'property-kind'
    });
    
    return result ? result.result : null;
  }

  findClassFilePath(className: string, sourceFile: SourceFile): string | null {
    const result = this.findDefinition(className, sourceFile, {
      searchType: 'class',
      resultMapper: (sourceFile, targetName, foundType) => {
        return foundType === 'class' ? sourceFile.getFilePath() : null;
      },
      enableCache: true,
      cacheKeyPrefix: 'class-path'
    });
    
    return result ? result.result : null;
  }

  findEnumWithSourceFile(enumName: string, sourceFile: SourceFile): { sourceFile: SourceFile; filePath: string } | null {
    const result = this.findDefinition(enumName, sourceFile, {
      searchType: 'enum',
      resultMapper: (sourceFile, targetName, foundType) => {
        return foundType === 'enum' ? { sourceFile, filePath: sourceFile.getFilePath() } : null;
      },
      enableCache: true,
      cacheKeyPrefix: 'enum-info'
    });
    
    return result ? result.result : null;
  }
}
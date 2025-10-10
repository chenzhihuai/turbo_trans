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

import {IndentationText, Project, QuoteKind, SourceFile} from 'ts-morph';
import {ITaskContext, ClassAnalysis, StringConstants, PropertyKind} from '../../..';
import { ImportManager } from '../shared/ImportManager';
import { SerializerGenerator } from './SerializerGenerator';
import SerializationPathUtil from '../../../utils/SerializationPathUtil';

export class TempSerializerGenerator {
  private static INSTANCE: TempSerializerGenerator = new TempSerializerGenerator()
  private readonly TEMP_SERIALIZER_FILE_NAME: string = 'tempSerializer.ets';
  private context: ITaskContext | null = null;
  private importManager: ImportManager = new ImportManager();
  private sourceFile: SourceFile | null = null;
  private serializerGenerator: SerializerGenerator | null = null;

  private constructor() {}

  static getInstance(): TempSerializerGenerator {
    return this.INSTANCE
  }

  init(context: ITaskContext): void {
    this.context = context;
    this.importManager.setContext(context);
    const project = new Project();
    project.manipulationSettings.set({
      quoteKind: QuoteKind.Single,
      indentationText: IndentationText.TwoSpaces
    });
    this.sourceFile = project.createSourceFile(this.getTempSerializerFilePath(), '', { overwrite: true })
    this.serializerGenerator = new SerializerGenerator(this.importManager)
  }

  getTempSerializerFilePath(): string {
    return SerializationPathUtil.pathResolve(this.context!.getOutputRoot(), this.TEMP_SERIALIZER_FILE_NAME)
  }

  generateSerializer(classAnalysis: ClassAnalysis): void {
    if (!this.sourceFile!.getClass(`${classAnalysis.className}${StringConstants.SERIALIZER}`)) {
      this.registerImports(classAnalysis)
      // 已有的序列化器，跳过生成
      this.serializerGenerator!.generate(this.sourceFile!, classAnalysis, this.context!)
    }
  }

  private registerImports(classAnalysis: ClassAnalysis) {
    // 注册源文件导入
    this.importManager.registerCustomTypeImport(classAnalysis.sourceFilePath, classAnalysis.className)

    classAnalysis.properties.forEach((property) => {
      if([
        PropertyKind.COLLECTIONS_ARRAY,
        PropertyKind.COLLECTIONS_MAP,
        PropertyKind.COLLECTIONS_SET
      ].includes(property.type.kind)) {
        this.importManager.registerArkTSImports(['collections'])
      }
    })
  }

  saveFile(): void {
    // 添加导入语句
    this.importManager.getImportDeclarations().forEach(importDeclaration => {
      this.sourceFile!.addImportDeclaration({
        moduleSpecifier: importDeclaration.specifier,
        namedImports: [...new Set(importDeclaration.names)]
      })
    })
    // 格式化代码
    this.sourceFile!.formatText();
    // 保存文件
    this.sourceFile!.saveSync();
  }
}

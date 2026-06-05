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

import { ClassDeclaration } from 'ts-morph';
import { ClassAnalysis, DecoratorConstants, Logger } from '..';
import { ClassAnalyzer } from '../analyzers/ClassAnalyzer';
import { TsMorphUtil, isDecoratorFromPackage } from '../utils/TsMorphUtil';
import { CustomError, ErrorCodes } from '../utils/CustomError';

export class CodeAnalysisService {
  constructor() {
  }

  analyzeFile(filePath: string): ClassAnalysis[] {
    Logger.debug(`开始分析文件: ${filePath}`);

    const sourceFile = TsMorphUtil.getProject().addSourceFileAtPath(filePath);
    const classes = sourceFile.getClasses();
    const results: ClassAnalysis[] = [];

    for (const cls of classes) {
      const classAnalysis = this.analyzeClass(cls);
      if (classAnalysis) {
        results.push(classAnalysis);
      } else {
        Logger.debug(`${cls.getName()}无@Serializable装饰器，跳过分析`);
      }
    }

    Logger.debug(`文件分析完成: ${filePath}, 发现 ${results.length} 个@Serializable类`);

    return results;
  }

  private analyzeClass(cls: ClassDeclaration): ClassAnalysis | null {
    const hasSerializableDecorator = this.hasSerializableDecorator(cls);
    const implementsITSendableDirectly = ClassAnalyzer.implementsITSendableDirectly(cls);
    if (!hasSerializableDecorator && !implementsITSendableDirectly) {
      // 没有 `@Serializable` 装饰器, 也没有直接实现 `ITSendable` 标记接口, 跳过
      return null;
    }
    if (implementsITSendableDirectly) {
      // 找到ITSendable标记接口, 开始分析(含正确性检查, 可能抛出异常)
      return this.analyzeITSendableMarkedClassWithCheck(cls, hasSerializableDecorator);
    }
    // 找到@Serializable装饰器，开始分析
    return ClassAnalyzer.analyzeClass(cls);
  }

  private hasSerializableDecorator(classDeclaration: ClassDeclaration): boolean {
    const decorators = classDeclaration.getDecorators();
    return decorators.some(it => 
      it.getName() === DecoratorConstants.SERIALIZABLE && 
      isDecoratorFromPackage(it, DecoratorConstants.TURBO_TRANS_CORE_PACKAGE)
    );
  }

  private analyzeITSendableMarkedClassWithCheck(
    classDeclaration: ClassDeclaration,
    hasSerializableDecorator: boolean
  ): ClassAnalysis | never {
    const hasSendableDecorator = ClassAnalyzer.hasSendableDecorator(classDeclaration);
    if (!hasSendableDecorator || hasSerializableDecorator) {
      return this.throwITSendableViolationError(classDeclaration, hasSendableDecorator, hasSerializableDecorator);
    }
    return ClassAnalyzer.analyzeClass(classDeclaration);
  }

  private throwITSendableViolationError(
    classDeclaration: ClassDeclaration,
    hasSendableDecorator: boolean,
    hasSerializableDecorator: boolean
  ): never {
    const violations: string[] = [];
    if (!hasSendableDecorator) {
      violations.push('未被 @Sendable 装饰');
    }
    if (hasSerializableDecorator) {
      violations.push('被 @Serializable 装饰');
    }
    const className = classDeclaration.getName() ?? this.getClassFullQualifiedName(classDeclaration);
    throw new CustomError(
      `\`ITSendable\` 接口标记的类必须被 @Sendable 装饰, 且不能被 @Serializable 装饰：\n` +
        `\`${className}\` 类${violations.join('且')}，不符合要求。`,
      ErrorCodes.ITSENEABLE_VIOLATION
    );
  }

  private getClassFullQualifiedName(
    classDeclaration: ClassDeclaration,
    defaultValue: string = '匿名'
  ): string {
    return classDeclaration.getType().getSymbol()?.getFullyQualifiedName() ?? defaultValue;
  }

  dispose(): void {
    // 清理项目资源
    const sourceFiles = TsMorphUtil.getProject().getSourceFiles();
    Logger.info(`code analysis Clearing ${sourceFiles.length} source files...`);
    sourceFiles.forEach((sourceFile) => {
      TsMorphUtil.getProject().removeSourceFile(sourceFile);
    });
  }
}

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

import {
  Decorator,
  Expression,
  IndentationText,
  Node,
  Project,
  ProjectOptions,
  QuoteKind,
  SyntaxKind,
  ts,
  TypeChecker
} from 'ts-morph';
import { Logger } from '../logger/Logger';

/**
 * 检查装饰器是否来自指定的包
 * @param decorator 装饰器节点
 * @param packageName 包名（如 '@hadss/turbo-trans-core'）
 * @returns 是否来自指定的包
 */
function findMatchingImport(
  importDeclarations: import('ts-morph').ImportDeclaration[],
  packageName: string,
  decoratorName: string
): boolean {
  return importDeclarations.some(importDecl => {
    const moduleSpecifier = importDecl.getModuleSpecifierValue();
    if (moduleSpecifier !== packageName) {
      return false;
    }
    return importDecl.getNamedImports().some(namedImport => namedImport.getName() === decoratorName);
  });
}

export function isDecoratorFromPackage(decorator: Decorator, packageName: string): boolean {
  try {
    const callExpression = decorator.getCallExpression();
    if (!callExpression) {
      return false;
    }

    const expression = callExpression.getExpression();
    if (!Node.isIdentifier(expression)) {
      return false;
    }

    const symbol = expression.getSymbol();
    if (!symbol) {
      return false;
    }

    const declarations = symbol.getDeclarations();
    if (!declarations || declarations.length === 0) {
      return false;
    }

    const declaration = declarations[0];
    const sourceFile = declaration.getSourceFile();
    const importDeclarations = sourceFile.getImportDeclarations();
    
    return findMatchingImport(importDeclarations, packageName, expression.getText());
  } catch (error) {
    Logger.warn(`检查装饰器来源失败: ${error}`);
    return false;
  }
}

export class TsMorphUtil {
  public static project: Project | null = null;

  private constructor() {
  }

  public static getProject(options?: ProjectOptions): Project {
    if (!this.project) {
      Logger.info('创建ts-morph项目');
      this.project = new Project(
        options || {
          manipulationSettings: {
            indentationText: IndentationText.TwoSpaces,
            quoteKind: QuoteKind.Single
          },
          compilerOptions: {
            allowNonTsExtensions: true
          }
        }
      );
    }
    return this.project;
  }

  public static getTypeChecker(): TypeChecker {
    return this.getProject().getTypeChecker();
  }

  public static clearProject(): void {
    const sourceFiles = TsMorphUtil.getProject().getSourceFiles();
    Logger.info(`Clearing ${sourceFiles.length} source files...`);
    if (sourceFiles && sourceFiles.length > 0) {
      sourceFiles.forEach((sourceFile) => {
        TsMorphUtil.getProject().removeSourceFile(sourceFile);
      });
    }
    TsMorphUtil.project = null;
  }

  /**
   * 获得入参表达式的核心表达式，剔除包裹其的装饰性编译期表达式
   * @description 递归剥离 as/satisfies/括号/非空断言 等仅编译期生效的装饰性包裹，返回无额外包装的核心表达式
   * @param expression 待处理的原始表达式（可能包含多层装饰性包裹）
   * @returns 剥离所有装饰性包裹的核心表达式（如 ArrayLiteralExpression、ObjectLiteralExpression 等）
   */
  public static getCoreExpression(expression: Expression<ts.Expression>): Expression<ts.Expression> {
    if (expression.isKind(SyntaxKind.AsExpression)) {
      return this.getCoreExpression(expression.getExpression());
    }
    if (expression.isKind(SyntaxKind.SatisfiesExpression)) {
      return this.getCoreExpression(expression.getExpression());
    }
    if (expression.isKind(SyntaxKind.ParenthesizedExpression)) {
      return this.getCoreExpression(expression.getExpression());
    }
    if (expression.isKind(SyntaxKind.NonNullExpression)) {
      return this.getCoreExpression(expression.getExpression());
    }
    if (expression.isKind(SyntaxKind.NewExpression)) {
      const constructor = expression.getExpression().asKind(SyntaxKind.Identifier);
      if (constructor === undefined) {
        return expression;
      }
      const constructorName: string | undefined = constructor.getType().getSymbol()?.getFullyQualifiedName();
      if (constructorName !== 'ObjectConstructor') {
        // 不是new Object(), 无法剥离
        return expression;
      }
      const firstConstructorArg: Node | undefined = expression.getArguments()[0];
      if (!Node.isExpression(firstConstructorArg)) {
        // new Object()无参, 也无法剥离
        return expression;
      }
      return this.getCoreExpression(firstConstructorArg);
    }
    return expression;
  }
}

/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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
import { ClassAnalysis } from '../../../../Types';
import { Logger } from '../../../../logger/Logger';

/**
 * 添加 toJson 方法
 * @param classDeclaration 类定义
 * @param classAnalysis 类分析
 */
export function addToJsonMethod(classDeclaration: ClassDeclaration, classAnalysis: ClassAnalysis): void {
    // 检查是否已存在该方法
    if (classDeclaration.getMethod('toJson')) {
        Logger.warn(`Class ${classAnalysis.className} already has toJson method, skipped generation.`);
        return;
    }
    const methodBody = 'return TJSON.toString(this, typeKey)';
    classDeclaration.addMethod({
        name: 'toJson',
        returnType: 'string',
        parameters: [{
            name: 'typeKey',
            type: 'TypeKey',
            hasQuestionToken: true
        }],
        statements: [methodBody]
    });
}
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

import * as Handlebars from 'handlebars';
import SerializationPathUtil from '../../../../utils/SerializationPathUtil';
import { DeserializationMode } from '../../../../Types';

export class HandlebarsTemplateEngine {
  private readonly templates = new Map<string, HandlebarsTemplateDelegate>();

  private readonly CoarseTemplatePath: string = SerializationPathUtil.pathResolve(__dirname, '../../../../../../template/SerializerCoarseTemplate.hbs');
  private readonly PreciseTemplatePath: string = SerializationPathUtil.pathResolve(__dirname, '../../../../../../template/SerializerPreciseTemplate.hbs');

  constructor() {
    this.registerBuiltinHelpers();
    this.registerTemplate();
  }

  render(templateName: string, context: any): string {
    const template = this.templates.get(templateName);
    if (!template) {
      throw new Error(`Template '${templateName}' not found. Available templates: [${Array.from(this.templates.keys()).join(', ')}]`);
    }

    try {
      return template(context);
    } catch (error) {
      throw new Error(`Failed to render template '${templateName}': ${error instanceof Error ? error.message : String(error)}`);
    }
  }

  registerTemplate(): void {
    try {
      const coarseTemplateContent = SerializationPathUtil.readFileSync(this.CoarseTemplatePath).toString()
      const coarseTemplate = this.loadTemplateFromString(coarseTemplateContent);
      this.templates.set(DeserializationMode.COARSE, coarseTemplate);

      const preciseTemplateContent = SerializationPathUtil.readFileSync(this.PreciseTemplatePath).toString()
      const preciseTemplate = this.loadTemplateFromString(preciseTemplateContent);
      this.templates.set(DeserializationMode.PRECISE, preciseTemplate);
    } catch (error) {
      throw new Error(`Failed to register template ${error instanceof Error ? error.message : String(error)}`);
    }
  }

  registerHelper(name: string, helper: Handlebars.HelperDelegate): void {
    Handlebars.registerHelper(name, helper);
  }

  loadTemplateFromString(template: string): HandlebarsTemplateDelegate {
    return Handlebars.compile(template, { noEscape: true });
  }

  private registerBuiltinHelpers(): void {
    this.registerHelper('eq', (arg1: any, arg2: any) => {
      return (arg1 === arg2)
    });

    this.registerHelper('eqPrimitiveType', (kind: string) => {
      const primitives = ['string', 'number', 'boolean', 'bigint', 'undefined', 'null'];
      return primitives.includes(kind);
    })

    this.registerHelper('eqEmptyType', (kind: string) => {
      return ['null', 'undefined'].includes(kind);
    })

    this.registerHelper('formatGenericArgs', (args: string[]) => {
      return Array.isArray(args) && args.length > 0 ? `<${args.join(', ')}>` : '';
    });

    this.registerHelper('formatPropertyName', (property: any) => {
      return property.serialName || property.name;
    });

    this.registerHelper('toLowerCase', (str: string) => {
      return str.toLowerCase();
    });

    this.registerHelper('isNumericPropertyName', (propertyName: string) => {
      return /^\d+$/.test(propertyName);
    });

    this.registerHelper('containsUndefined', (typeText: string) => {
      return typeText.includes('undefined')
    });

    // 条件：All properties are basic type + No undefined + No union type + No @Transient + No @SerialName
    this.registerHelper('canReturnDirectly', (properties: any[]) => {
      if (!Array.isArray(properties)) return false;

      return properties.every(prop => {
        // 条件4: No @Transient annotation - 如果有 @Transient 属性，不能直接返回
        if (prop.isTransient) return false;

        // 条件5: No @SerialName property - 如果有 @SerialName，不能直接返回
        if (prop.serialName && prop.serialName !== prop.name) return false;

        // 条件1: All properties are basic type（null, boolean, number, string, bigint）
        const kind = prop.genericStructure?.kind;
        const primitives = ['null', 'boolean', 'number', 'string', 'bigint'];
        if (!primitives.includes(kind)) return false;

        // 条件2: No `undefined` type property
        if (kind === 'undefined') return false;

        // 条件3: No union type property - 检查是否为联合类型
        if (prop.tsTypeText && prop.tsTypeText.includes('|')) return false;

        return true;
      });
    });

    this.registerHelper('getPropertyIndex', (property: any, properties: any[]) => {
      return properties.findIndex(p => p.name === property.name);
    });

    // 判断是否需要类型断言（主要用于枚举类型）
    this.registerHelper('needsTypeAssertion', (property: any) => {
      return property.genericStructure?.kind === 'enum';
    });
  }
}
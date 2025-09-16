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
import { InstantiationMode } from '../../../../Types';

export class HandlebarsTemplateEngine {
  private readonly templates = new Map<string, HandlebarsTemplateDelegate>();

  private readonly SingletonTemplatePath: string = SerializationPathUtil.pathResolve(__dirname, '../../../../../../template/SerializerSingletonTemplate.hbs');
  private readonly FactoryTemplatePath: string = SerializationPathUtil.pathResolve(__dirname, '../../../../../../template/SerializerFactoryTemplate.hbs');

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
      const singletonTemplateContent = SerializationPathUtil.readFileSync(this.SingletonTemplatePath).toString()
      const singletonTemplate = this.loadTemplateFromString(singletonTemplateContent);
      this.templates.set(InstantiationMode.SINGLETON, singletonTemplate);

      const factoryTemplateContent = SerializationPathUtil.readFileSync(this.FactoryTemplatePath).toString()
      const factoryTemplate = this.loadTemplateFromString(factoryTemplateContent);
      this.templates.set(InstantiationMode.FACTORY, factoryTemplate);
    } catch (error) {
      throw new Error(`Failed to register template ${error instanceof Error ? error.message : String(error)}`);
    }
  }

  registerHelper(name: string, helper: Handlebars.HelperDelegate): void {
    Handlebars.registerHelper(name, helper);
  }

  loadTemplateFromString(template: string): HandlebarsTemplateDelegate {
    return Handlebars.compile(template);
  }

  private registerBuiltinHelpers(): void {
    // ifEquals Helper - 条件判断相等
    this.registerHelper('eq', function(arg1: any, arg2: any) {
      return (arg1 === arg2)
    });

    this.registerHelper('eqPrimitiveType', function(kind: string) {
      const primitives = ['string', 'number', 'boolean', 'bigint', 'undefined', 'null'];
      return primitives.includes(kind);
    })

    this.registerHelper('eqEmptyType', function(kind: string) {
      return ['null', 'undefined'].includes(kind);
    })

    // formatGenericArgs Helper - 格式化泛型参数
    this.registerHelper('formatGenericArgs', (args: string[]) => {
      return Array.isArray(args) && args.length > 0 ? `<${args.join(', ')}>` : '';
    });

    // formatPropertyName Helper - 格式化属性名称
    this.registerHelper('formatPropertyName', function(property: any) {
      return property.serialName || property.name;
    });

    // toLowerCase Helper - 转换为小写
    this.registerHelper('toLowerCase', function(str: string) {
      return str.toLowerCase();
    });
  }
}
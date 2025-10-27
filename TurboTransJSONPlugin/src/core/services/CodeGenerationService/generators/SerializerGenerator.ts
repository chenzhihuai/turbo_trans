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
import { ImportManager } from '../shared/ImportManager';
import {
  ClassAnalysis,
  ClassDetails,
  DeserializationMode,
  GenerationContext,
  ITaskContext,
  Logger,
  PropertyAnalysis,
  PropertyGenerationInfo,
  PropertyKind,
  StringConstants,
  TypeDependency,
  TypeKind,
  TypeStructure
} from '../../..';
import { HandlebarsTemplateEngine } from '../../../template/HandlebarsTemplateEngine';
import { ConfigManager } from '../../../utils/ConfigManager';
import { ClassAnalyzer } from '../../../analyzers/ClassAnalyzer';
import { TempSerializerGenerator } from './TempSerializerGenerator';
import { TypeHandlerRegistry } from '../../../handlers';
import SerializationPathUtil from '../../../utils/SerializationPathUtil';

export class SerializerGenerator {
  private readonly importManager: ImportManager;
  private readonly templateEngine: HandlebarsTemplateEngine;
  private readonly registry = TypeHandlerRegistry.getInstance();

  constructor(importManager: ImportManager) {
    this.importManager = importManager;
    this.templateEngine = new HandlebarsTemplateEngine();
  }

  generate(sourceFile: SourceFile, result: ClassAnalysis, context: ITaskContext): GenerationContext | string {
    // 检查是否使用自定义序列化器
    if (result.decorators.serializable?.with) {
      // 使用自定义序列化器，仅生成注册语句
      return this.generateCustomSerializerRegistration(sourceFile, result);
    }

    // 1. 注册必要的导入
    this.registerImports(result);

    // 2. 使用模板引擎生成代码
    const templateContext: GenerationContext = {
      class: result,
      properties: this.propertyAnalysisToPropertyGenerationInfo(result.properties),
      serialNameConstant: this.generateSerialNameConstant(result, context)
    };
    const templateMode = result.decorators.serializable?.deserializationMode
      ? result.decorators.serializable?.deserializationMode
      : ConfigManager.getInstance().getConfig().deserializationMode;

    const generatedCode = this.templateEngine.render(templateMode, templateContext);

    // 3. 将生成的代码添加到源文件
    sourceFile.addStatements(generatedCode);

    return templateContext;
  }

  /**
   * 生成注册语句
   * @param result
   * @param context
   */
  generateRegistration(sourceFile: SourceFile, content: GenerationContext | string): void {
    // 添加到源文件
    if (typeof content === 'string') {
      sourceFile.addStatements(content);
    } else {
      const generatedCode = this.templateEngine.renderRegister(content);
      sourceFile.addStatements(generatedCode);
    }
  }

  private registerImports(result: ClassAnalysis): void {
    // 收集所有需要的内置序列化器
    const requiredBuiltinSerializers = this.getAllRequiredSerializers(result.properties);

    // 基础导入 + 动态内置序列化器导入
    this.importManager.registerCoreImports([
      'Serializer', 'SerialDescriptor', 'buildClassSerialDescriptor',
      'Encoder', 'Decoder',
      ...requiredBuiltinSerializers
    ]);

    // 注册装饰器导入
    result.ownProperties.forEach(property => {
      if (property.decorators.serialName) {
        this.importManager.registerCoreImports(['SerialName']);
      }
      if (property.decorators.isRequired) {
        this.importManager.registerCoreImports(['Required']);
      }
      if (property.decorators.isTransient) {
        this.importManager.registerCoreImports(['Transient']);
      }
    });

    const deserializationMode =
      result.decorators?.serializable?.deserializationMode ||
      ConfigManager.getInstance().getConfig().deserializationMode;

    // PreciseTemplate 需要的额外导入
    if (deserializationMode === DeserializationMode.STRICT) {
      this.importManager.registerCoreImports([
        'SerializationError', 'SerializationErrorCodes',
        'TypeUtils', 'DecodedElementIndex', 'TurboTransLogger'
      ]);
    }

    if (result.generics.isGeneric) {
      this.importManager.registerCoreImports(['BaseSerializerFactory']);
    }

    // 根据属性注册序列化器导入
    for (const property of result.properties) {
      if (property.decorators.isTransient) {
        continue;
      }

      if (property.decorators.with) {
        if (this.containsGenericType(property.type)) {
          this.importManager.registerCoreImports(['WithEntrySerializer']);
        } else {
          this.importManager.registerCoreImports(['WithEntryContextualSerializer']);
        }
      }

      // 注册属性相关的序列化器导入
      this.registerPropertyImports(property.type.dependencies);
    }

    // 注册继承类导入
    if (result.inheritance.baseClassAnalysis &&
      result.inheritance.baseClassAnalysis.sourceFilePath !== result.sourceFilePath) {
      this.importManager.registerCustomTypeImport(result.inheritance.baseClassAnalysis.sourceFilePath,
        result.inheritance.baseClassAnalysis.className);
    }
  }

  private registerPropertyImports(dependencies: TypeDependency[]): void {
    dependencies.forEach((dependency: TypeDependency) => {
      const source = dependency.source;
      if (source.type !== 'imported' && source.type !== 'local') {
        return;
      }
      if (source.type === 'imported') {
        this.importManager.registerCustomTypeImport(source.sourceFilePath!, dependency.typeName);
      }
      // 区分枚举
      if (dependency.typeKind !== TypeKind.CLASS) {
        return;
      }
      const tempClassAnalysis = ClassAnalyzer.analyzeClass((dependency.details as ClassDetails).classDecl);
      if (!tempClassAnalysis.decorators.serializable) {
        TempSerializerGenerator.getInstance().generateSerializer(tempClassAnalysis);
      }

      const serializerName = (dependency.details as ClassDetails).isGeneric ? StringConstants.SERIALIZER_FACTORY :
        StringConstants.SERIALIZER;

      // 如果这个类是泛型类，需要导入这个类的序列化器工厂
      if (tempClassAnalysis.decorators.serializable) {
        if (source.type === 'imported') {
          this.importManager.registerCustomTypeImport(source.sourceFilePath!, `${dependency.typeName}${serializerName}`);
        }
      } else {
        // 从 tempSerializer 目录（index.ets）导入
        this.importManager.registerTempSerializerImport(`${dependency.typeName}${serializerName}`);
      }
    });
  }

  private generateCustomSerializerRegistration(sourceFile: SourceFile, result: ClassAnalysis): string {
    this.importManager.registerJsonImports(['registerAutoGeneratedSerializerEntry']);

    const customSerializer = result.decorators.serializable!.with;
    const registrationCode = `registerAutoGeneratedSerializerEntry(${result.className}, ${customSerializer});`;

    return registrationCode;

  }

  private getAllRequiredSerializers(properties: PropertyAnalysis[]): string[] {
    const requiredSerializers = new Set<string>();

    properties.forEach(property => {
      // 递归检查所有属性中需要的序列化器
      const nestedSerializers = this.analyzeNestedSerializers(property.type);
      nestedSerializers.forEach(serializer => requiredSerializers.add(serializer));
    });

    return Array.from(requiredSerializers);
  }

  private analyzeNestedSerializers(structure: TypeStructure): string[] {
    const requiredSerializers = new Set<string>();

    // 递归分析函数
    const analyzeType = (type: TypeStructure): void => {
      // 容错机制：跳过 UNKNOWN 类型
      if (type.kind === PropertyKind.UNKNOWN) {
        return;
      }

      if (type.kind === PropertyKind.GENERIC || type.kind === PropertyKind.OBJECT) {
        return; // 跳过类和泛型，这俩没有内置序列化器
      }
      // 获取当前类型的序列化器名称
      const handler = this.registry.getHandlerForKind(type.kind);
      const metadata = handler.getSerializerMetadata(type);
      requiredSerializers.add(metadata.name);

      // 递归分析泛型参数
      if (type.args && type.args.length > 0) {
        type.args.forEach(arg => analyzeType(arg));
      }

      // 递归分析联合类型成员
      if (type.unionDetails && type.unionDetails.length > 0) {
        type.unionDetails.forEach(member => analyzeType(member));
      }
    };

    // 开始递归分析
    analyzeType(structure);
    return Array.from(requiredSerializers);
  }

  private containsGenericType(structure: TypeStructure): boolean {
    // 检查当前节点是否为泛型
    if (structure.kind === PropertyKind.GENERIC) {
      return true;
    }

    // 递归检查泛型参数（如 Array<T>, Map<K,V>）
    if (structure.args) {
      return structure.args.some(arg => this.containsGenericType(arg));
    }

    // 递归检查联合类型的成员（如 T | string | number）
    if (structure.unionDetails) {
      return structure.unionDetails.some(member => this.containsGenericType(member));
    }

    return false;
  }

  private propertyAnalysisToPropertyGenerationInfo(properties: PropertyAnalysis[]): PropertyGenerationInfo[] {
    return properties.filter((prop) => {
      // 排除@Transient的属性
      if (prop.decorators.isTransient) {
        return false;
      }
      // 容错机制：排除 UNKNOWN 类型（双保险，理论上分析阶段已强制要求有 @Transient）
      if (prop.type.kind === PropertyKind.UNKNOWN) {
        Logger.warn(`属性 ${prop.name} 类型为 UNKNOWN，已自动跳过序列化生成`);
        return false;
      }
      return true;
    }).map((prop) => {
      const handler = this.registry.getHandlerForKind(prop.type.kind);
      // ✅ 传递with参数给Handler，让Handler处理自定义序列化器
      const serializer = handler.getSerializerMetadata(prop.type, prop.decorators.with);
      return { analysis: prop, serializer };
    });
  };

  private generateSerialNameConstant(result: ClassAnalysis, context: ITaskContext): string {
    const relativePath = context.calculateSourceRootToModuleRoot(result.sourceFilePath);
    const serialName = SerializationPathUtil.join(context.getPackageName(), relativePath, result.className + '.class')
      .replaceAll(SerializationPathUtil.sep, '/');
    return result.decorators.serialName || serialName;
  }
}
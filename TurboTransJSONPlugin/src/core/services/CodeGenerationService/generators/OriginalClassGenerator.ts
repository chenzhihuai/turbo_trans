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

import { ClassDeclaration, SourceFile } from 'ts-morph';
import { ClassAnalysis, PropertyAnalysis, Logger, PropertyKind } from '../../..';
import { ImportManager } from '../shared/ImportManager';
import SerializationPathUtil from '../../../utils/SerializationPathUtil';
import { ConversionDirection } from '../../../handlers/ITypeHandler';
import { TypeHandlerRegistry } from '../../../handlers';
import { MergedSendableClassGenerator } from './MergedSendableClassGenerator';
import { CustomError, ErrorCodes } from '../../../utils/CustomError';
import { TsMorphUtil } from '../../../utils/TsMorphUtil';

export class OriginalClassGenerator {
  private readonly importManager: ImportManager;
  private readonly mergedSendableGenerator: MergedSendableClassGenerator;

  constructor(importManager: ImportManager) {
    this.importManager = importManager;
    this.mergedSendableGenerator = new MergedSendableClassGenerator();
  }

  generate(outputSourceFile: SourceFile, originalSourceFile: SourceFile, results: ClassAnalysis[]): void {
    this.registerImports();

    // 1. 获取原始源文件的完整内容并移除原始import语句
    const contentWithoutImports = this.copySourceFileContentWithoutImports(originalSourceFile);

    // 2. 创建临时源文件进行AST操作
    const tempSourceFile = TsMorphUtil.getProject().createSourceFile('temp.ts', contentWithoutImports, {
      overwrite: true
    });

    for (const result of results) {
      const className = result.className;
      // 3. 找到目标类
      const targetClass = tempSourceFile.getClassOrThrow(className);

      if (result.generics.isGeneric) {
        this.importManager.registerCoreImports(['Serializer']);
      }

      if (result.canMerge && result.decorators.serializable?.generateSendable) {
        this.importManager.registerArkTSImports(['lang']);
        this.mergedSendableGenerator.generate(targetClass, result);
      } else {
        this.addITSerializableInterface(targetClass);
        this.addStaticSerialName(targetClass, result);
        this.generateSerializeInternalMethod(targetClass, result);  // 新增: 生成静态序列化方法
        this.generateConvertToSendableMethod(targetClass, result);
        this.generateToJsonMethod(targetClass, result);
      }
    }

    // 8. 将修改后的内容写入目标文件
    outputSourceFile.addStatements(tempSourceFile.getFullText());
  }

  private copySourceFileContentWithoutImports(originalSourceFile: SourceFile): string {
    const originalFilePath = originalSourceFile.getFilePath();
    const originalDir = SerializationPathUtil.dirname(originalFilePath);

    // 创建临时源文件用于AST操作
    const tempSourceFile = TsMorphUtil.getProject().createSourceFile(
      'temp-original.ts',
      originalSourceFile.getFullText(),
      {
        overwrite: true
      }
    );

    // 移除所有import声明
    const importDeclarations = tempSourceFile.getImportDeclarations();
    importDeclarations.forEach((importDecl) => {
      const specifier = importDecl.getModuleSpecifierValue();
      const names = importDecl.getNamedImports().map((names) => names.getName());
      const defaultImport = importDecl.getDefaultImport();

      const importOriginAbs = SerializationPathUtil.pathResolve(originalDir, specifier);
      if (SerializationPathUtil.exist(importOriginAbs + '.ets')) {
        // 路径存在，使用模块化路径计算
        const importOriginAbsWithExt = importOriginAbs + '.ets';
        names.forEach((name) => {
          this.importManager.registerCustomTypeImport(importOriginAbsWithExt, name);
        });
        if (defaultImport) {
          this.importManager.registerDefaultImport(importOriginAbsWithExt, defaultImport.getText());
        }
      } else {
        // 不存在该路径，说明可能为包名，暂时不动
        names.forEach((name) => {
          this.importManager.registerCustomImport(specifier, name);
        });
        if (defaultImport) {
          this.importManager.registerDefaultImport(specifier, defaultImport.getText());
        }
      }
      // 先删除源文件导入，统一注册到importManger中处理
      importDecl.remove();
    });

    const contentWithoutImports = tempSourceFile.getFullText();

    if (!contentWithoutImports || contentWithoutImports.trim().length === 0) {
      throw new CustomError(`Source file content is empty for ${originalFilePath}`, ErrorCodes.INVALID_FILE_CONTENT);
    }

    Logger.debug(`成功拷贝 ${originalFilePath} 文件内容并替换import语句`);
    return contentWithoutImports;
  }

  private addITSerializableInterface(classDecl: ClassDeclaration): void {
    // 检查是否已经实现了接口
    const existingImplements = classDecl.getImplements().map((impl) => impl.getText());
    if (existingImplements.some((impl) => impl.includes('ITSerializable'))) {
      Logger.warn(`类 ${classDecl.getName()} 已经实现了ITSerializable接口, 跳过接口添加`);
      return;
    }

    // 添加接口实现
    classDecl.addImplements('ITSerializable');
    Logger.debug(`为类 ${classDecl.getName()} 添加ITSerializable接口实现`);
  }

  private addStaticSerialName(classDecl: ClassDeclaration, result: ClassAnalysis): void {
    // 添加静态属性
    classDecl.addProperty({
      name: 'SERIAL_NAME',
      type: 'string',
      initializer: `${result.className}_SERIAL_NAME`,
      isStatic: true,
      isReadonly: true,
    });
    Logger.debug(`为类 ${classDecl.getName()} 添加静态属性 serialName`);
  }

  private generateConvertToSendableMethod(classDecl: ClassDeclaration, result: ClassAnalysis): void {
    // 检查是否已存在该方法
    if (classDecl.getMethod('toSendable')) {
      Logger.warn(`类 ${result.className} 已存在toSendable方法，跳过生成`);
      return;
    }

    const isSendable = result.decorators.serializable?.generateSendable;

    if (!isSendable) {
      // 如果不需要生成Sendable类，返回undefined
      classDecl.addMethod({
        name: 'toSendable',
        returnType: 'undefined',
        statements: ['return undefined']
      });
      return;
    }

    let returnType = `Sendable${result.className}`;
    if (result.generics.parameters.length > 0) {
      returnType += `<${result.generics.parameters.join(', ')}>`;
    }
    // 生成方法体
    const methodBody = this.generateConvertToSendableMethodBody(result, returnType);
    classDecl.addMethod({
      name: 'toSendable',
      returnType: returnType,
      statements: [methodBody]
    });
  }

  private generateToJsonMethod(classDecl: ClassDeclaration, result: ClassAnalysis): void {
    // 检查是否已存在该方法
    if (classDecl.getMethod('toJson')) {
      Logger.warn(`类 ${result.className} 已存在toJson方法，跳过生成`);
      return;
    }

    const methodBody = 'return TJSON.toString(this, typeKey)';

    classDecl.addMethod({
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

  private registerImports(): void {
    this.importManager.registerJsonImports(['ITSerializable', 'TJSON']);

    this.importManager.registerCoreImports(['TypeKey', 'Serializable', 'Encoder', 'SerialDescriptor']);
  }

  // ============= toSendable方法生成 =============

  private generateConvertToSendableMethodBody(classAnalysis: ClassAnalysis, returnType: string): string {
    const constructorProps: PropertyAnalysis[] = [];
    // 遍历 constructorParams 按顺序处理
    classAnalysis.constructorParams.forEach((cp) => {
      // 查找 classAnalysis.properties 中是否存在该属性
      const matchingProperty = classAnalysis.properties.find((p) => p.name === cp.name);

      // 如果找到匹配的属性，按顺序添加到 constructorProps
      if (matchingProperty) {
        constructorProps.push({
          ...matchingProperty,
          type: {
            ...matchingProperty.type,
            // 使用 constructorParam 中的 isOptional
            isOptional: cp.isOptional,
          }
        });
      }
    });

    const assignmentProps = classAnalysis.properties.filter((p) => {
      return classAnalysis.constructorParams.every((cp) => cp.name !== p.name);
    });
    const statements: string[] = [];

    // 生成构造函数调用
    const constructorCall = this.generateConstructorCall(constructorProps, returnType);
    statements.push(`const sendable = ${constructorCall};`);

    // 生成属性赋值语句
    if (assignmentProps.length > 0) {
      statements.push('');
      statements.push('// 非构造函数属性赋值');
      assignmentProps.forEach((prop) => {
        const assignment = this.generatePropertyAssignment(prop);
        statements.push(`sendable.${prop.name} = ${assignment};`);
      });
    }

    statements.push('');
    statements.push('return sendable;');

    return statements.join('\n');
  }

  private generateConstructorCall(constructorProps: PropertyAnalysis[], returnType: string): string {
    if (constructorProps.length === 0) {
      return `new ${returnType}()`;
    }

    const args = constructorProps.map(prop => {
      return this.generatePropertyConversion(prop, 'this.');
    }).join(', ');

    return `new ${returnType}(${args})`;
  }

  private generatePropertyAssignment(prop: PropertyAnalysis): string {
    return this.generatePropertyConversion(prop, 'this.');
  }

  private generatePropertyConversion(prop: PropertyAnalysis, prefix: string): string {
    const sourceValue = `${prefix}${prop.name}`;
    if (prop.type.kind === PropertyKind.UNKNOWN) {
      // UNKNOWN只接跳过
      return sourceValue;
    }
    const registry = TypeHandlerRegistry.getInstance();
    const handler = registry.getHandlerForKind(prop.type.kind);

    // TO_SENDABLE: 普通对象 -> Sendable对象
    return handler.generatePropertyConversion(prop.type, sourceValue, ConversionDirection.TO_SENDABLE);
  }

  // ============= serializeInternal静态方法生成 =============

  /**
   * 生成静态序列化方法 serializeInternal
   * 该方法用于访问私有成员进行序列化
   */
  private generateSerializeInternalMethod(classDecl: ClassDeclaration, result: ClassAnalysis): void {
    // 检查是否已存在该方法
    if (classDecl.getMethod('serializeInternal')) {
      Logger.warn(`类 ${result.className} 已存在serializeInternal方法，跳过生成`);
      return;
    }

    // 构建方法参数
    // ✅ 修复: self 参数使用 ESObject 类型而不是具体类类型
    // 原因: 当子类具体化父类泛型时，TypeScript 会检查静态方法签名的协变性
    // self: CrudRepository<T> 不能赋值给 self: Repository<T, ID>
    // 使用 ESObject 可以避免这个类型兼容性问题
    //
    // ✅ 修复: 使用可变参数 ...serializers 统一所有类的签名
    // 原因: 子类可能有不同数量的泛型参数（如 PagedResult<T,M> extends Result<Array<T>>）
    // 使用可变参数可以避免参数数量不匹配的问题
    const parameters: any[] = [
      { name: 'encoder', type: 'Encoder' },
      { name: 'descriptor', type: 'SerialDescriptor' },
      { name: 'self', type: 'ESObject' },
      { name: 'serializers', type: 'Serializer<ESObject>[]', isRestParameter: true }
    ];

    // 生成方法体
    const methodBody = this.generateSerializeInternalMethodBody(result);

    // 添加静态方法
    classDecl.addMethod({
      name: 'serializeInternal',
      isStatic: true,
      typeParameters: result.generics.isGeneric
        ? result.generics.parameters.map(p => ({ name: p }))
        : undefined,
      parameters: parameters,
      returnType: 'ESObject',
      statements: [methodBody]
    });

    Logger.debug(`为类 ${result.className} 添加静态方法 serializeInternal`);
  }

  /**
   * 生成 serializeInternal 方法体
   */
  private generateSerializeInternalMethodBody(result: ClassAnalysis): string {
    const statements: string[] = [];

    // ✅ 如果是泛型类，从 rest 参数中解构序列化器
    if (result.generics.isGeneric && result.generics.parameters.length > 0) {
      statements.push('// 从可变参数中提取泛型序列化器');
      result.generics.parameters.forEach((param, index) => {
        const paramLowerCase = param.toLowerCase() ;
        statements.push(`const ${paramLowerCase}Serializer = serializers[${index}] as Serializer<${param}>;`);
      });
      statements.push('');
    }

    statements.push('const keys = descriptor.elementNames;');

    // ✅ 修复: 如果有继承，使用父类返回的对象；否则创建新对象
    if (result.inheritance.isInherited && result.inheritance.baseClassAnalysis) {
      const parentCallStatement = this.generateParentSerializeInternalCall(result);
      if (parentCallStatement) {
        statements.push('// 调用父类的 serializeInternal，复用父类返回的对象');
        statements.push(`const result: ESObject = ${parentCallStatement}`);
        statements.push('');
      } else {
        statements.push('const result: ESObject = encoder.newObject();');
        statements.push('');
      }
    } else {
      statements.push('const result: ESObject = encoder.newObject();');
      statements.push('');
    }

    // 计算父类属性数量 (用于索引偏移)
    const parentPropsCount = result.inheritance.isInherited
      ? result.inheritedProperties.length + result.overriddenProperties.length
      : 0;

    // 只序列化子类自己的属性 (避免重复序列化父类属性)
    const propertiesToSerialize = result.inheritance.isInherited
      ? result.ownProperties
      : result.properties;

    // 遍历需要序列化的属性
    propertiesToSerialize.forEach((prop, ownIndex) => {
      if (prop.decorators?.isTransient) {
        return; // 跳过 @Transient 属性
      }

      // 计算全局索引 (父类属性数量 + 子类属性索引)
      const globalIndex = parentPropsCount + ownIndex;
      const statement = this.generateEncoderStatement(prop, globalIndex);
      statements.push(statement);
    });

    statements.push('');
    statements.push('return result;');

    return statements.join('\n');
  }

  /**
   * 生成单个属性的编码语句
   */
  private generateEncoderStatement(prop: PropertyAnalysis, index: number): string {
    const registry = TypeHandlerRegistry.getInstance();
    const handler = registry.getHandlerForKind(prop.type.kind);
    const metadata = handler.getSerializerMetadata(prop.type, prop.decorators?.with);

    // 基础类型: 直接编码
    if (this.isPrimitiveType(prop.type.kind) && !prop.decorators?.with) {
      return `encoder.${metadata.encodeMethod}(result, keys[${index}], self.${prop.name});`;
    }

    // 复杂类型: 使用序列化器
    let serializerExpr: string;

    if (prop.type.kind === PropertyKind.GENERIC) {
      // 泛型参数: 使用泛型参数对应的序列化器
      // 例如: 属性类型是 T, 则使用 tSerializer
      const genericParamName = prop.type.sourceText; // 泛型参数名,如 "T"
      const paramLowerCase = genericParamName.toLowerCase() + genericParamName.slice(1);
      serializerExpr = `${paramLowerCase}Serializer`;
    } else {
      // 其他复杂类型: 内联实例化序列化器
      serializerExpr = registry.generateInstantiation(prop.type);
    }

    return `encoder.encodeSerializableElement(result, keys[${index}], ${serializerExpr}, self.${prop.name});`;
  }

  /**
   * 判断是否为基础类型
   */
  private isPrimitiveType(kind: PropertyKind): boolean {
    return [
      PropertyKind.STRING,
      PropertyKind.NUMBER,
      PropertyKind.BOOLEAN,
      PropertyKind.BIGINT,
      PropertyKind.NULL,
      PropertyKind.UNDEFINED
    ].includes(kind);
  }

  /**
   * 生成父类 serializeInternal 调用表达式
   * 返回一个表达式字符串（不带分号），可以直接赋值给变量
   */
  private generateParentSerializeInternalCall(result: ClassAnalysis): string | null {
    const parentClass = result.inheritance.baseClassAnalysis;
    if (!parentClass || !('className' in parentClass)) {
      return null;
    }

    const parentClassName = parentClass.className;
    const parentGenericArgs = result.inheritance.genericTypeArguments || [];

    // 构建父类泛型参数字符串
    let parentGenericStr = '';
    if (parentClass.generics.isGeneric && parentGenericArgs.length > 0) {
      const genericTypes = parentGenericArgs.map(typeNode => {
        // 解析 TypeNode 为 TypeStructure
        const typeStructure = TypeHandlerRegistry.getInstance().parseType(typeNode, {
          genericParams: result.generics.parameters,
          depth: 0
        });
        return typeStructure.sourceText;
      });
      parentGenericStr = `<${genericTypes.join(', ')}>`;
    }

    // 构建父类序列化器参数列表
    const serializerArgs: string[] = [];

    if (parentGenericArgs.length > 0) {
      parentGenericArgs.forEach(typeNode => {
        // 解析父类泛型参数
        const typeStructure = TypeHandlerRegistry.getInstance().parseType(typeNode, {
          genericParams: result.generics.parameters,
          depth: 0
        });

        let serializerExpr: string;

        if (typeStructure.kind === PropertyKind.GENERIC) {
          // 是当前类的泛型参数，使用参数序列化器
          const genericParamName = typeStructure.sourceText;
          const paramLowerCase = genericParamName.toLowerCase();
          serializerExpr = `${paramLowerCase}Serializer`;
        } else {
          // 具体类型，生成内联序列化器
          const registry = TypeHandlerRegistry.getInstance();
          serializerExpr = registry.generateInstantiation(typeStructure);
        }

        serializerArgs.push(serializerExpr);
      });
    }

    // 构建调用表达式（不带分号）
    const args = [
      'encoder',
      'descriptor',
      'self',
      ...serializerArgs
    ].join(', ');

    return `${parentClassName}.serializeInternal${parentGenericStr}(${args})`;
  }
}

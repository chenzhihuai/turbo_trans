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

import { TypeHandlerRegistry, PriorityItem } from './TypeHandlerRegistry';
import { ITypeParser } from './ITypeHandler';
import { createPropertyQuestionTokenParser } from './parser/PropertyQuestionTokenParser';
import { createUnionTypeParser } from './parser/UnionTypeParser';
import { createUnionTypeGenerator } from './generator/UnionTypeGenerator';
import { createParenthesizedTypeParser } from './parser/ParenthesizedTypeParser';
import { createDateTypeGenerator } from './generator/DateTypeGenerator';
import { createDateTypeParser } from './parser/DateTypeParser';
import { createDecimalTypeParser } from './parser/DecimalTypeParser';
import { createDecimalTypeGenerator } from './generator/DecimalTypeGenerator';
import { createPrimitiveLiteralTypeParser } from './parser/PrimitiveLiteralTypeParser';
import { createTupleTypeParser } from './parser/TupleTypeParser';
import { createTupleTypeGenerator } from './generator/TupleTypeGenerator';
import { createEnumTypeParser } from './parser/EnumTypeParser';
import { createEnumTypeGenerator } from './generator/EnumTypeGenerator';
import { createGenericContainerParsers } from './parser/GenericContainerTypeParser';
import { createGenericContainerGenerators } from './generator/GenericContainerTypeGenerator';
import { createPrimitiveTypeParsers } from './parser/PrimitiveTypeParser';
import { createPrimitiveTypeGenerators } from './generator/PrimitiveGeneratorHandler';
import { createGenericParameterParser } from './parser/GenericParameterParser';
import { createGenericParameterGenerator } from './generator/GenericParameterGenerator';
import { createCustomClassTypeParser } from './parser/CustomClassTypeParser';
import { createObjectTypeGenerator } from './generator/ObjectTypeGenerator';
import { createCustomSerializerEntryGenerator } from './generator/CustomSerializerEntryGenerator';
import { createSerializableWithParser } from './parser/SerializableWithParser';
import { createSerializableWithLenientFallbackParser } from './parser/SerializableWithLenientFallbackParser';
import { createSerializableWithLenientFallbackGenerator } from './generator/SerializableWithLenientFallbackGenerator';
import { createUnknownTypeParser } from './parser/UnknownTypeParser';

/**
 * 初始化类型处理器注册表
 * 注册所有内置的类型处理器
 */
export function initializeTypeHandlers(): TypeHandlerRegistry {
  const registry = TypeHandlerRegistry.getInstance();
  registerParsers(registry);
  registerGenerators(registry);
  return registry;
}

function registerParsers(registry: TypeHandlerRegistry): void {

  // 注册 `@Serializable.with` 选项解析器
  registry.registerParser({ item: createSerializableWithParser(), priority: 110 });

  // 注册属性问号解析器
  registry.registerParser({ item: createPropertyQuestionTokenParser(), priority: 100 });

  // 注册小括号包裹的类型的解析器
  registry.registerParser({ item: createParenthesizedTypeParser(), priority: 99 });

  // 注册联合类型解析器
  registry.registerParser({ item: createUnionTypeParser(), priority: 98 });

  // 注册泛型容器解析器
  registry.registerAllParsers(createGenericContainerParsers().map<PriorityItem<ITypeParser>>(parser => {
    return { item: parser, priority: 95 };
  }));

  // 注册元组解析器
  registry.registerParser({ item: createTupleTypeParser(), priority: 90 });

  // 注册泛型参数解析器
  registry.registerParser({ item: createGenericParameterParser(), priority: 85 });

  // 注册枚举类型解析器
  registry.registerParser({ item: createEnumTypeParser(), priority: 80 });

  // 注册日期类型解析器
  registry.registerParser({ item: createDateTypeParser(), priority: 75 });

  // 注册 Decimal 类型解析器
  registry.registerParser({ item: createDecimalTypeParser(), priority: 70 });

  // 注册原始类型解析器
  registry.registerAllParsers(createPrimitiveTypeParsers().map<PriorityItem<ITypeParser>>(parser => {
    return { item: parser, priority: 65 };
  }));

  // 注册自定义类解析器
  registry.registerParser({ item: createCustomClassTypeParser(), priority: 5 });

  // 注册 `@Serializable.with` 选项宽容模式回降解析器
  registry.registerParser({ item: createSerializableWithLenientFallbackParser(), priority: 4 });

  // 注册原始类型字面量类型解析器
  registry.registerParser({ item: createPrimitiveLiteralTypeParser(), priority: 3 });

  // 注册未知类型解析器
  registry.registerParser({ item: createUnknownTypeParser(), priority: 1 });
}

function registerGenerators(registry: TypeHandlerRegistry): void {
  registry.registerAllGenerators(createPrimitiveTypeGenerators());
  registry.registerGenerator(createObjectTypeGenerator());
  registry.registerGenerator(createGenericParameterGenerator());
  registry.registerGenerator(createUnionTypeGenerator());
  registry.registerAllGenerators(createGenericContainerGenerators());
  registry.registerGenerator(createEnumTypeGenerator());
  registry.registerGenerator(createTupleTypeGenerator());
  registry.registerGenerator(createDateTypeGenerator());
  registry.registerGenerator(createDecimalTypeGenerator());
  registry.registerGenerator(createCustomSerializerEntryGenerator());
  registry.registerGenerator(createSerializableWithLenientFallbackGenerator());
}
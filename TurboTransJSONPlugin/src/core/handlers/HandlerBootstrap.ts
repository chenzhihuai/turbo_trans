import { TypeHandlerRegistry } from './TypeHandlerRegistry';
import { createPrimitiveHandlers } from './PrimitiveHandler';
import { createGenericContainerHandlers } from './GenericContainerHandler';
import { createUnionTypeHandlers } from './UnionTypeHandler';
import { createEnumHandler } from './EnumHandler';
import { createGenericHandler } from './GenericHandler';
import { createCustomClassHandler } from './CustomClassHandler';

/**
 * 初始化类型处理器注册表
 * 注册所有内置的类型处理器
 */
export function initializeTypeHandlers(): TypeHandlerRegistry {
  const registry = TypeHandlerRegistry.getInstance();

  // 1. 注册基础类型处理器（6个Handler）
  registry.registerAll(createPrimitiveHandlers());

  // 2. 注册泛型容器处理器（7个Handler）
  registry.registerAll(createGenericContainerHandlers());

  // 3. 注册联合类型处理器（3个Handler）
  registry.registerAll(createUnionTypeHandlers());

  // 4. 注册枚举类型处理器（1个Handler）
  registry.register(createEnumHandler());

  // 5. 注册泛型参数处理器（1个Handler，优先级95，高于CustomClass）
  registry.register(createGenericHandler());

  // 6. 注册自定义类处理器（1个Handler，fallback，优先级最低）
  registry.register(createCustomClassHandler());

  return registry;
}
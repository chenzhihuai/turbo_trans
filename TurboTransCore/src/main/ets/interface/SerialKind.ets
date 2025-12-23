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

/**
 * @brief Represents the classification of a serializable type.
 *
 * This interface serves as a base for categorizing different types of serializable data,
 * providing a name identifier for each type category.
 */
export interface SerialKind {
  /**
   * The name identifying this type kind (e.g., "boolean", "Enum", "Array").
   */
  readonly name: string;
}

/**
 * @brief Contains special type kinds that don't fit into primitive or structure classifications.
 */
export namespace SerialKind {
  /**
   * @brief Represents enum types in serialization.
   */
  export class EnumKind implements SerialKind {
    /**
     * The singleton instance of EnumKind.
     */
    public static readonly INSTANCE = new EnumKind();
    /**
     * The name identifier for enum types.
     */
    public readonly name = 'Enum';

    private constructor() {
    }
  }

  /**
   * Singleton instance representing enum types kind.
   */
  export const ENUM: EnumKind = EnumKind.INSTANCE;

  /**
   * @brief Represents contextual types that depend on specific contexts.
   */
  export class ContextualKind implements SerialKind {
    /**
     * The singleton instance of ContextualKind.
     */
    public static readonly INSTANCE = new ContextualKind();
    /**
     * The name identifier for contextual types.
     */
    public readonly name = 'Contextual';

    private constructor() {
    }
  }

  /**
   * Singleton instance representing contextual types kind.
   */
  export const CONTEXTUAL: ContextualKind = ContextualKind.INSTANCE;

  /**
   * @brief Represents polymorphic types, used in polymorphic serialization and deserialization.
   */
  export class PolymorphicKind implements SerialKind {
    /**
     * The singleton instance of PolymorphicKind.
     */
    public static readonly INSTANCE = new PolymorphicKind();
    /**
     * The name identifier for polymorphic types.
     */
    public readonly name = 'Polymorphic';

    private constructor() {
    }
  }

  /**
   * Singleton instance representing polymorphic types kind.
   */
  export const POLYMORPHIC: PolymorphicKind = PolymorphicKind.INSTANCE;

  /**
   * @brief Represents union types, used in union type serialization and deserialization.
   */
  export class UnionTypeKind implements SerialKind {
    /**
     * The singleton instance of UnionTypeKind.
     * */
    public static readonly INSTANCE = new UnionTypeKind();
    /**
     * The name identifier for union types.
     * */
    public readonly name = 'UnionType';

    private constructor() {
    }
  }

  /**
   * Singleton instance representing union types kind.
   */
  export const UNION_TYPE: UnionTypeKind = UnionTypeKind.INSTANCE;
}

/**
 * @brief Base class for primitive type kinds.
 */
export abstract class PrimitiveKind implements SerialKind {
  /** @inheritDoc */
  abstract readonly name: string;
}

/**
 * @brief Contains specific primitive type kinds.
 */
export namespace PrimitiveKind {
  /**
   * @brief Represents the `undefined` type.
   */
  export class UndefinedKind extends PrimitiveKind {
    /**
     * The singleton instance of UndefinedKind.
     */
    public static readonly INSTANCE = new UndefinedKind();
    /**
     * The name identifier for `undefined` type.
     */
    public readonly name = 'undefined';

    private constructor() {
      super();
    }
  }

  /**
   * @brief Singleton instance representing the `undefined` type kind.
   */
  export const UNDEFINED: UndefinedKind = UndefinedKind.INSTANCE;

  /**
   * @brief Represents the `null` type.
   */
  export class NullKind extends PrimitiveKind {
    /**
     * The singleton instance of NullKind.
     */
    public static readonly INSTANCE = new NullKind();
    /**
     * The name identifier for `null` type.
     */
    public readonly name = 'null';

    private constructor() {
      super();
    }
  }

  /**
   * Singleton instance representing the `null` type kind.
   */
  export const NULL: NullKind = NullKind.INSTANCE;

  /**
   * @brief Represents the `boolean` type.
   */
  export class BooleanKind extends PrimitiveKind {
    /**
     * The singleton instance of BooleanKind.
     */
    public static readonly INSTANCE = new BooleanKind();
    /**
     * The name identifier for `boolean` type.
     * */
    public readonly name = 'boolean';

    private constructor() {
      super();
    }
  }

  /**
   * Singleton instance representing the `boolean` type kind.
   * */
  export const BOOLEAN: BooleanKind = BooleanKind.INSTANCE;

  /**
   * Represents the `number` type.
   */
  export class NumberKind extends PrimitiveKind {
    /**
     * The singleton instance of NumberKind.
     */
    public static readonly INSTANCE = new NumberKind();
    /**
     * The name identifier for `number` type.
     * */
    public readonly name = 'number';

    private constructor() {
      super();
    }
  }

  /**
   * Singleton instance representing the `number` type kind.
   */
  export const NUMBER: NumberKind = NumberKind.INSTANCE;

  /**
   * @brief Represents the `string` type.
   */
  export class StringKind extends PrimitiveKind {
    /**
     * The singleton instance of StringKind.
     */
    public static readonly INSTANCE = new StringKind();
    /**
     * The name identifier for `string` type.
     */
    public readonly name = 'string';

    private constructor() {
      super();
    }
  }

  /**
   * Singleton instance representing the `string` type kind.
   */
  export const STRING: StringKind = StringKind.INSTANCE;

  /**
   * @brief Represents the `bigint` type.
   */
  export class BigintKind extends PrimitiveKind {
    /**
     * The singleton instance of BigintKind.
     */
    public static readonly INSTANCE = new BigintKind();
    /**
     * The name identifier for `bigint` type.
     */
    public readonly name = 'bigint';

    private constructor() {
      super();
    }
  }

  /**
   * Singleton instance representing the `bigint` type kind.
   */
  export const BIGINT: BigintKind = BigintKind.INSTANCE;

  /**
   * Checks if a given SerialKind is a primitive type kind.
   * @param { SerialKind } kind - The kind to check.
   * @returns { boolean } `true` if the kind is a primitive type kind, `false` otherwise.
   */
  export function isPrimitiveKind(kind: SerialKind): boolean {
    return kind === UNDEFINED || kind === NULL || kind === BOOLEAN || kind === NUMBER || kind === STRING ||
      kind === BIGINT;
  }
}

/**
 * @brief Base class for structured data type kinds.
 */
export abstract class StructureKind implements SerialKind {
  /** @inheritDoc */
  abstract readonly name: string;
}

/**
 * @brief Contains specific structured type kinds.
 */
export namespace StructureKind {
  /**
   * @brief Represents class/object types.
   */
  export class ClassKind extends StructureKind {
    /**
     * The singleton instance of ClassKind.
     */
    public static readonly INSTANCE = new ClassKind();
    /**
     * The name identifier for class/object types.
     */
    public readonly name = 'Class';

    private constructor() {
      super();
    }
  }

  /**
   * Singleton instance representing class/object types kind.
   */
  export const CLASS: ClassKind = ClassKind.INSTANCE;

  /**
   * @brief Represents array types.
   */
  export class ArrayKind extends StructureKind {
    /**
     * The singleton instance of ArrayKind.
     */
    public static readonly INSTANCE = new ArrayKind();
    /**
     * The name identifier for array types.
     */
    public readonly name = 'Array';

    private constructor() {
      super();
    }
  }

  /**
   * Singleton instance representing array types kind.
   */
  export const ARRAY: ArrayKind = ArrayKind.INSTANCE;

  /**
   * @brief Represents map types.
   */
  export class MapKind extends StructureKind {
    /**
     * The singleton instance of MapKind.
     */
    public static readonly INSTANCE = new MapKind();
    /**
     * The name identifier for map types.
     */
    public readonly name = 'Map';

    private constructor() {
      super();
    }
  }

  /**
   * Singleton instance representing map types kind.
   */
  export const MAP: MapKind = MapKind.INSTANCE;

  /**
   * Checks if a given SerialKind is a structured type.
   * @param { SerialKind } kind - The kind to check.
   * @returns { boolean } `true` if the kind is a structured type kind, `false` otherwise.
   */
  export function isStructureKind(kind: SerialKind): boolean {
    return kind instanceof StructureKind;
  }
}
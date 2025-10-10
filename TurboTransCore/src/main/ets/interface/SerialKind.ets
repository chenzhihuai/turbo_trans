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
 * todo by 叶宁 补充该文件的注释
 */
export interface SerialKind {
  readonly name: string;
}

export namespace SerialKind {
  export class EnumKind implements SerialKind {
    static readonly INSTANCE = new EnumKind();
    readonly name = 'Enum';

    private constructor() {

    }
  }

  export const ENUM: EnumKind = EnumKind.INSTANCE;

  export class ContextualKind implements SerialKind {
    static readonly INSTANCE = new ContextualKind();
    readonly name = 'Contextual';

    private constructor() {

    }
  }

  export const CONTEXTUAL: ContextualKind = ContextualKind.INSTANCE;

  export class PolymorphicKind implements SerialKind {
    static readonly INSTANCE = new PolymorphicKind();
    readonly name = 'Polymorphic';

    private constructor() {
    }
  }

  export const POLYMORPHIC: PolymorphicKind = PolymorphicKind.INSTANCE;

  export class UnionTypeKind implements SerialKind {
    static readonly INSTANCE = new UnionTypeKind();
    readonly name = 'UnionType';

    private constructor() {
    }
  }

  export const UNION_TYPE: UnionTypeKind = UnionTypeKind.INSTANCE;
}

export abstract class PrimitiveKind implements SerialKind {
  abstract readonly name: string;
}

export namespace PrimitiveKind {

  export class UndefinedKind extends PrimitiveKind {
    static readonly INSTANCE = new UndefinedKind();
    readonly name = 'undefined';

    private constructor() {
      super();
    }
  }

  export const UNDEFINED: UndefinedKind = UndefinedKind.INSTANCE;

  export class NullKind extends PrimitiveKind {
    static readonly INSTANCE = new NullKind();
    readonly name = 'null';

    private constructor() {
      super();
    }
  }

  export const NULL: NullKind = NullKind.INSTANCE;

  export class BooleanKind extends PrimitiveKind {
    static readonly INSTANCE = new BooleanKind();
    readonly name = 'boolean';

    private constructor() {
      super();
    }
  }

  export const BOOLEAN: BooleanKind = BooleanKind.INSTANCE;

  export class NumberKind extends PrimitiveKind {
    static readonly INSTANCE = new NumberKind();
    readonly name = 'number';

    private constructor() {
      super();
    }
  }

  export const NUMBER: NumberKind = NumberKind.INSTANCE;

  export class StringKind extends PrimitiveKind {
    static readonly INSTANCE = new StringKind();
    readonly name = 'string';

    private constructor() {
      super();
    }
  }

  export const STRING: StringKind = StringKind.INSTANCE;

  export class BigintKind extends PrimitiveKind {
    static readonly INSTANCE = new BigintKind();
    readonly name = 'bigint';

    private constructor() {
      super();
    }
  }

  export const BIGINT: BigintKind = BigintKind.INSTANCE;

  export function isPrimitiveKind(kind: SerialKind): boolean {
    return kind === UNDEFINED || kind === NULL || kind === BOOLEAN || kind === NUMBER || kind === STRING ||
      kind === BIGINT;
  }

}

export abstract class StructureKind implements SerialKind {
  abstract readonly name: string;
}

export namespace StructureKind {

  export class ClassKind extends StructureKind {
    static readonly INSTANCE = new ClassKind();
    readonly name = 'Class';

    private constructor() {
      super();
    }
  }

  export const CLASS: ClassKind = ClassKind.INSTANCE;

  export class ArrayKind extends StructureKind {
    static readonly INSTANCE = new ArrayKind();
    readonly name = 'Array';

    private constructor() {
      super();
    }
  }

  export const ARRAY: ArrayKind = ArrayKind.INSTANCE;

  export class MapKind extends StructureKind {
    static readonly INSTANCE = new MapKind();
    readonly name = 'Map';

    private constructor() {
      super();
    }
  }

  export const MAP: MapKind = MapKind.INSTANCE;

  export function isStructureKind(kind: SerialKind): boolean {
    return kind instanceof StructureKind;
  }
}
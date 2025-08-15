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
export interface SerialKind {}

export namespace SerialKind {
  export class EnumKind implements SerialKind {
    static readonly INSTANCE = new EnumKind();

    private constructor() {

    }
  }

  export const ENUM: EnumKind = EnumKind.INSTANCE;

  export class ContextualKind implements SerialKind {
    static readonly INSTANCE = new ContextualKind();

    private constructor() {

    }
  }

  export const CONTEXTUAL: ContextualKind = ContextualKind.INSTANCE;

  export class PolymorphicKind implements SerialKind {
    static readonly INSTANCE = new PolymorphicKind();

    private constructor() {
    }
  }

  export const POLYMORPHIC: PolymorphicKind = PolymorphicKind.INSTANCE;
}

export class PrimitiveKind implements SerialKind {
}

export namespace PrimitiveKind {

  export class BooleanKind extends PrimitiveKind {
    static readonly INSTANCE = new BooleanKind();

    private constructor() {
      super();
    }
  }

  export const BOOLEAN: BooleanKind = BooleanKind.INSTANCE;

  export class NumberKind extends PrimitiveKind {
    static readonly INSTANCE = new NumberKind();

    private constructor() {
      super();
    }
  }

  export const Number: NumberKind = NumberKind.INSTANCE;

  export class StringKind extends PrimitiveKind {
    static readonly INSTANCE = new StringKind();

    private constructor() {
      super();
    }
  }

  export const STRING: StringKind = StringKind.INSTANCE;

}

export class StructureKind implements SerialKind {
}

export namespace StructureKind {

  export class ClassKind extends StructureKind {
    static readonly INSTANCE = new ClassKind();

    private constructor() {
      super();
    }
  }

  export const CLASS: ClassKind = ClassKind.INSTANCE;

  export class ArrayKind extends StructureKind {
    static readonly INSTANCE = new ArrayKind();

    private constructor() {
      super();
    }
  }

  export const ARRAY: ArrayKind = ArrayKind.INSTANCE;

  export class MapKind extends StructureKind {
    static readonly INSTANCE = new MapKind();

    private constructor() {
      super();
    }
  }

  export const MAP: MapKind = MapKind.INSTANCE;

}
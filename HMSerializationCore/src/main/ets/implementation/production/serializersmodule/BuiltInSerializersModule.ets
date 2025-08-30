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
import { serializersModule } from '../../../interface/SerializersModule';
import { PrimitiveTypeKey } from '../../../interface/TypeKey';
import { ArraySerializerFactory } from '../serializer/ArraySerializer';
import { BigintSerializer } from '../serializer/BigintSerializer';
import { BooleanSerializer } from '../serializer/BooleanSerializer';
import { MapSerializerFactory } from '../serializer/MapSerializer';
import { NullSerializer } from '../serializer/NullSerializer';
import { NumberSerializer } from '../serializer/NumberSerializer';
import { SetSerializerFactory } from '../serializer/SetSerializer';
import { StringSerializer } from '../serializer/StringSerializer';
import { UndefinedSerializer } from '../serializer/UndefinedSerializer';

/**
 * @Brief SerializersModule that contains primitive types serializers.
 */
const PRIMITIVE_SERIALIZERS_MODULE = serializersModule(builder => {
  builder.contextual(PrimitiveTypeKey.UNDEFINED, UndefinedSerializer.INSTANCE);
  builder.contextual(PrimitiveTypeKey.NULL, NullSerializer.INSTANCE);
  builder.contextual(PrimitiveTypeKey.BOOLEAN, BooleanSerializer.INSTANCE);
  builder.contextual(PrimitiveTypeKey.NUMBER, NumberSerializer.INSTANCE);
  builder.contextual(PrimitiveTypeKey.STRING, StringSerializer.INSTANCE);
  builder.contextual(PrimitiveTypeKey.BIGINT, BigintSerializer.INSTANCE);
});

/**
 * @Brief SerializersModule that contains library built-in serializers.
 */
export const BUILT_IN_SERIALIZERS_MODULE = serializersModule(builder => {
  builder.include(PRIMITIVE_SERIALIZERS_MODULE);
  builder.contextual(Array, new ArraySerializerFactory());
  builder.contextual(Set, new SetSerializerFactory());
  builder.contextual(Map, new MapSerializerFactory());
});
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
import { serializersModule } from '../../interface/SerializersModule';
import { BuiltInTypeKey } from '../../interface/TypeKey';
import { CollectionsArraySerializerFactory } from '../serializer/arkts/collections/CollectionsArraySerializer';
import { CollectionsMapSerializerFactory } from '../serializer/arkts/collections/CollectionsMapSerializer';
import { CollectionsSetSerializerFactory } from '../serializer/arkts/collections/CollectionsSetSerializer';
import { DateSerializer } from '../serializer/ts/DateSerializer';
import { ArraySerializerFactory } from '../serializer/ArraySerializer';
import { BigintSerializer } from '../serializer/BigintSerializer';
import { BooleanSerializer } from '../serializer/BooleanSerializer';
import { MapSerializerFactory } from '../serializer/MapSerializer';
import { NullSerializer } from '../serializer/NullSerializer';
import { NumberSerializer } from '../serializer/NumberSerializer';
import { RecordSerializerFactory } from '../serializer/RecordSerializer';
import { SetSerializerFactory } from '../serializer/SetSerializer';
import { StringSerializer } from '../serializer/StringSerializer';
import { TupleSerializerFactory } from '../serializer/TupleSerializer';
import { UndefinedSerializer } from '../serializer/UndefinedSerializer';
import { ArrayListSerializerFactory } from '../serializer/arkts/ArrayListSerializer';
import { DecimalSerializer } from '../serializer/arkts/math/DecimalSerializer';
import { HashMapSerializerFactory } from '../serializer/arkts/HashMapSerializer';
import { HashSetSerializerFactory } from '../serializer/arkts/HashSetSerializer';
import { ListSerializerFactory } from '../serializer/arkts/ListSerializer';

/**
 * @Brief SerializersModule that contains primitive types serializers.
 */
const PRIMITIVE_SERIALIZERS_MODULE = serializersModule(builder => {
  builder.contextual(BuiltInTypeKey.UNDEFINED, UndefinedSerializer.INSTANCE);
  builder.contextual(BuiltInTypeKey.NULL, NullSerializer.INSTANCE);
  builder.contextual(BuiltInTypeKey.BOOLEAN, BooleanSerializer.INSTANCE);
  builder.contextual(BuiltInTypeKey.NUMBER, NumberSerializer.INSTANCE);
  builder.contextual(BuiltInTypeKey.STRING, StringSerializer.INSTANCE);
  builder.contextual(BuiltInTypeKey.BIGINT, BigintSerializer.INSTANCE);
});

/**
 * @Brief SerializersModule that contains library built-in serializers.
 */
export const BUILT_IN_SERIALIZERS_MODULE = serializersModule(builder => {
  builder.include(PRIMITIVE_SERIALIZERS_MODULE);
  builder.contextual(BuiltInTypeKey.ARRAY, new ArraySerializerFactory());
  builder.contextual(BuiltInTypeKey.TUPLE, new TupleSerializerFactory());
  builder.contextual(BuiltInTypeKey.SET, new SetSerializerFactory());
  builder.contextual(BuiltInTypeKey.MAP, new MapSerializerFactory());
  builder.contextual(BuiltInTypeKey.RECORD, new RecordSerializerFactory());
  builder.contextual(BuiltInTypeKey.COLLECTIONS_ARRAY, new CollectionsArraySerializerFactory());
  builder.contextual(BuiltInTypeKey.COLLECTIONS_SET, new CollectionsSetSerializerFactory());
  builder.contextual(BuiltInTypeKey.COLLECTIONS_MAP, new CollectionsMapSerializerFactory());
  builder.contextual(BuiltInTypeKey.DECIMAL, DecimalSerializer.INSTANCE);
  builder.contextual(BuiltInTypeKey.DATE, DateSerializer.INSTANCE);
  builder.contextual(BuiltInTypeKey.ARRAY_LIST, new ArrayListSerializerFactory());
  builder.contextual(BuiltInTypeKey.HASH_MAP, new HashMapSerializerFactory());
  builder.contextual(BuiltInTypeKey.HASH_SET, new HashSetSerializerFactory());
  builder.contextual(BuiltInTypeKey.LIST, new ListSerializerFactory());
});
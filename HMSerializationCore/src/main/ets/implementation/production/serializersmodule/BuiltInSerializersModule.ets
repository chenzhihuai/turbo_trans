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
import { Serializer } from '../../../interface/Serializer';
import { serializersModule } from '../../../interface/SerializersModule';
import { BooleanSerializer } from '../serializer/BooleanSerializer';
import { NumberSerializer } from '../serializer/NumberSerializer';
import { StringSerializer } from '../serializer/StringSerializer';

/**
 * @Brief SerializersModule that contains primitive types serializers.
 */
const PRIMITIVE_SERIALIZERS_MODULE = serializersModule(builder => {
  builder.contextual(Boolean, BooleanSerializer.INSTANCE as Serializer<Boolean>);
  builder.contextual(Number, NumberSerializer.INSTANCE as Serializer<Number>);
  builder.contextual(String, StringSerializer.INSTANCE as Serializer<String>);
});

/**
 * @Brief SerializersModule that contains library built-in serializers.
 */
export const BUILT_IN_SERIALIZERS_MODULE = serializersModule(builder => {
  builder.include(PRIMITIVE_SERIALIZERS_MODULE);
});
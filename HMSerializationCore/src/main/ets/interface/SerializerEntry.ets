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
import { Serializer } from './Serializer';
import { SerializerFactory } from './SerializerFactory';

/**
 * @brief Represents a serializer entry point that can be either:
 * - A ready-to-use serializer instance, or
 * - A factory that produces serializer instances with runtime generic arguments serializers.
 *
 * @param <T> The type this serializer can handle.
 */
export type SerializerEntry<T extends object> = Serializer<T> | SerializerFactory<T>;
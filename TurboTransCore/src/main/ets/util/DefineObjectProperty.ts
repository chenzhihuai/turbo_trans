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
 * A workaround method to enable the use of Object.defineProperty in ArkTS.
 * The method signature has been slightly adjusted to comply with ArkTS grammar,
 * while the usage remains consistent with the native Object.defineProperty.
 * @see { Object.defineProperty }
 */
export function defineObjectProperty<T>(o: T, p: PropertyKey, attributes: PropertyDescriptor): T {
  return Object.defineProperty(o, p, attributes);
}
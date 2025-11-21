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
 * @brief Marks a property deserialized as a "plain value" without additional type conversion.
 *
 * <p>When applied to a property, this decorator bypasses the default type conversion logic, directly using
 * the original plain value from the serialized data (e.g., JSON) during deserialization.
 * This is useful for scenarios where:
 * <ul>
 *   <li>You are certain about the property does not require type conversion
 *       (e.g., the serialized data already matches the target type).<li>
 *   <li>You want to eliminate conversion overhead for performance-critical paths.</li>
 * </ul>
 *
 * <br/><strong>Behavior Notes:</strong>
 * <br/>Takes precedence over the `verifyDecodingType` option:
 * strict type checks are skipped regardless of the option.
 *
 * <br/><strong>Use Cases:</strong>
 * <ul>
 *   <li>Multi-dimensional arrays (e.g., `number[][][]`) where the serialized data is
 *       guaranteed to match the target type, eliminating the need to convert individual elements.</li>
 *   <li>Complex objects (e.g., `Person`) when only property access is needed,
 *       and there is no requirement to invoke methods, interact with state variable systems,
 *       or rely on class-specific logic.
 *       <br/><em>Use this scenario with extreme caution, as it bypasses class initialization progress.</em></li>
 * </ul>
 *
 * @note This decorator only affects the deserialization process.
 */
export function PlainValue(): PropertyDecorator {
  return () => {
  };
}
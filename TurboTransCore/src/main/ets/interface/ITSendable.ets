/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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

import type { SerializationConfig } from './SerializationConfig';
import type { PropertyConfig } from './SerializationConfig';

/**
 * @brief A replacement marker interface of `@Serializable` when work in cooperation with sendable class.
 * (When the compile SDK version is below 22, or the `arkts-sendable-class-decorator` flag is not set,
 * the `@Serializable` and `@Sendable` decorators cannot be used in combination.)
 *
 * Specification:
 * - Classes that implement `ITSendable` DIRECTLY will be treated as `@Serializable` decorated classes.
 * - Classes that implement `ITSendable` are REQUIRED to be decorated with `@Sendable`.
 * - Classes that implement `ITSendable` are REQUIRED to NOT be decorated with `@Serializable`.
 * - Decorator parameters (e.g., `@SerialName({ name: 'alias' })`) for classes that
 *   implement `ITSendable` will be IGNORED.
 * - Classes that implement `ITSendable` can be configured via a standalone configuration object:
 *   - The configuration object must be declared in the same file as its owner class
 *     (The configuration object CANNOT be declared inside the class body;
 *     this is a restriction inherent to sendable classes themselves).
 *   - The configuration object naming pattern is `${className}SerializationConfig` (case-sensitive).
 *   - A helper type `SerializationConfig<T>` is provided to simplify configuration setup.
 *     - Example: `const MySendableSerializationConfig: SerializationConfig<MySendable>` for the `MySendable` class.
 *     - The configuration object's type declaration is not validated;
 *       configuration values are parsed and applied solely based on the expected structure.
 *     - It is recommended to declare the configuration object's type in accordance with
 *       standard configuration practices to reduce the risk of misconfiguration.
 *   - The relative declaration position of the configuration object to its owner class is irrelevant
 *     (it can be declared either before or after the owner class).
 *   - The export status of the configuration object is irrelevant.
 *   - The configuration object can be declared in the same statement as other declarations
 *     (this practice is not recommended, however).
 *   - VERY IMPORTANT: Non-public properties require type assertion to bypass compilation errors,
 *     because `keyof T` excludes non-public properties by design.
 *     - Example: For a private property `private prop: SomeType`, configuration can be written as:
 *       `['prop', { /* Some config parameters *\/ }] as [ESObject, PropertyConfig]`
 *
 * @example
 *
 * ```typescript
 * import { ITSendable, PropertyConfig, SerializationConfig } from '@hadss/turbo-trans-core';
 *
 * // 1. Define a Sendable class and implement ITSendable
 * @Sendable
 * export class User implements ITSendable {
 *   public name: string = '';
 *   private age: number = 0; // Non-public property
 * }
 *
 * // 2. Define the configuration object (including type assertion for non-public properties)
 * const UserSerializationConfig: SerializationConfig<User> = {
 *   properties: [
 *     ['name', { serialName: 'user_name' }],
 *     ['age', { serialName: 'user_age' }] as [ESObject, PropertyConfig]
 *   ]
 * };
 * ```
 *
 * @see { SerializationConfig }
 * @see { PropertyConfig }
 */
export interface ITSendable {}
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
 * @brief Namespace that defines internal constants.
 */
export namespace InternalConstants {

  /**
   * Prefix for non-negative integer object key during deserialization.
   */
  export const NON_NEGATIVE_INTEGER_OBJECT_KEY_PREFIX = '\u{007F}';

  /**
   * Default polymorphic type mark key.
   */
  export const DEFAULT_POLYMORPHIC_TYPE_MARK_KEY = 'polymorphic_type';

  /**
   * Default union type mark key.
   */
  export const DEFAULT_UNION_TYPE_MARK_KEY = 'union_type';

}
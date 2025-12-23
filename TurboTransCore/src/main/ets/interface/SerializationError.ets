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
 * @brief Custom error class for serialization and deserialization operations.
 *
 * This error type is used to represent errors that occur during data serialization or deserialization,
 * providing a specific error code for easier error classification and handling.
 */
export class SerializationError extends Error {
  /**
   * A string code identifying the specific type of serialization error.
   *
   * Error codes follow a consistent format (e.g., '1200' for type mismatch errors) to allow for
   * programmatic handling of specific error conditions.
   *
   * @see { SerializationErrorCodes }
   */
  public readonly code: string;

  /**
   * Creates a new SerializationError instance.
   * @param { string } code - The error code identifying the specific error type.
   * @param { string } message - Optional human-readable message describing the error details.
   */
  constructor(code: string, message?: string) {
    super(message);
    this.code = code;
  }
}

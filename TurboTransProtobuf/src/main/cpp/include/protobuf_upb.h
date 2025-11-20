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

#ifndef TURBO_TRANS_PROTOBUF_UPB_H
#define TURBO_TRANS_PROTOBUF_UPB_H

#include "napi/native_api.h"

namespace protobuf_upb {

/**
 * @brief Adds a Base64-encoded FileDescriptorSet to the global upb definition pool
 * 
 * Parses and registers protobuf file descriptors from a Base64-encoded FileDescriptorSet.
 * This allows the runtime to understand and work with the message types defined in the files.
 * 
 * @param env NAPI environment pointer
 * @param info NAPI callback info
 * @return napi_value Boolean indicating success or failure
 */
napi_value AddFileDescriptor(napi_env env, napi_callback_info info);

/**
 * @brief Encodes a JavaScript object into a Protobuf message
 * 
 * Converts a JavaScript object to a Protobuf-encoded ArrayBuffer using the specified message name.
 * The function validates the input, creates the appropriate message structure, and encodes it.
 * 
 * @param env NAPI environment pointer
 * @param info NAPI callback info containing the object to encode and the message name
 * @return napi_value ArrayBuffer containing the encoded Protobuf data, or undefined on failure
 */
napi_value Encode(napi_env env, napi_callback_info info);

/**
 * @brief Decodes a Protobuf-encoded ArrayBuffer into a JavaScript object
 * 
 * Converts a Protobuf-encoded ArrayBuffer back to a JavaScript object using the specified message name.
 * The function validates the input, decodes the message structure, and converts it to JS format.
 * 
 * @param env NAPI environment pointer
 * @param info NAPI callback info containing the ArrayBuffer to decode and the message name
 * @return napi_value JavaScript object representing the decoded Protobuf message, or undefined on failure
 */
napi_value Decode(napi_env env, napi_callback_info info);

} // namespace protobuf_upb

#endif // TURBO_TRANS_PROTOBUF_UPB_H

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
 * add FileDescriptor
 * @param env
 * @param info
 * @return
 */
napi_value AddFileDescriptor(napi_env env, napi_callback_info info);

/**
 * Encodes a object into a Protobuf message and returns the encoded data as an ArrayBuffer.
 * @param env
 * @param info
 * @return
 */
napi_value Encode(napi_env env, napi_callback_info info);

/**
 * Decodes a Protobuf-encoded ArrayBuffer into a JavaScript object.
 * @param env
 * @param info
 * @return
 */
napi_value Decode(napi_env env, napi_callback_info info);
}

#endif // TURBO_TRANS_PROTOBUF_UPB_H

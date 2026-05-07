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

#include <cstring>
#include "napi/native_api.h"
#include "util.h"
#include "securec.h"

napi_value turbo_trans::util::GetCollectionsArraybuffer(napi_env env, napi_callback_info info)
{
    size_t argc = 1;
    napi_value args[1] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    void *originalData = nullptr;
    size_t byteLength = 0;
    napi_status status = napi_get_arraybuffer_info(env, args[0], &originalData, &byteLength);
    if (status != napi_ok)
        return nullptr;

    void *sendable_data = nullptr;
    napi_value arraybuffer;
    status = napi_create_sendable_arraybuffer(env, byteLength, &sendable_data, &arraybuffer);
    if (status != napi_ok)
        return nullptr;

    if (originalData != nullptr && sendable_data != nullptr) {
        int res = memcpy_s(sendable_data, byteLength, originalData, byteLength);
        if (res != 0) {
            return nullptr;
        }
    }

    return arraybuffer;
}

napi_value turbo_trans::util::GetArraybuffer(napi_env env, napi_callback_info info)
{
    size_t argc = 1;
    napi_value args[1] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    void *originalData = nullptr;
    size_t byteLength = 0;
    napi_status status = napi_get_arraybuffer_info(env, args[0], &originalData, &byteLength);
    if (status != napi_ok)
        return nullptr;

    void *sendable_data = nullptr;
    napi_value arraybuffer;
    status = napi_create_arraybuffer(env, byteLength, &sendable_data, &arraybuffer);
    if (status != napi_ok)
        return nullptr;

    if (originalData != nullptr && sendable_data != nullptr) {
        int res = memcpy_s(sendable_data, byteLength, originalData, byteLength);
        if (res != 0) {
            return nullptr;
        }
    }

    return arraybuffer;
}
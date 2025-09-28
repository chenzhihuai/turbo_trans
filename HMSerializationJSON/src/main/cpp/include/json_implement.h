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

#ifndef HMSERIALIZATION_JSON_IMPLEMENT_H
#define HMSERIALIZATION_JSON_IMPLEMENT_H

#include "napi/native_api.h"

namespace json_implement {
napi_value ParseJson(napi_env env, const char *jsonStr, size_t len, uint32_t flag);

napi_value ParseInc(napi_env env, char *data, size_t byteLength, uint32_t flag);

napi_value Stringify(napi_env env, napi_value value, uint32_t flag);

napi_value StringifyToBuffer(napi_env env, napi_value value, uint32_t flag);
}

#endif // HMSERIALIZATION_JSON_IMPLEMENT_H

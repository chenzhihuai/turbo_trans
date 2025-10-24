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

#include "napi/native_api.h"
#include "include/json_utils.h"
#include "json_node.h"
#include "yyjson_util.h"

EXTERN_C_START

static napi_value Init(napi_env env, napi_value exports)
{
    napi_property_descriptor desc[] = {
        {"parse", nullptr, json_utils::Parse, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"parseInc", nullptr, json_utils::ParseInc, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"parseIncAsync", nullptr, json_utils::ParseIncAsync, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"stringify", nullptr, json_utils::Stringify, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"stringifyToBuffer", nullptr, json_utils::StringifyToBuffer, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"parseWithOptions", nullptr, json_utils::ParseWithOptions, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"parseIncWithOptions",
            nullptr, json_utils::ParseIncWithOptions, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"parseIncAsyncWithOptions",
            nullptr, json_utils::ParseIncAsyncWithOptions, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"stringifyWithOptions",
            nullptr, json_utils::StringifyWithOptions, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"stringifyToBufferWithOptions",
            nullptr, json_utils::StringifyToBufferWithOptions, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"setCrossThreadObject", nullptr, json_utils::SetCrossThreadObject, nullptr, nullptr, nullptr, napi_default,
            nullptr},
        {"getCrossThreadObject", nullptr, json_utils::GetCrossThreadObject, nullptr, nullptr, nullptr, napi_default,
            nullptr},
    };
    napi_define_properties(env, exports, sizeof(desc) / sizeof(desc[0]), desc);

    JsonNode::Init(env, exports);
    
    napi_get_boolean(env, true, &yyjson_util::g_napiTrue);
    napi_get_boolean(env, false, &yyjson_util::g_napiFalse);

    return exports;
}
EXTERN_C_END

static napi_module demoModule = {
    .nm_version = 1,
    .nm_flags = 0,
    .nm_filename = nullptr,
    .nm_register_func = Init,
    .nm_modname = "hmserializationjson",
    .nm_priv = ((void*)0),
    .reserved = { 0 },
};

extern "C" __attribute__((constructor)) void RegisterHMSerializationJSONModule(void)
{
    napi_module_register(&demoModule);
}

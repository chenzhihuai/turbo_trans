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
#include "protobuf_upb.h"
#include "pb_option.h"
#include <sys/syscall.h>
#include <unistd.h>

EXTERN_C_START

/**
 * @brief Initializes the NAPI module exports
 *
 * This function sets up the NAPI module by registering all the native functions
 * that will be exposed to the JavaScript/ArkTS runtime.
 *
 * @param env The NAPI environment pointer
 * @param exports The exports object to populate with functions
 * @return The initialized exports object
 */
static napi_value Init(napi_env env, napi_value exports)
{
    static bool isSet = false;
    if ((!isSet) && (getpid() == syscall(SYS_gettid))) {
        PBOption::SetMainThreadId(pthread_self());
        isSet = true;
    }

    napi_property_descriptor desc[] = {
        {"addFileDescriptor", nullptr, protobuf_upb::AddFileDescriptor, nullptr, nullptr, nullptr, napi_default,
         nullptr},
        {"encode", nullptr, protobuf_upb::Encode, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"decode", nullptr, protobuf_upb::Decode, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"addFileOption", nullptr, PBOption::AddFileOption, nullptr, nullptr, nullptr, napi_default, nullptr}};
    napi_define_properties(env, exports, sizeof(desc) / sizeof(desc[0]), desc);
    return exports;
}

EXTERN_C_END

/**
 * @brief NAPI module descriptor structure
 *
 * Defines the module registration information for the NAPI system,
 * including version, registration function, and module name.
 */
static napi_module demoModule = {
    .nm_version = 1,
    .nm_flags = 0,
    .nm_filename = nullptr,
    .nm_register_func = Init,
    .nm_modname = "turbotransprotobuf",
    .nm_priv = ((void *)0),
    .reserved = {0},
};

/**
 * @brief Registers the TurboTransProtobuf module
 *
 * This constructor function is called automatically when the shared library
 * is loaded. It registers the module with the NAPI runtime.
 */
extern "C" __attribute__((constructor)) void RegisterTurboTransProtobufModule(void)
{
    napi_module_register(&demoModule);
}

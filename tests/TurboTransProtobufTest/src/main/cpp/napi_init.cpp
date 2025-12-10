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
#include "protobuf_cpp.h"
#include "util.h"

EXTERN_C_START
static napi_value Init(napi_env env, napi_value exports)
{
    napi_property_descriptor desc[] = {
        {"getRepeatedTestPb3EncodeRes", nullptr, turbo_trans::protobuf_cpp::GetRepeatedTestPb3EncodeRes, nullptr,
         nullptr, nullptr, napi_default, nullptr},
        {"getRepeatedTestPb3DecodeRes", nullptr, turbo_trans::protobuf_cpp::GetRepeatedTestPb3DecodeRes, nullptr,
         nullptr, nullptr, napi_default, nullptr},
        {"GetSimpleTestPb2EncodeRes", nullptr, turbo_trans::protobuf_cpp::GetSimpleTestPb2EncodeRes, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"GetSimpleTestPb2DecodeRes", nullptr, turbo_trans::protobuf_cpp::GetSimpleTestPb2DecodeRes, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"GetOneofTestPb3EncodeRes", nullptr, turbo_trans::protobuf_cpp::GetOneofTestPb3EncodeRes, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"GetOneofTestPb3DecodeRes", nullptr, turbo_trans::protobuf_cpp::GetOneofTestPb3DecodeRes, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"GetMapTestPb3EncodeRes", nullptr, turbo_trans::protobuf_cpp::GetMapTestPb3EncodeRes, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"GetMapTestPb3DecodeRes", nullptr, turbo_trans::protobuf_cpp::GetMapTestPb3DecodeRes, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"GetEnumTestPb3EncodeRes", nullptr, turbo_trans::protobuf_cpp::GetEnumTestPb3EncodeRes, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"GetEnumTestPb3DecodeRes", nullptr, turbo_trans::protobuf_cpp::GetEnumTestPb3DecodeRes, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"GetEnumTestPb2EncodeRes", nullptr, turbo_trans::protobuf_cpp::GetEnumTestPb2EncodeRes, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"GetEnumTestPb2DecodeRes", nullptr, turbo_trans::protobuf_cpp::GetEnumTestPb2DecodeRes, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"GetSimpleTestPb3EncodeRes", nullptr, turbo_trans::protobuf_cpp::GetSimpleTestPb3EncodeRes, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"GetSimpleTestPb3DecodeRes", nullptr, turbo_trans::protobuf_cpp::GetSimpleTestPb3DecodeRes, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"getAllTypesByCount", nullptr, turbo_trans::protobuf_cpp::GetAllTypesByCount, nullptr, nullptr, nullptr,
         napi_default, nullptr},
        {"GetAnyEncodeRes", nullptr, turbo_trans::protobuf_cpp::GetAnyEncodeRes, nullptr, nullptr, nullptr,
         napi_default, nullptr},
        {"GetAnyDecodeRes", nullptr, turbo_trans::protobuf_cpp::GetAnyDecodeRes, nullptr, nullptr, nullptr,
         napi_default, nullptr},
        {"generateAllTypesBySize", nullptr, turbo_trans::protobuf_cpp::GenerateAllTypesBySize, nullptr, nullptr,
         nullptr, napi_default, nullptr},
        {"getAddressBookByCount", nullptr, turbo_trans::protobuf_cpp::GetAddressBookByCount, nullptr, nullptr, nullptr,
         napi_default, nullptr},
        {"getAddressBookDecodeStr", nullptr, turbo_trans::protobuf_cpp::GetAddressBookDecodeStr, nullptr, nullptr,
         nullptr, napi_default, nullptr},
          {"getCollectionsArraybuffer", nullptr, turbo_trans::util::GetCollectionsArraybuffer, nullptr, nullptr,
         nullptr, napi_default, nullptr},
          {"getArraybuffer", nullptr, turbo_trans::util::GetArraybuffer, nullptr, nullptr,
         nullptr, napi_default, nullptr},
    };
    napi_define_properties(env, exports, sizeof(desc) / sizeof(desc[0]), desc);
    return exports;
}
EXTERN_C_END

static napi_module demoModule = {
    .nm_version = 1,
    .nm_flags = 0,
    .nm_filename = nullptr,
    .nm_register_func = Init,
    .nm_modname = "turbotransprotobuftest",
    .nm_priv = ((void *)0),
    .reserved = {0},
};

extern "C" __attribute__((constructor)) void RegisterTurboTransProtobufTestModule(void)
{
    napi_module_register(&demoModule);
}

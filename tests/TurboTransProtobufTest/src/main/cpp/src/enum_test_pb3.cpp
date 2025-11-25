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
#include "enum_test_pb3.pb.h"
#include "napi/native_api.h"
#include "protobuf_cpp.h"

napi_value turbo_trans::protobuf_cpp::GetEnumTestPb3EncodeRes(napi_env env, napi_callback_info info)
{
    enum_test_pb3 original;

    // 设置枚举字段
    original.set_singular_integer_enum(ENUM_TEST_PB3_ACTIVE);
    original.set_optional_integer_enum(ENUM_TEST_PB3_INACTIVE);
    original.add_repeated_integer_enum(ENUM_TEST_PB3_UNKNOWN);
    original.add_repeated_integer_enum(ENUM_TEST_PB3_ACTIVE);
    original.add_repeated_integer_enum(ENUM_TEST_PB3_INACTIVE);
    original.set_inner_enum_(enum_test_pb3::inner_enum_ACTIVE);

    return turbo_trans::protobuf_cpp::EncodeUtil(env, &original);
}

napi_value turbo_trans::protobuf_cpp::GetEnumTestPb3DecodeRes(napi_env env, napi_callback_info info)
{
    enum_test_pb3 original;
    return turbo_trans::protobuf_cpp::DecodeUtil(env, info, &original);
}
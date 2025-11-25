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
#include "oneof_test_pb3.pb.h"
#include "protobuf_cpp.h"

napi_value turbo_trans::protobuf_cpp::GetOneofTestPb3EncodeRes(napi_env env, napi_callback_info info)
{
    oneof_test_pb3 original;

    // 设置 string_int32 oneof (选择string)
    original.set_string_int32_0("test string");

    // 设置 string_enum oneof (选择enum)
    original.set_string_enum_1(ONEOF_TEST_PB3_ACTIVE);

    // 设置 string_message oneof (选择message)
    oneof_test_pb3_message* message = original.mutable_string_message_1();
    message->set_content("message content");

    // 设置 onlyone oneof
    original.set_onlyone_0("only one field");

    return turbo_trans::protobuf_cpp::EncodeUtil(env, &original);
}

napi_value turbo_trans::protobuf_cpp::GetOneofTestPb3DecodeRes(napi_env env, napi_callback_info info)
{
    oneof_test_pb3 original;
    return turbo_trans::protobuf_cpp::DecodeUtil(env, info, &original);
}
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
#include "map_test_pb3.pb.h"
#include "napi/native_api.h"
#include "protobuf_cpp.h"

napi_value turbo_trans::protobuf_cpp::GetMapTestPb3EncodeRes(napi_env env, napi_callback_info info)
{
    map_test_pb3 original;

    // 设置字段值
    original.mutable_map_int32_int32()->insert({NUM_1, NUM_100});
    original.mutable_map_int64_int64()->insert({NUM_2, NUM_200});
    original.mutable_map_uint32_uint32()->insert({NUM_3, NUM_300});
    original.mutable_map_uint64_uint64()->insert({NUM_4, NUM_400});
    original.mutable_map_sint32_sint32()->insert({-NUM_5, -NUM_500});
    original.mutable_map_sint64_sint64()->insert({-NUM_6, -NUM_600});
    original.mutable_map_fixed32_fixed32()->insert({NUM_7, NUM_700});
    original.mutable_map_fixed64_fixed64()->insert({NUM_8, NUM_800});
    original.mutable_map_sfixed32_sfixed32()->insert({-NUM_9, -NUM_900});
    original.mutable_map_sfixed64_sfixed64()->insert({-NUM_10, -NUM_1000});
    original.mutable_map_bool_bool()->insert({true, false});
    original.mutable_map_string_string()->insert({"key", "value"});
    original.mutable_map_string_float()->insert({"pi", 3.14f});
    original.mutable_map_string_double()->insert({"e", 2.718});
    original.mutable_map_string_bytes()->insert({"bin", "\x65\x66\x67"});
    original.mutable_map_string_enum()->insert({"state", map_test_pb3_enum::ACTIVE});

    map_test_pb3_inner inner;
    inner.set_content("map_test_pb3");
    original.mutable_map_string_message()->insert({"msg", inner});

    return turbo_trans::protobuf_cpp::EncodeUtil(env, &original);
}

napi_value turbo_trans::protobuf_cpp::GetMapTestPb3DecodeRes(napi_env env, napi_callback_info info)
{
    map_test_pb3 original;
    return turbo_trans::protobuf_cpp::DecodeUtil(env, info, &original);
}
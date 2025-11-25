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
#include "simple_test_pb2.pb.h"

const long long VALUE_64 = 9007199254740991;

napi_value turbo_trans::protobuf_cpp::GetSimpleTestPb2EncodeRes(napi_env env, napi_callback_info info)
{
    simple_test_pb2 original;

    // int32
    original.set_singular_int32(1);
    original.set_optional_int32(2);
    original.add_repeated_int32(3);
    original.add_repeated_int32(2147483647);

    // int64
    original.set_singular_int64(4);
    original.set_optional_int64(5);
    original.add_repeated_int64(6);
    original.add_repeated_int64(VALUE_64);

    // uint32
    original.set_singular_uint32(7);
    original.set_optional_uint32(8);
    original.add_repeated_uint32(9);
    original.add_repeated_uint32(4294967295);

    // uint64
    original.set_singular_uint64(10);
    original.set_optional_uint64(11);
    original.add_repeated_uint64(12);
    original.add_repeated_uint64(VALUE_64);

    // sint32
    original.set_singular_sint32(13);
    original.set_optional_sint32(14);
    original.add_repeated_sint32(15);
    original.add_repeated_sint32(2147483647);

    // sint64
    original.set_singular_sint64(16);
    original.set_optional_sint64(17);
    original.add_repeated_sint64(18);
    original.add_repeated_sint64(VALUE_64);

    // fixed32
    original.set_singular_fixed32(19);
    original.set_optional_fixed32(20);
    original.add_repeated_fixed32(21);
    // 删除多余的重复项

    // fixed64
    original.set_singular_fixed64(22);
    original.set_optional_fixed64(23);
    original.add_repeated_fixed64(24);
    // 删除多余的重复项

    // sfixed32
    original.set_singular_sfixed32(25);
    original.set_optional_sfixed32(26);
    original.add_repeated_sfixed32(27);
    // 删除多余的重复项

    // sfixed64
    original.set_singular_sfixed64(28);
    original.set_optional_sfixed64(29);
    original.add_repeated_sfixed64(30);
    // 删除多余的重复项

    // float
    original.set_singular_float(31);
    original.set_optional_float(32);
    original.add_repeated_float(33);
    original.add_repeated_float(3.141592f);

    // double
    original.set_singular_double(34);
    original.set_optional_double(35);
    original.add_repeated_double(36);
    original.add_repeated_double(2.718281);

    // bool
    original.set_singular_bool(true);
    original.set_optional_bool(true);
    original.add_repeated_bool(true);
    original.add_repeated_bool(false);

    // string
    original.set_singular_string("40");
    original.set_optional_string("41");
    original.add_repeated_string("42");
    original.add_repeated_string("hello");

    // bytes
    original.set_singular_bytes("43");
    original.set_optional_bytes("44");
    original.add_repeated_bytes("45");
    original.add_repeated_bytes("\x65\x66\x67");

    return turbo_trans::protobuf_cpp::EncodeUtil(env, &original);
}

napi_value turbo_trans::protobuf_cpp::GetSimpleTestPb2DecodeRes(napi_env env, napi_callback_info info)
{
    simple_test_pb2 original;
    return turbo_trans::protobuf_cpp::DecodeUtil(env, info, &original);
}
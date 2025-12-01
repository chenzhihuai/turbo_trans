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
#include "simple_test_pb3.pb.h"

const long long VALUE_64 = 9007199254740991;

void GenerateSimpleTestPb3Encode(simple_test_pb3 *original)
{
    original->set_singular_sfixed64(NUM_7);
    original->set_optional_sfixed64(NUM_8);
    original->add_repeated_sfixed64(NUM_9);

    // float
    const float repeatedFloat = 3.141592f;
    original->set_singular_float(NUM_10);
    original->set_optional_float(NUM_100);
    original->add_repeated_float(NUM_200);
    original->add_repeated_float(repeatedFloat);

    // double
    const double repeatedDouble = 2.718281;
    original->set_singular_double(NUM_300);
    original->set_optional_double(NUM_400);
    original->add_repeated_double(NUM_500);
    original->add_repeated_double(repeatedDouble);

    // bool
    original->set_singular_bool(true);
    original->set_optional_bool(true);
    original->add_repeated_bool(true);
    original->add_repeated_bool(false);

    // string
    original->set_singular_string("40");
    original->set_optional_string("41");
    original->add_repeated_string("42");
    original->add_repeated_string("hello");

    // bytes
    original->set_singular_bytes("43");
    original->set_optional_bytes("44");
    original->add_repeated_bytes("45");
    original->add_repeated_bytes("\x65\x66\x67");
}

napi_value turbo_trans::protobuf_cpp::GetSimpleTestPb3EncodeRes(napi_env env, napi_callback_info info)
{
    simple_test_pb3 original;

    // int32
    const int32_t repeatedInt32 = 2147483647;
    original.set_singular_int32(NUM_1);
    original.set_optional_int32(NUM_2);
    original.add_repeated_int32(NUM_3);
    original.add_repeated_int32(repeatedInt32);

    // int64
    original.set_singular_int64(NUM_4);
    original.set_optional_int64(NUM_5);
    original.add_repeated_int64(NUM_6);
    original.add_repeated_int64(VALUE_64);

    // uint32
    const uint32_t repeatedUInt32 = 4294967295;
    original.set_singular_uint32(NUM_7);
    original.set_optional_uint32(NUM_8);
    original.add_repeated_uint32(NUM_9);
    original.add_repeated_uint32(repeatedUInt32);

    // uint64
    original.set_singular_uint64(NUM_10);
    original.set_optional_uint64(NUM_100);
    original.add_repeated_uint64(NUM_200);
    original.add_repeated_uint64(VALUE_64);

    // sint32
    const int32_t repeatedSInt32 = 2147483647;
    original.set_singular_sint32(NUM_300);
    original.set_optional_sint32(NUM_400);
    original.add_repeated_sint32(NUM_500);
    original.add_repeated_sint32(repeatedSInt32);

    // sint64
    original.set_singular_sint64(NUM_600);
    original.set_optional_sint64(NUM_700);
    original.add_repeated_sint64(NUM_800);
    original.add_repeated_sint64(VALUE_64);

    // fixed32
    original.set_singular_fixed32(NUM_900);
    original.set_optional_fixed32(NUM_1000);
    original.add_repeated_fixed32(NUM_1024);
    // 删除多余的重复项

    // fixed64
    original.set_singular_fixed64(NUM_1);
    original.set_optional_fixed64(NUM_2);
    original.add_repeated_fixed64(NUM_3);
    // 删除多余的重复项

    // sfixed32
    original.set_singular_sfixed32(NUM_4);
    original.set_optional_sfixed32(NUM_5);
    original.add_repeated_sfixed32(NUM_6);
    // 删除多余的重复项

    GenerateSimpleTestPb3Encode(&original);
    return turbo_trans::protobuf_cpp::EncodeUtil(env, &original);
}

napi_value turbo_trans::protobuf_cpp::GetSimpleTestPb3DecodeRes(napi_env env, napi_callback_info info)
{
    simple_test_pb3 original;
    return turbo_trans::protobuf_cpp::DecodeUtil(env, info, &original);
}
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

#include "protobuf_cpp.h"

#include <google/protobuf/util/json_util.h>

#include <random>

#include "all_types.pb.h"
#include "logger.h"
#include "napi/native_api.h"
#include "simple_test_pb2.pb.h"

napi_value turbo_trans::protobuf_cpp::MessageToJs(napi_env env, google::protobuf::Message *msg)
{
    size_t serialized_size = msg->ByteSizeLong();
    void *arr_buf_ptr = nullptr;
    napi_value arraybuffer = nullptr;
    napi_create_arraybuffer(env, serialized_size, &arr_buf_ptr, &arraybuffer);

    bool serialize_status = msg->SerializeToArray(static_cast<char *>(arr_buf_ptr), serialized_size);
    if (!serialize_status) {
        return nullptr;
    }
    if (arr_buf_ptr != nullptr) {
        return arraybuffer;
    } else {
        return nullptr;
    }
}
napi_value turbo_trans::protobuf_cpp::EncodeUtil(napi_env env, google::protobuf::Message *msg)
{
    size_t serialized_size = msg->ByteSizeLong();
    void *arr_buf_ptr = nullptr;
    napi_value arraybuffer = nullptr;
    napi_create_arraybuffer(env, serialized_size, &arr_buf_ptr, &arraybuffer);

    bool serialize_status = msg->SerializeToArray(static_cast<char *>(arr_buf_ptr), serialized_size);
    if (!serialize_status) {
        return nullptr;
    }
    if (arr_buf_ptr != nullptr) {
        return arraybuffer;
    } else {
        return nullptr;
    }
}
napi_value turbo_trans::protobuf_cpp::DecodeUtil(napi_env env, napi_callback_info info,
                                                 google::protobuf::Message *original)
{
    size_t argc = 1;
    napi_value args[1] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    napi_valuetype type;
    napi_typeof(env, args[0], &type);
    if (type != napi_object) {
        napi_throw_error(env, nullptr, "param must be an object");
    }
    void *data_ptr = nullptr;
    size_t data_length = 0;
    napi_get_arraybuffer_info(env, args[0], &data_ptr, &data_length);

    napi_value res;
    if (!original->ParseFromArray(data_ptr, data_length)) {
        std::string error = original->InitializationErrorString();
        if (!error.empty()) {
            napi_create_string_utf8(env, error.c_str(), NAPI_AUTO_LENGTH, &res);
            return res;
        }
    }
    google::protobuf::util::JsonPrintOptions options;
    options.add_whitespace = true;
    options.preserve_proto_field_names = true;
    options.always_print_enums_as_ints = true;

    std::string json_str;
    google::protobuf::util::MessageToJsonString(*original, &json_str, options);

    napi_create_string_utf8(env, json_str.c_str(), NAPI_AUTO_LENGTH, &res);
    return res;
}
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

// 字符池用于生成随机字符串
const std::string CHAR_POOL = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
const std::string LOWERCASE_POOL = "abcdefghijklmnopqrstuvwxyz";
const std::string UPPERCASE_POOL = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";

class ProtoDataGenerator {
private:
    std::mt19937_64 rng;  // 跨平台随机数引擎

public:
    ProtoDataGenerator(uint64_t seed = turbo_trans::protobuf_cpp::FIXED_SEED) : rng(seed) {}

    std::string generateRandomBytes(size_t min_len, size_t max_len)
    {
        std::uniform_int_distribution<size_t> len_dist(min_len, max_len);
        size_t len = len_dist(rng);

        std::uniform_int_distribution<uint8_t> byte_dist(0, 255);
        std::string bytes;
        bytes.reserve(len);
        for (size_t i = 0; i < len; ++i) {
            bytes.push_back(static_cast<char>(byte_dist(rng)));
        }
        return bytes;
    }

    std::string generateRandomString(const std::string &char_pool, size_t min_len, size_t max_len)
    {
        std::uniform_int_distribution<size_t> len_dist(min_len, max_len);
        size_t len = len_dist(rng);

        std::uniform_int_distribution<size_t> char_dist(0, char_pool.size() - 1);
        std::string str;
        str.reserve(len);
        for (size_t i = 0; i < len; ++i) {
            str.push_back(char_pool[char_dist(rng)]);
        }
        return str;
    }

    proto_perf_test::NestedInfo generateNestedInfo()
    {
        proto_perf_test::NestedInfo nested;

        std::uniform_int_distribution<int32_t> int32_dist(std::numeric_limits<int32_t>::min(),
                                                          std::numeric_limits<int32_t>::max());
        nested.set_nested_int32(int32_dist(rng));

        std::uniform_int_distribution<int64_t> int64_dist(std::numeric_limits<int64_t>::min(),
                                                          std::numeric_limits<int64_t>::max());
        nested.set_nested_int64(int64_dist(rng));

        std::uniform_int_distribution<uint32_t> uint32_dist(0, std::numeric_limits<uint32_t>::max());
        nested.set_nested_uint32(uint32_dist(rng));

        std::uniform_int_distribution<uint64_t> uint64_dist(0, std::numeric_limits<uint64_t>::max());
        nested.set_nested_uint64(uint64_dist(rng));

        nested.set_nested_sint32(int32_dist(rng));
        nested.set_nested_sint64(int64_dist(rng));
        nested.set_nested_fixed32(uint32_dist(rng));
        nested.set_nested_fixed64(uint64_dist(rng));
        nested.set_nested_sfixed32(int32_dist(rng));
        nested.set_nested_sfixed64(int64_dist(rng));

        std::uniform_real_distribution<float> float_dist(-1e10f, 1e10f);
        nested.set_nested_float(float_dist(rng));

        std::uniform_real_distribution<double> double_dist(-1e20, 1e20);
        nested.set_nested_double(double_dist(rng));

        std::bernoulli_distribution bool_dist(0.5);
        nested.set_nested_bool(bool_dist(rng));

        nested.set_nested_string(generateRandomString(CHAR_POOL, 1, 100));
        nested.set_nested_bytes(generateRandomBytes(1, 1024));

        std::uniform_int_distribution<int> enum_dist(0, 3);
        nested.set_nested_enum(static_cast<proto_perf_test::DataType>(enum_dist(rng)));

        std::uniform_int_distribution<int> rep_count_dist(1, 10);
        int rep_count = rep_count_dist(rng);
        for (int i = 0; i < rep_count; ++i) {
            nested.add_nested_repeated_int32(int32_dist(rng));
        }

        return nested;
    }

    proto_perf_test::TopLevelMessage generateTopLevelMessage()
    {
        proto_perf_test::TopLevelMessage msg;

        std::uniform_int_distribution<int32_t> int32_dist(std::numeric_limits<int32_t>::min(),
                                                          std::numeric_limits<int32_t>::max());
        msg.set_int32_val(int32_dist(rng));

        std::uniform_int_distribution<int64_t> int64_dist(std::numeric_limits<int64_t>::min(),
                                                          std::numeric_limits<int64_t>::max());
        msg.set_int64_val(int64_dist(rng));
        std::uniform_int_distribution<uint32_t> uint32_dist(0, std::numeric_limits<uint32_t>::max());
        msg.set_uint32_val(uint32_dist(rng));

        std::uniform_int_distribution<uint64_t> uint64_dist(0, std::numeric_limits<uint64_t>::max());
        msg.set_uint64_val(uint64_dist(rng));

        msg.set_sint32_val(int32_dist(rng));
        msg.set_sint64_val(int64_dist(rng));

        msg.set_fixed32_val(uint32_dist(rng));
        msg.set_fixed64_val(uint64_dist(rng));
        msg.set_sfixed32_val(int32_dist(rng));
        msg.set_sfixed64_val(int64_dist(rng));

        std::uniform_real_distribution<float> float_dist(-1e10f, 1e10f);
        msg.set_float_val(float_dist(rng));

        std::uniform_real_distribution<double> double_dist(-1e20, 1e20);
        msg.set_double_val(double_dist(rng));

        std::bernoulli_distribution bool_dist(0.5);
        msg.set_bool_val(bool_dist(rng));

        msg.set_string_val(generateRandomString(CHAR_POOL, 1, 200));
        msg.set_bytes_val(generateRandomBytes(1, 2048));

        std::uniform_int_distribution<int> enum_dist(0, 3);
        msg.set_enum_val(static_cast<proto_perf_test::DataType>(enum_dist(rng)));

        *msg.mutable_nested_info() = generateNestedInfo();

        std::uniform_int_distribution<int> str_count_dist(1, 50);
        int str_count = str_count_dist(rng);
        for (int i = 0; i < str_count; ++i) {
            msg.add_repeated_string(generateRandomString(LOWERCASE_POOL, 1, 50));
        }

        std::uniform_int_distribution<int> double_count_dist(1, 15);
        int double_count = double_count_dist(rng);
        for (int i = 0; i < double_count; ++i) {
            msg.add_repeated_double(double_dist(rng));
        }

        std::uniform_int_distribution<int> nested_count_dist(1, 10);
        int nested_count = nested_count_dist(rng);
        for (int i = 0; i < nested_count; ++i) {
            *msg.add_repeated_nested() = generateNestedInfo();
        }

        std::uniform_int_distribution<int> map_int_key_dist(-1000, 1000);
        std::uniform_int_distribution<int> map_int_count_dist(1, 10);
        int map_int_count = map_int_count_dist(rng);
        for (int i = 0; i < map_int_count; ++i) {
            int key = map_int_key_dist(rng);
            std::string value = generateRandomString(UPPERCASE_POOL, 1, 30);
            (*msg.mutable_map_int_str())[key] = value;
        }

        std::uniform_int_distribution<int> map_str_count_dist(1, 5);
        int map_str_count = map_str_count_dist(rng);
        for (int i = 0; i < map_str_count; ++i) {
            std::string key = generateRandomString(LOWERCASE_POOL, 3, 10);
            (*msg.mutable_map_str_nested())[key] = generateNestedInfo();
        }

        return msg;
    }

    /**
     * 生成指定数量条目的二进制protobuf数据
     * @param env
     * @param item_count 条目数量（10、1000、10000等）
     * @return 序列化后的二进制数据（std::string存储）
     */
    napi_value generateDataSetByCount(napi_env env, size_t item_count)
    {
        if (item_count == 0) {
            throw std::invalid_argument("Item count must be greater than 0");
        }

        proto_perf_test::DataSet data_set;
        for (size_t i = 0; i < item_count; ++i) {
            *data_set.add_items() = generateTopLevelMessage();
        }

        size_t size = data_set.ByteSizeLong();
        void *arr_buf_ptr = nullptr;
        napi_value array_buffer = nullptr;
        napi_create_arraybuffer(env, size, &arr_buf_ptr, &array_buffer);

        if (!data_set.SerializeToArray(static_cast<char *>(arr_buf_ptr), size)) {
            throw std::runtime_error("Failed to serialize data set");
        }

        return array_buffer;
    }
};

napi_value turbo_trans::protobuf_cpp::GetAllTypesBySize(napi_env env, napi_callback_info info)
{
    size_t argc = 1;
    napi_value args[1] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    napi_valuetype type;
    napi_typeof(env, args[0], &type);
    if (type != napi_number) {
        napi_throw_error(env, nullptr, "param must be number");
    }
    int32_t count;
    napi_status status = napi_get_value_int32(env, args[0], &count);
    if (status != napi_ok) {
        LOGE("can not get count");
        return nullptr;
    }
    ProtoDataGenerator generator;
    return generator.generateDataSetByCount(env, count);
}

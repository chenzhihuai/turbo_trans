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

#include <random>
#include <string>

#include "all_types.pb.h"
#include "logger.h"
#include "napi/native_api.h"
#include "protobuf_cpp.h"

const std::string CHAR_POOL = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
const std::string LOWERCASE_POOL = "abcdefghijklmnopqrstuvwxyz";
const std::string UPPERCASE_POOL = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";

class ProtoDataGenerator {
public:
    explicit ProtoDataGenerator(uint64_t seed = turbo_trans::protobuf_cpp::FIXED_SEED) : rng(seed) {}

    std::string GenerateRandomBytes(size_t minLen, size_t maxLen)
    {
        std::uniform_int_distribution<size_t> lenDist(minLen, maxLen);
        size_t len = lenDist(rng);

        const int byteDistMax = 255;
        std::uniform_int_distribution<uint8_t> byteDist(0, byteDistMax);
        std::string bytes;
        bytes.reserve(len);
        for (size_t i = 0; i < len; ++i) {
            bytes.push_back(static_cast<char>(byteDist(rng)));
        }
        return bytes;
    }

    std::string GenerateRandomString(const std::string &charPool, size_t minLen, size_t maxLen)
    {
        std::uniform_int_distribution<size_t> lenDist(minLen, maxLen);
        size_t len = lenDist(rng);

        std::uniform_int_distribution<size_t> charDist(0, charPool.size() - 1);
        std::string str;
        str.reserve(len);
        for (size_t i = 0; i < len; ++i) {
            str.push_back(charPool[charDist(rng)]);
        }
        return str;
    }

    proto_perf_test::NestedInfo GenerateNestedInfo()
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

        const double boolDistValue = 0.5;
        std::bernoulli_distribution boolDist(boolDistValue);
        nested.set_nested_bool(boolDist(rng));

        nested.set_nested_string(GenerateRandomString(CHAR_POOL, NUM_1, NUM_100));
        nested.set_nested_bytes(GenerateRandomBytes(NUM_1, NUM_1024));

        std::uniform_int_distribution<int> enumDist(0, NUM_3);
        nested.set_nested_enum(static_cast<proto_perf_test::DataType>(enumDist(rng)));

        std::uniform_int_distribution<int> repCountDist(NUM_1, NUM_10);
        int repCount = repCountDist(rng);
        for (int i = 0; i < repCount; ++i) {
            nested.add_nested_repeated_int32(int32_dist(rng));
        }

        return nested;
    }
    
    void GenerateTopLevelMessageMap(proto_perf_test::TopLevelMessage &msg)
    {
        std::uniform_int_distribution<int> mapIntKeyDist(-NUM_1000, NUM_1000);
        std::uniform_int_distribution<int> mapIntCountDist(NUM_1, NUM_10);
        int mapIntCount = mapIntCountDist(rng);
        for (int i = 0; i < mapIntCount; ++i) {
            int key = mapIntKeyDist(rng);
            std::string value = GenerateRandomString(UPPERCASE_POOL, NUM_1, NUM_10);
            (*msg.mutable_map_int_str())[key] = value;
        }

        std::uniform_int_distribution<int> mapStrCountDist(NUM_1, NUM_5);
        int mapStrCount = mapStrCountDist(rng);
        for (int i = 0; i < mapStrCount; ++i) {
            std::string key = GenerateRandomString(LOWERCASE_POOL, NUM_3, NUM_10);
            (*msg.mutable_map_str_nested())[key] = GenerateNestedInfo();
        }
    }

    proto_perf_test::TopLevelMessage GenerateTopLevelMessage()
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

        const double boolDistValue = 0.5;
        std::bernoulli_distribution boolDist(boolDistValue);
        msg.set_bool_val(boolDist(rng));

        msg.set_string_val(GenerateRandomString(CHAR_POOL, NUM_1, NUM_100));
        msg.set_bytes_val(GenerateRandomBytes(NUM_1, NUM_1024));

        std::uniform_int_distribution<int> enum_dist(NUM_1, NUM_3);
        msg.set_enum_val(static_cast<proto_perf_test::DataType>(enum_dist(rng)));

        *msg.mutable_nested_info() = GenerateNestedInfo();

        std::uniform_int_distribution<int> strCountDist(NUM_1, NUM_100);
        int strCount = strCountDist(rng);
        for (int i = 0; i < strCount; ++i) {
            msg.add_repeated_string(GenerateRandomString(LOWERCASE_POOL, NUM_1, NUM_100));
        }

        std::uniform_int_distribution<int> doubleCountDist(NUM_1, NUM_10);
        int doubleCount = doubleCountDist(rng);
        for (int i = 0; i < doubleCount; ++i) {
            msg.add_repeated_double(double_dist(rng));
        }

        std::uniform_int_distribution<int> nestedCountDist(NUM_1, NUM_10);
        int nestedCount = nestedCountDist(rng);
        for (int i = 0; i < nestedCount; ++i) {
            *msg.add_repeated_nested() = GenerateNestedInfo();
        }
        GenerateTopLevelMessageMap(msg);
        return msg;
    }

    /**
     * 生成指定数量条目的二进制protobuf数据
     * @param env
     * @param itemCount 条目数量（10、1000、10000等）
     * @return 序列化后的二进制数据（std::string存储）
     */
    napi_value GenerateDataSetByCount(napi_env env, size_t itemCount)
    {
        if (itemCount == 0) {
            throw std::invalid_argument("Item count must be greater than 0");
        }

        proto_perf_test::DataSet data_set;
        for (size_t i = 0; i < itemCount; ++i) {
            *data_set.add_items() = GenerateTopLevelMessage();
        }

        size_t size = data_set.ByteSizeLong();
        void *arrBufPtr = nullptr;
        napi_value arrayBuffer = nullptr;
        napi_create_arraybuffer(env, size, &arrBufPtr, &arrayBuffer);

        if (!data_set.SerializeToArray(static_cast<char *>(arrBufPtr), size)) {
            throw std::runtime_error("Failed to serialize data set");
        }

        return arrayBuffer;
    }
private:
    std::mt19937_64 rng;
};

class RandomGenerator {
public:
    explicit RandomGenerator(uint32_t seed) : rng(seed)
    {
        int_dist = std::uniform_int_distribution<int>(INT32_MIN, INT32_MAX);
        uint32_dist = std::uniform_int_distribution<uint32_t>(0, UINT32_MAX);
        uint64_dist = std::uniform_int_distribution<uint64_t>(0, UINT64_MAX);
        float_dist = std::uniform_real_distribution<float>(-1e6, 1e6);
        double_dist = std::uniform_real_distribution<double>(-1e12, 1e12);
        enum_dist = std::uniform_int_distribution<int>(proto_perf_test::DATA_UNKNOWN, proto_perf_test::DATA_PRODUCT);
    }

    // 生成随机字符串（固定长度）
    std::string RandomString(size_t length)
    {
        const int asc94 = 94;
        const int asc32 = 32;
        std::string s;
        s.reserve(length);
        for (size_t i = 0; i < length; ++i) {
            s += static_cast<char>(rng() % asc94 + asc32);
        }
        return s;
    }

    std::string RandomBytes(size_t length)
    {
        const int asc256 = 256;
        std::string s;
        s.reserve(length);
        for (size_t i = 0; i < length; ++i) {
            s += static_cast<char>(rng() % asc256);
        }
        return s;
    }

    // 生成随机NestedInfo
    proto_perf_test::NestedInfo GenerateNestedInfo()
    {
        proto_perf_test::NestedInfo info;
        info.set_nested_int32(int_dist(rng));
        info.set_nested_int64(int_dist(rng));
        info.set_nested_uint32(uint32_dist(rng));
        info.set_nested_uint64(uint64_dist(rng));
        info.set_nested_sint32(int_dist(rng));
        info.set_nested_sint64(int_dist(rng));
        info.set_nested_fixed32(uint32_dist(rng));
        info.set_nested_fixed64(uint64_dist(rng));
        info.set_nested_sfixed32(int_dist(rng));
        info.set_nested_sfixed64(int_dist(rng));
        info.set_nested_float(float_dist(rng));
        info.set_nested_double(double_dist(rng));
        info.set_nested_bool(rng() % NUM_2 == 0);
        info.set_nested_string(RandomString(NUM_50));
        info.set_nested_bytes(RandomBytes(NUM_50));
        info.set_nested_enum(static_cast<proto_perf_test::DataType>(enum_dist(rng)));

        // 添加重复字段（固定5个元素）
        for (int i = 0; i < 5; ++i) {
            info.add_nested_repeated_int32(int_dist(rng));
        }
        return info;
    }

    // 生成随机TopLevelMessage
    proto_perf_test::TopLevelMessage GenerateTopLevel()
    {
        proto_perf_test::TopLevelMessage msg;
        // 基础字段
        msg.set_int32_val(int_dist(rng));
        msg.set_int64_val(int_dist(rng));
        msg.set_uint32_val(uint32_dist(rng));
        msg.set_uint64_val(uint64_dist(rng));
        msg.set_sint32_val(int_dist(rng));
        msg.set_sint64_val(int_dist(rng));
        msg.set_fixed32_val(uint32_dist(rng));
        msg.set_fixed64_val(uint64_dist(rng));
        msg.set_sfixed32_val(int_dist(rng));
        msg.set_sfixed64_val(int_dist(rng));
        msg.set_float_val(float_dist(rng));
        msg.set_double_val(double_dist(rng));
        msg.set_bool_val(rng() % NUM_2 == 0);
        msg.set_string_val(RandomString(NUM_50));  // 固定64字节字符串
        msg.set_bytes_val(RandomBytes(NUM_50));    // 固定32字节bytes
        msg.set_enum_val(static_cast<proto_perf_test::DataType>(enum_dist(rng)));

        *msg.mutable_nested_info() = GenerateNestedInfo();

        for (int i = 0; i < NUM_8; ++i) {
            msg.add_repeated_string(RandomString(NUM_50));
        }

        for (int i = 0; i < NUM_10; ++i) {
            msg.add_repeated_double(double_dist(rng));
        }

        for (int i = 0; i < NUM_3; ++i) {
            *msg.add_repeated_nested() = GenerateNestedInfo();
        }

        for (int i = 0; i < NUM_5; ++i) {
            msg.mutable_map_int_str()->insert({i, RandomString(16)});
        }
        for (int i = 0; i < NUM_5; ++i) {
            std::string key = "key_" + std::to_string(i);
            msg.mutable_map_str_nested()->operator[](key) = GenerateNestedInfo();
        }

        return msg;
    }

private:
    std::mt19937 rng;
    std::uniform_int_distribution<int> int_dist;
    std::uniform_int_distribution<uint32_t> uint32_dist;
    std::uniform_int_distribution<uint64_t> uint64_dist;
    std::uniform_real_distribution<float> float_dist;
    std::uniform_real_distribution<double> double_dist;
    std::uniform_int_distribution<int> enum_dist;  // 用于DataType枚举
};


napi_value turbo_trans::protobuf_cpp::GenerateAllTypesBySize(napi_env env, napi_callback_info info)
{
    size_t argc = NUM_2;
    napi_value args[NUM_2] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    napi_valuetype type;
    napi_typeof(env, args[0], &type);
    if (type != napi_number) {
        napi_throw_error(env, nullptr, "param must be number");
    }
    int32_t target_size;  // 50 * 1024 * 1024
    napi_status status = napi_get_value_int32(env, args[0], &target_size);
    if (status != napi_ok) {
        LOGE("can not get count");
        return nullptr;
    }

    int32_t seed;
    status = napi_get_value_int32(env, args[0], &seed);
    if (status != napi_ok) {
        LOGE("can not get count");
        return nullptr;
    }

    RandomGenerator generator(seed);
    proto_perf_test::DataSet data_set;

    size_t current_size = 0;
    int count = 0;

    while (current_size < target_size) {
        proto_perf_test::TopLevelMessage *msg = data_set.add_items();
        *msg = generator.GenerateTopLevel();

        current_size = data_set.ByteSizeLong();
        count++;
        const double maxSize = 1.1;
        if (current_size > target_size * maxSize) {
            data_set.mutable_items()->RemoveLast();
            current_size = data_set.ByteSizeLong();
            break;
        }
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

napi_value turbo_trans::protobuf_cpp::GetAllTypesByCount(napi_env env, napi_callback_info info)
{
    size_t argc = NUM_2;
    napi_value args[NUM_2] = {};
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

    int32_t seed;
    napi_status seed_status = napi_get_value_int32(env, args[1], &seed);
    if (seed_status != napi_ok) {
        LOGE("can not get seed");
        return nullptr;
    }
    ProtoDataGenerator generator(seed);
    return generator.GenerateDataSetByCount(env, count);
}

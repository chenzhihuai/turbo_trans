//
// Created on 2025/10/23.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".
#include "protobuf_cpp.h"
#include "all_types.pb.h"
#include "napi/native_api.h"
#include "logger.h"
#include <random>

const std::string CHAR_POOL = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
const std::string LOWERCASE_POOL = "abcdefghijklmnopqrstuvwxyz";
const std::string UPPERCASE_POOL = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";

class ProtoDataGenerator {
private:
    std::mt19937_64 rng;

public:
    ProtoDataGenerator(uint64_t seed = turbo_trans::protobuf_cpp::FIXED_SEED) : rng(seed) {}

    std::string generateRandomBytes(size_t min_len, size_t max_len) {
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

    std::string generateRandomString(const std::string &char_pool, size_t min_len, size_t max_len) {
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

    proto_perf_test::NestedInfo generateNestedInfo() {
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

    proto_perf_test::TopLevelMessage generateTopLevelMessage() {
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
    napi_value generateDataSetByCount(napi_env env, size_t item_count) {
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


napi_value turbo_trans::protobuf_cpp::GetAllTypesBySize(napi_env env, napi_callback_info info) {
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

    int32_t seed;
    napi_status seed_status = napi_get_value_int32(env, args[0], &count);
    if (seed_status != napi_ok) {
        LOGE("can not get seed");
        return nullptr;
    }
    ProtoDataGenerator generator(seed);
    return generator.generateDataSetByCount(env, count);
}

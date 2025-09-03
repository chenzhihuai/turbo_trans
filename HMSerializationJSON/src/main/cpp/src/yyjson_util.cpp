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

#include "yyjson_util.h"
#include "json_error.h"
#include <vector>
#include <cmath>

using namespace json_error;

extern napi_value g_napiTrue;
extern napi_value g_napiFalse;

bool is_valid_integer(const char *val, size_t len) {
    bool is_positive_integer = true;
    if (val[0] != '\0') {
        // 检查第一个字符：不能为0（除非是单个字符'0'，但0不是正整数）
        if (val[0] == '0' && len > 1) {
            // 如果第一个字符是0且字符串长度>1，说明有前导0（如"012"），无效
            // 或者字符串就是"0"，但0不是正整数
            // 跳过处理
            is_positive_integer = false;
        } else {
            // 遍历所有字符，确保都是数字（0-9）
            for (const char *p = val; *p != '\0'; p++) {
                if (*p < '0' || *p > '9') {
                    is_positive_integer = false;
                    break;
                }
            }
        }
    } else {
        is_positive_integer = false;
    }
    return is_positive_integer;
}

napi_value yyjson_util::yyjson_to_napi(napi_env env, yyjson_val *val) {
    napi_value result = nullptr;
    // 根据类型处理值
    if (yyjson_is_obj(val)) {
        size_t count = unsafe_yyjson_get_len(val);
        
        // 用于栈分配时管理内存
        const char** keys_ptr;
        napi_value* values_ptr;
        
        // 用于堆分配时管理内存
        std::vector<const char*> keys_vec;
        std::vector<napi_value> values_vec;
        std::vector<unique_char_ptr> allocateKeys;
        
        size_t total_bytes = count * 2 * sizeof(void*); // keys + values 占用
        const size_t STACK_LIMIT = 1024 * 1024 * 2;     // 占用栈空间不超过 2MB
        bool use_stack = (total_bytes <= STACK_LIMIT);
        
        if (likely(use_stack)) {
            keys_ptr   = (const char**)alloca(sizeof(const char*) * count);
            values_ptr = (napi_value*)alloca(sizeof(napi_value) * count);
        } else {
            keys_vec.reserve(count);
            values_vec.reserve(count);
            allocateKeys.reserve(count);
        }
        
        size_t idx, max;
        yyjson_val *key, *value;
        yyjson_obj_foreach(val, idx, max, key, value) {
            const char* key_str = unsafe_yyjson_get_str(key);
            size_t len = unsafe_yyjson_get_len(key);
            const char* final_key = key_str;
            if (unlikely(is_valid_integer(key_str, len))) {
                char* new_key;
                if (likely(use_stack)) {
                    new_key = (char*)alloca(len + 5);
                } else {
                    new_key = new char[len + 5];
                    allocateKeys.emplace_back(new_key);
                }
                new_key[0] = '_';
                new_key[1] = 'Y';
                new_key[2] = 'Y';
                new_key[3] = '_';
                std::memcpy(new_key + 4, key_str, len);
                new_key[4 + len] = '\0';
                final_key = new_key;
            }
            if (likely(use_stack)) {
                keys_ptr[idx] = final_key;
                values_ptr[idx] = yyjson_to_napi(env, value);
            } else {
                keys_vec.push_back(final_key);
                values_vec.push_back(yyjson_to_napi(env, value));
            }
        }
        if (likely(use_stack)) {
            HANDLE_NAPI_ERROR(env, napi_create_object_with_named_properties(env, &result, count, keys_ptr, values_ptr));
        } else {
            HANDLE_NAPI_ERROR(env, napi_create_object_with_named_properties(env, &result, keys_vec.size(), keys_vec.data(), values_vec.data()));
        }
    } else if (yyjson_is_arr(val)) {
        HANDLE_NAPI_ERROR(env, napi_create_array_with_length(env, unsafe_yyjson_get_len(val), &result));
        size_t idx, max;
        yyjson_val *value;
        yyjson_arr_foreach(val, idx, max, value) {
            napi_value res = yyjson_to_napi(env, value);
            HANDLE_NAPI_ERROR(env, napi_set_element(env, result, idx, res));
        }
    } else if (yyjson_is_str(val)) {
        HANDLE_NAPI_ERROR(env, napi_create_string_utf8(env, unsafe_yyjson_get_str(val), NAPI_AUTO_LENGTH, &result));
    } else if (yyjson_is_uint(val)) {
        HANDLE_NAPI_ERROR(env, napi_create_bigint_uint64(env, unsafe_yyjson_get_uint(val), &result));
    } else if (yyjson_is_sint(val)) {
        HANDLE_NAPI_ERROR(env, napi_create_bigint_int64(env, unsafe_yyjson_get_sint(val), &result));
    } else if (yyjson_is_num(val)) {
        HANDLE_NAPI_ERROR(env, napi_create_double(env, unsafe_yyjson_get_num(val), &result));
    } else if (yyjson_is_bool(val)) {
        return unsafe_yyjson_get_bool(val) ? g_napiTrue : g_napiFalse;
    } else if (yyjson_is_null(val)) {
        HANDLE_NAPI_ERROR(env, napi_get_null(env, &result));
    }
    return result;
}

yyjson_mut_val* yyjson_util::napi_to_yyjson(napi_env env, yyjson_mut_doc* doc, napi_value value) {
    napi_valuetype type;
    HANDLE_NAPI_ERROR(env, napi_typeof(env, value, &type));
    if (type == napi_object) {
        bool is_array;
        HANDLE_NAPI_ERROR(env, napi_is_array(env, value, &is_array));
        if (!is_array) {
            yyjson_mut_val* obj = yyjson_mut_obj(doc);
            
            napi_value properties;
            HANDLE_NAPI_ERROR(env, napi_get_property_names(env, value, &properties));
            uint32_t length;
            HANDLE_NAPI_ERROR(env, napi_get_array_length(env, properties, &length));

            for (uint32_t i = 0; i < length; i++) {
                napi_value key;
                HANDLE_NAPI_ERROR(env, napi_get_element(env, properties, i, &key));
                
                // 这里预设 key 长度不会超过 64 字节，避免二轮遍历
                constexpr size_t MAX_KEY_LEN = 64;
                char* key_buf = (char*)alloca(MAX_KEY_LEN + 1);
                size_t key_len = 0;
                HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, key, key_buf, MAX_KEY_LEN + 1, &key_len));
                if (unlikely(key_len >= MAX_KEY_LEN)) {
                    // 超出预设长度，重新读取
                    HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, key, nullptr, 0, &key_len));
                    key_buf = (char*)alloca(key_len + 1);
                    HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, key, key_buf, key_len + 1, &key_len));
                }

                napi_value prop_value;
                HANDLE_NAPI_ERROR(env, napi_get_property(env, value, key, &prop_value));
                yyjson_mut_val* val = napi_to_yyjson(env, doc, prop_value);
                yyjson_mut_obj_add(obj, yyjson_mut_strncpy(doc, key_buf, key_len), val);
            }
            return obj;
        } else {
            uint32_t length;
            HANDLE_NAPI_ERROR(env, napi_get_array_length(env, value, &length));
            yyjson_mut_val* arr = yyjson_mut_arr(doc);
            
            for (uint32_t i = 0; i < length; i++) {
                napi_value element;
                HANDLE_NAPI_ERROR(env, napi_get_element(env, value, i, &element));
                yyjson_mut_val* val = napi_to_yyjson(env, doc, element);
                yyjson_mut_arr_append(arr, val);
            }
            return arr;
        }
    } else if (type == napi_string) {
        // 这里预设 string 长度不会超过 512 字节，避免二轮遍历
        constexpr size_t MAX_STR_LEN = 512;
        char* buf = (char*)alloca(MAX_STR_LEN + 1);
        size_t len;
        HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, value, buf, MAX_STR_LEN + 1, &len));
        if (unlikely(len >= MAX_STR_LEN)) {
            // 超出预设长度，重新读取
            HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, value, nullptr, 0, &len));
            buf = (char*)alloca(len + 1);
            HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, value, buf, len + 1, &len));
        }
        return yyjson_mut_strncpy(doc, buf, len);
    } else if (type == napi_number) {
        double num;
        HANDLE_NAPI_ERROR(env, napi_get_value_double(env, value, &num));
        // 判断是否是整数（小数部分为 0）
        if (std::floor(num) == num) {
            // 检查是否在 long long 的范围内
            if (likely(num >= LONG_LONG_MIN && num <= LONG_LONG_MAX)) {
                return yyjson_mut_sint(doc, static_cast<long long>(num));
            } else {
                // 超出整数范围，只能存储为 double
                return yyjson_mut_real(doc, num);
            }
        } else {
            return yyjson_mut_real(doc, num);
        }
    } else if (type == napi_bigint) {
        bool lossless;
        int64_t i64;
        HANDLE_NAPI_ERROR(env, napi_get_value_bigint_int64(env, value, &i64, &lossless));
        if (likely(lossless)) {
            return yyjson_mut_sint(doc, i64);
        } else {
            // If not lossless or conversion failed, convert to string representation
            napi_value str_val;
            HANDLE_NAPI_ERROR(env, napi_coerce_to_string(env, value, &str_val));
            // 这里预设 bignumber 长度不会超过 256，避免二轮遍历
            constexpr size_t MAX_BIGNUM_LEN = 256;
            char* buf = (char*)alloca(MAX_BIGNUM_LEN + 1);
            size_t len = 0;
            HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, str_val, buf, MAX_BIGNUM_LEN + 1, &len));
            if (unlikely(len >= MAX_BIGNUM_LEN)) {
                // 超出预设长度，重新读取
                HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, str_val, nullptr, 0, &len));
                buf = (char*)alloca(len + 1);
                HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, str_val, buf, len + 1, &len));
            }
            return yyjson_mut_strncpy(doc, buf, len);
        }
    } else if (type == napi_boolean) {
        bool b;
        HANDLE_NAPI_ERROR(env, napi_get_value_bool(env, value, &b));
        return yyjson_mut_bool(doc, b);
    }
    return yyjson_mut_null(doc);
}


size_t yyjson_util::getBlockSize(size_t byteLength) {
    // 测试 10MB、100MB、200MB 文件在不同 BLOCK_SIZE 大小下的时间，大概在 10 ~ 20 次循环附近最低
    //          100kb   500kb   1mb     10mb    100mb   200mb
    // 10MB     0.211   0.204   0.215   0.219
    // 100MB    1.629   1.635   1.604   1.595   1.605
    // 200MB    2.817   2.873   2.826   2.788   2.826   2.802
    const size_t ROUND_TIME = 20;
    size_t blockSize;
    if (byteLength <= ROUND_TIME) {
        blockSize = byteLength;
    } else {
        blockSize = byteLength / (ROUND_TIME - 1);
    }
    return blockSize;
}
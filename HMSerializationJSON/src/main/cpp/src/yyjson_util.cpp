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

#include <cstdint>
#include <vector>
#include <cmath>
#include "json_error.h"
#include "yyjson_util.h"

using namespace json_error;

bool is_valid_integer(const char *val, size_t len)
{
    if (len == 0) {
        return false;
    }
    
    // 检查第一个字符：如果是'0'，则必须是唯一的字符（即"0"是有效的）
    if (val[0] == '0') {
        return len == 1;
    }
    
    for (size_t i = 0; i < len; i++) {
        if (val[i] < '0' || val[i] > '9') {
            return false;
        }
    }
    return true;
}

/**
 * 辅助函数: 调整 words 缓冲区大小（按倍数扩容）
 */
static int ensure_capacity(uint64_t **pwords, size_t *pcap, size_t needed)
{
    constexpr size_t EXPANSION_CONSTANT = 2;
    
    if (*pcap >= needed) {
        return 0;
    }
    size_t newcap = (*pcap == 0) ? 4 : *pcap;
    while (newcap < needed) {
        if (newcap > SIZE_MAX / EXPANSION_CONSTANT) {
            newcap = needed;
        } else {
            newcap *= EXPANSION_CONSTANT;
        }
    }
    uint64_t *newbuf = (uint64_t *)realloc(*pwords, newcap * sizeof(uint64_t));
    if (!newbuf) {
        return -1;
    }
    // 将新增区域初始化为 0
    if (newcap > *pcap) {
        memset(newbuf + *pcap, 0, (newcap - *pcap) * sizeof(uint64_t));
    }
    *pwords = newbuf;
    *pcap = newcap;
    return 0;
}

/**
 * 将十进制的 C 字符串解析为 uint64_t 小端字数组，并创建 napi bigint。
 */
uint8_t create_bigint_from_raw(napi_env env, const char* rawStr, napi_value* result)
{
    constexpr size_t DOUBLE_QUOTATION_MARKS_LEN = 2;
    constexpr size_t BITS_PER_WORD = 64;
    
    if (rawStr == nullptr) {
        return napi_invalid_raw_str;
    }
    
    const char *s = rawStr;
    size_t len = strlen(s);
    if (len == 0) {
        return napi_invalid_raw_str;
    }

    // 去掉头部和尾部的双引号 "
    if (len >= DOUBLE_QUOTATION_MARKS_LEN && s[0] == '"' && s[len - 1] == '"') {
        s++;
        len -= DOUBLE_QUOTATION_MARKS_LEN;
    }

    // 处理符号位
    int signBit = 0; // 0 => 正数, 1 => 负数
    if (*s == '+' || *s == '-') {
        if (*s == '-') {
            signBit = 1;
        }
        s++;
        len--;
        // 只有符号，异常
        if (len == 0) {
            return napi_invalid_raw_str;
        }
    }

    // 跳过前导 0
    while (len > 0 && *s == '0') {
        s++;
        len--;
    }
    if (len == 0) {
        // 创建 bigint(0)
        uint64_t zero = 0;
        return napi_create_bigint_words(env, 0 /* 符号位：0 表示非负数 */, 1, &zero, result);
    }

    // 检查字符串必须全是数字 0~9
    for (size_t i = 0; i < len; ++i) {
        if (s[i] < '0' || s[i] > '9') {
            return napi_invalid_raw_str;
        }
    }
    
    uint64_t *words = nullptr;
    size_t cap = 0;
    size_t wordCount = 1; // 初始分配一个 word，值为 0
    if (ensure_capacity(&words, &cap, 1) != 0) {
        free(words);
        return napi_generic_failure;
    }
    words[0] = 0;

    // 遍历每个十进制字符： big = big * 10 + digit
    for (size_t idx = 0; idx < len; ++idx) {
        int digit = s[idx] - '0';

        // 先整体乘以 10
        __uint128_t carry = 0;
        for (size_t i = 0; i < wordCount; ++i) {
            __uint128_t prod = static_cast<__uint128_t>(words[i]) * 10 + carry;
            words[i] = static_cast<uint64_t>(prod);
            carry = prod >> BITS_PER_WORD;
        }
        // 处理进位，必要时扩容
        while (carry) {
            if (wordCount + 1 > cap) {
                if (ensure_capacity(&words, &cap, wordCount + 1) != 0) {
                    free(words);
                    return napi_generic_failure;
                }
            }
            words[wordCount++] = static_cast<uint64_t>(carry);
            carry >>= BITS_PER_WORD;
        }

        // 再加上当前 digit
        __uint128_t sum = static_cast<__uint128_t>(words[0]) + static_cast<uint64_t>(digit);
        words[0] = static_cast<uint64_t>(sum);
        __uint128_t carry2 = sum >> BITS_PER_WORD;
        size_t i = 1;
        while (carry2) {
            if (i >= wordCount) {
                if (ensure_capacity(&words, &cap, wordCount + 1) != 0) {
                    free(words);
                    return napi_generic_failure;
                }
                words[wordCount++] = 0;
            }
            __uint128_t s2 = static_cast<__uint128_t>(words[i]) + carry2;
            words[i] = static_cast<uint64_t>(s2);
            carry2 = s2 >> BITS_PER_WORD;
            i++;
        }
    }

    // 去掉高位的 0
    while (wordCount > 1 && words[wordCount - 1] == 0) {
        wordCount--;
    }

    // 检查 word_count 是否超过 napi 的限制 (<= 2147483647)
    if (wordCount > static_cast<size_t>(INT32_MAX)) {
        free(words);
        return napi_invalid_raw_str;
    }

    // 创建 BigInt
    napi_status status = napi_create_bigint_words(env, signBit, wordCount, (const uint64_t*)words, result);

    free(words);
    return status;
}

napi_value yyjson_util::yyjson_to_napi(napi_env env, yyjson_val *val)
{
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
        
        size_t idx;
        size_t max;
        yyjson_val *key;
        yyjson_val *value;
        yyjson_obj_foreach(val, idx, max, key, value) {
            const char* key_str = unsafe_yyjson_get_str(key);
            size_t len = unsafe_yyjson_get_len(key);
            const char* final_key = key_str;
            if (unlikely(is_valid_integer(key_str, len))) {
                static const char utf8_prefix[] = "\xF0\x9F\x80\x85";
                static const size_t prefix_len = 4;
                char* new_key;
                size_t new_key_total_len = prefix_len + len + 1;
                if (likely(use_stack)) {
                    new_key = (char*)alloca(new_key_total_len);
                } else {
                    new_key = new char[new_key_total_len];
                    allocateKeys.emplace_back(new_key);
                }
                std::memcpy(new_key, utf8_prefix, prefix_len);
                std::memcpy(new_key + prefix_len, key_str, len);
                new_key[new_key_total_len - 1] = '\0';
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
            HANDLE_NAPI_ERROR(env, napi_create_object_with_named_properties(env, &result, keys_vec.size(), 
                                                                            keys_vec.data(), values_vec.data()));
        }
    } else if (yyjson_is_arr(val)) {
        HANDLE_NAPI_ERROR(env, napi_create_array(env, &result));
        size_t idx;
        size_t max;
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
    } else if (yyjson_is_raw(val)) {
        HANDLE_NAPI_ERROR(env, create_bigint_from_raw(env, unsafe_yyjson_get_raw(val), &result));
    } else if (yyjson_is_null(val)) {
        HANDLE_NAPI_ERROR(env, napi_get_null(env, &result));
    }
    return result;
}

yyjson_mut_val* yyjson_util::napi_to_yyjson(napi_env env, yyjson_mut_doc* doc, napi_value value)
{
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


size_t yyjson_util::getBlockSize(size_t byteLength)
{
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
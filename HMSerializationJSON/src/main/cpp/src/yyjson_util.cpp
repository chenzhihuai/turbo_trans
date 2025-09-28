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
#include "securec.h"
#include "yyjson_util.h"

using namespace json_error;

constexpr size_t BITS_PER_WORD = 64;

/**
 * 辅助函数: 调整 words 缓冲区大小（按倍数扩容）
 */
static int EnsureCapacity(uint64_t **pwords, size_t *pcap, size_t needed)
{
    constexpr size_t expansionConstant = 2;

    if (*pcap >= needed) {
        return 0;
    }

    size_t newcap = (*pcap == 0) ? 4 : *pcap;
    while (newcap < needed) {
        if (newcap > SIZE_MAX / expansionConstant) {
            newcap = needed;
        } else {
            newcap *= expansionConstant;
        }
    }

    // 分配新的内存
    uint64_t *newbuf = (uint64_t *)malloc(newcap * sizeof(uint64_t));
    if (newbuf == nullptr) {
        return -1;
    }

    // 如果旧内存存在，先拷贝已有数据
    if (*pwords != nullptr && *pcap > 0) {
        size_t oldBytes = (*pcap) * sizeof(uint64_t);
        if (memcpy_s(newbuf, newcap * sizeof(uint64_t), *pwords, oldBytes) != EOK) {
            free(newbuf);
            return -1;
        }
        free(*pwords);
    }

    // 初始化新增区域为 0
    if (newcap > *pcap) {
        size_t oldWords = *pcap;
        size_t extraBytes = (newcap - oldWords) * sizeof(uint64_t);
        if (memset_s(newbuf + oldWords, extraBytes, 0, extraBytes) != EOK) {
            free(newbuf);
            return -1;
        }
    }

    *pwords = newbuf;
    *pcap = newcap;
    return 0;
}

// 预处理输入字符串：去引号、符号、前导零、合法性检查
static uint8_t PreprocessRawStr(const char*& s, size_t& len, int& signBit)
{
    constexpr size_t doubleQuotationMarksLen = 2;
    if (len == 0) {
        return napi_invalid_raw_str;
    }

    // 去掉头尾双引号
    if (len >= doubleQuotationMarksLen && s[0] == '"' && s[len - 1] == '"') {
        s++;
        len -= doubleQuotationMarksLen;
        if (len == 0) {
            return napi_invalid_raw_str;
        }
    }

    // 处理符号
    signBit = 0;
    if (*s == '+' || *s == '-') {
        if (*s == '-') {
            signBit = 1;
        }
        s++;
        len--;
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
        // 输入全是 0
        return napi_ok;
    }

    // 检查必须全是数字
    for (size_t i = 0; i < len; ++i) {
        if (s[i] < '0' || s[i] > '9') {
            return napi_invalid_raw_str;
        }
    }
    return napi_ok;
}

static uint8_t MultiplyWordsBy10(uint64_t** words, size_t* wordCount, size_t* cap)
{
    __uint128_t carry = 0;
    for (size_t i = 0; i < *wordCount; ++i) {
        __uint128_t prod = static_cast<__uint128_t>((*words)[i]) * 10 + carry;
        (*words)[i] = static_cast<uint64_t>(prod);
        carry = prod >> BITS_PER_WORD;
    }
    while (carry) {
        if (*wordCount + 1 > *cap && EnsureCapacity(words, cap, *wordCount + 1) != 0) {
            return napi_generic_failure;
        }
        (*words)[(*wordCount)++] = static_cast<uint64_t>(carry);
        carry >>= BITS_PER_WORD;
    }
    return napi_ok;
}

static uint8_t AddDigitToWords(uint64_t** words, size_t* wordCount, size_t* cap, int digit)
{
    __uint128_t sum = static_cast<__uint128_t>((*words)[0]) + digit;
    (*words)[0] = static_cast<uint64_t>(sum);
    __uint128_t carry = sum >> BITS_PER_WORD;
    size_t i = 1;
    while (carry) {
        if (i >= *wordCount) {
            if (EnsureCapacity(words, cap, *wordCount + 1) != 0) {
                return napi_generic_failure;
            }
            (*words)[(*wordCount)++] = 0;
        }
        __uint128_t s = static_cast<__uint128_t>((*words)[i]) + carry;
        (*words)[i] = static_cast<uint64_t>(s);
        carry = s >> BITS_PER_WORD;
        ++i;
    }
    return napi_ok;
}

// 十进制字符串 → uint64_t 小端字数组
static uint8_t ConvertDecimalToWords(const char* s, size_t len, uint64_t** words, size_t* wordCount)
{
    *words = nullptr;
    size_t cap = 0;
    *wordCount = 1;

    if (EnsureCapacity(words, &cap, 1) != 0) return napi_generic_failure;
    (*words)[0] = 0;

    for (size_t idx = 0; idx < len; ++idx) {
        int digit = static_cast<unsigned char>(s[idx]) - static_cast<unsigned char>('0');
        if (MultiplyWordsBy10(words, wordCount, &cap) != napi_ok) {
            return napi_generic_failure;
        }
        if (AddDigitToWords(words, wordCount, &cap, digit) != napi_ok) {
            return napi_generic_failure;
        }
    }

    return napi_ok;
}

// 规范化结果（去掉高位 0，检查限制）
static uint8_t NormalizeWords(uint64_t* words, size_t& wordCount)
{
    while (wordCount > 1 && words[wordCount - 1] == 0) {
        wordCount--;
    }
    if (wordCount > static_cast<size_t>(INT32_MAX)) {
        return napi_invalid_raw_str;
    }
    return napi_ok;
}

uint8_t CreateBigintFromRawStr(napi_env env, const char* rawStr, napi_value* result)
{
    if (rawStr == nullptr) {
        return napi_invalid_raw_str;
    }

    const char* s = rawStr;
    size_t len = strlen(s);
    int signBit = 0;

    uint8_t res = PreprocessRawStr(s, len, signBit);
    if (res != napi_ok) {
        return napi_invalid_raw_str;
    }

    // 特殊情况：0
    if (len == 0) {
        uint64_t zero = 0;
        return napi_create_bigint_words(env, 0, 1, &zero, result);
    }

    uint64_t* words = nullptr;
    size_t wordCount = 0;
    res = ConvertDecimalToWords(s, len, &words, &wordCount);
    if (res != napi_ok) {
        free(words);
        return res;
    }

    res = NormalizeWords(words, wordCount);
    if (res != napi_ok) {
        free(words);
        return res;
    }

    napi_status status = napi_create_bigint_words(env, signBit, wordCount, (const uint64_t*)words, result);
    free(words);
    return status;
}

// 生成最终 key，处理整数 key 的特殊前缀
static const char* MakeFinalKey(napi_env env, const char* keyStr, size_t len,
                                std::vector<yyjson_util::unique_char_ptr>& allocateKeys)
{
    constexpr char utf8Prefix[] = "\xF0\x9F\x80\x85";
    constexpr size_t prefixLen = 4;
    size_t newKeyTotalLen = prefixLen + len + 1;

    char* newKey = new char[newKeyTotalLen];
    allocateKeys.emplace_back(newKey);
    if (memcpy_s(newKey, newKeyTotalLen, utf8Prefix, prefixLen) != EOK) {
        HandleBoundsCheckError(env, memcpy_s_error, "memcpy_s failed while copying prefix.");
        return nullptr;
    }
    if (memcpy_s(newKey + prefixLen, newKeyTotalLen - prefixLen, keyStr, len) != EOK) {
        HandleBoundsCheckError(env, memcpy_s_error, "memcpy_s failed while copying prefix.");
        return nullptr;
    }
    newKey[newKeyTotalLen - 1] = '\0';
    return newKey;
}

bool IsValidInteger(const char *val, size_t len)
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

napi_value YYJSONObjectToNapi(napi_env env, yyjson_val *val)
{
    constexpr size_t stackLimit = 1024 * 1024 * 2; // 占用栈空间不超过 2MB
    napi_value result = nullptr;
    size_t count = unsafe_yyjson_get_len(val);
    bool useStack = (count * 2 * sizeof(void*) <= stackLimit);
    
    // 用于栈分配时管理内存
    const char** keysPtr;
    napi_value* valuesPtr;
    // 用于堆分配时管理内存
    std::vector<const char*> keysVec;
    std::vector<napi_value> valuesVec;
    std::vector<yyjson_util::unique_char_ptr> allocateKeys;
    if (LIKELY(useStack)) {
        keysPtr = (const char**)alloca(sizeof(const char*) * count);
        valuesPtr = (napi_value*)alloca(sizeof(napi_value) * count);
    } else {
        keysVec.reserve(count);
        valuesVec.reserve(count);
        allocateKeys.reserve(count);
    }
    
    size_t idx;
    size_t max;
    yyjson_val *key;
    yyjson_val *value;
    yyjson_obj_foreach(val, idx, max, key, value) {
        const char* keyStr = unsafe_yyjson_get_str(key);
        size_t len = unsafe_yyjson_get_len(key);
        const char* finalKey = keyStr;
        if (UNLIKELY(IsValidInteger(keyStr, len))) {
            finalKey = MakeFinalKey(env, keyStr, len, allocateKeys);
        }
        if (LIKELY(useStack)) {
            keysPtr[idx] = finalKey;
            valuesPtr[idx] = yyjson_util::YYJSONToNapi(env, value);
        } else {
            keysVec.push_back(finalKey);
            valuesVec.push_back(yyjson_util::YYJSONToNapi(env, value));
        }
    }
    if (LIKELY(useStack)) {
        HANDLE_NAPI_ERROR(env, napi_create_object_with_named_properties(env, &result, count, keysPtr, valuesPtr));
    } else {
        HANDLE_NAPI_ERROR(env, napi_create_object_with_named_properties(env, &result, keysVec.size(),
                                                                        keysVec.data(), valuesVec.data()));
    }
    return result;
}

napi_value YYJSONArrayToNapi(napi_env env, yyjson_val *val)
{
    napi_value result = nullptr;
    HANDLE_NAPI_ERROR(env, napi_create_array(env, &result));
    size_t idx;
    size_t max;
    yyjson_val *value;
    yyjson_arr_foreach(val, idx, max, value) {
        napi_value res = yyjson_util::YYJSONToNapi(env, value);
        HANDLE_NAPI_ERROR(env, napi_set_element(env, result, idx, res));
    }
    return result;
}

napi_value yyjson_util::YYJSONToNapi(napi_env env, yyjson_val *val)
{
    napi_value result = nullptr;
    // 根据类型处理值
    if (yyjson_is_obj(val)) {
        return YYJSONObjectToNapi(env, val);
    } else if (yyjson_is_arr(val)) {
        return YYJSONArrayToNapi(env, val);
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
        HANDLE_NAPI_ERROR(env, CreateBigintFromRawStr(env, unsafe_yyjson_get_raw(val), &result));
    } else if (yyjson_is_null(val)) {
        HANDLE_NAPI_ERROR(env, napi_get_null(env, &result));
    }
    return result;
}

yyjson_mut_val* NapiObjectToYYJSON(napi_env env, yyjson_mut_doc* doc, napi_value value)
{
    constexpr size_t maxKeyLen = 64;  // 预设 key 长度不会超过 64 字节，避免二轮遍历
    
    yyjson_mut_val* obj = yyjson_mut_obj(doc);
    
    napi_value properties;
    HANDLE_NAPI_ERROR(env, napi_get_property_names(env, value, &properties));
    uint32_t length;
    HANDLE_NAPI_ERROR(env, napi_get_array_length(env, properties, &length));

    for (uint32_t i = 0; i < length; i++) {
        napi_value key;
        HANDLE_NAPI_ERROR(env, napi_get_element(env, properties, i, &key));
        
        char* keyBuf = (char*)alloca(maxKeyLen + 1);
        size_t keyLen = 0;
        HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, key, keyBuf, maxKeyLen + 1, &keyLen));
        if (UNLIKELY(keyLen >= maxKeyLen)) {
            // 超出预设长度，重新读取
            HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, key, nullptr, 0, &keyLen));
            keyBuf = (char*)alloca(keyLen + 1);
            HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, key, keyBuf, keyLen + 1, &keyLen));
        }

        napi_value propValue;
        HANDLE_NAPI_ERROR(env, napi_get_property(env, value, key, &propValue));
        yyjson_mut_val* val = yyjson_util::NapiToYYJSON(env, doc, propValue);
        yyjson_mut_obj_add(obj, yyjson_mut_strncpy(doc, keyBuf, keyLen), val);
    }
    return obj;
}

yyjson_mut_val* NapiArrayToYYJSON(napi_env env, yyjson_mut_doc* doc, napi_value value)
{
    uint32_t length;
    HANDLE_NAPI_ERROR(env, napi_get_array_length(env, value, &length));
    yyjson_mut_val* arr = yyjson_mut_arr(doc);
    
    for (uint32_t i = 0; i < length; i++) {
        napi_value element;
        HANDLE_NAPI_ERROR(env, napi_get_element(env, value, i, &element));
        yyjson_mut_val* val = yyjson_util::NapiToYYJSON(env, doc, element);
        yyjson_mut_arr_append(arr, val);
    }
    return arr;
}

yyjson_mut_val* NapiStringToYYJSON(napi_env env, yyjson_mut_doc* doc, napi_value value)
{
    constexpr size_t maxStrLen = 512; // 预设 string 长度不会超过 512 字节，避免二轮遍历
    char* buf = (char*)alloca(maxStrLen + 1);
    size_t len;
    HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, value, buf, maxStrLen + 1, &len));
    if (UNLIKELY(len >= maxStrLen)) {
        // 超出预设长度，重新读取
        HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, value, nullptr, 0, &len));
        buf = (char*)alloca(len + 1);
        HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, value, buf, len + 1, &len));
    }
    return yyjson_mut_strncpy(doc, buf, len);
}

yyjson_mut_val* NapiNumberToYYJSON(napi_env env, yyjson_mut_doc* doc, napi_value value)
{
    double num;
    HANDLE_NAPI_ERROR(env, napi_get_value_double(env, value, &num));
    // 判断是否是整数（小数部分为 0）
    if (std::floor(num) == num) {
        // 检查是否在 long long 的范围内
        if (LIKELY(num >= LONG_LONG_MIN && num <= LONG_LONG_MAX)) {
            return yyjson_mut_sint(doc, static_cast<long long>(num));
        } else {
            // 超出整数范围，只能存储为 double
            return yyjson_mut_real(doc, num);
        }
    } else {
        return yyjson_mut_real(doc, num);
    }
}

yyjson_mut_val* NapiBigIntToYYJSON(napi_env env, yyjson_mut_doc* doc, napi_value value)
{
    constexpr size_t maxBigNumberLen = 256;   // 预设 bignumber 长度不会超过 256，避免二轮遍历
    bool lossless;
    int64_t i64;
    HANDLE_NAPI_ERROR(env, napi_get_value_bigint_int64(env, value, &i64, &lossless));
    if (LIKELY(lossless)) {
        return yyjson_mut_sint(doc, i64);
    } else {
        // If not lossless or conversion failed, convert to string representation
        napi_value strValue;
        HANDLE_NAPI_ERROR(env, napi_coerce_to_string(env, value, &strValue));
        char* buf = (char*)alloca(maxBigNumberLen + 1);
        size_t len = 0;
        HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, strValue, buf, maxBigNumberLen + 1, &len));
        if (UNLIKELY(len >= maxBigNumberLen)) {
            // 超出预设长度，重新读取
            HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, strValue, nullptr, 0, &len));
            buf = (char*)alloca(len + 1);
            HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, strValue, buf, len + 1, &len));
        }
        return yyjson_mut_strncpy(doc, buf, len);
    }
}

yyjson_mut_val* yyjson_util::NapiToYYJSON(napi_env env, yyjson_mut_doc* doc, napi_value value)
{
    napi_valuetype type;
    HANDLE_NAPI_ERROR(env, napi_typeof(env, value, &type));
    if (type == napi_object) {
        bool isArray;
        HANDLE_NAPI_ERROR(env, napi_is_array(env, value, &isArray));
        if (!isArray) {
            return NapiObjectToYYJSON(env, doc, value);
        } else {
            return NapiArrayToYYJSON(env, doc, value);
        }
    } else if (type == napi_string) {
        return NapiStringToYYJSON(env, doc, value);
    } else if (type == napi_number) {
        return NapiNumberToYYJSON(env, doc, value);
    } else if (type == napi_bigint) {
        return NapiBigIntToYYJSON(env, doc, value);
    } else if (type == napi_boolean) {
        bool b;
        HANDLE_NAPI_ERROR(env, napi_get_value_bool(env, value, &b));
        return yyjson_mut_bool(doc, b);
    }
    return yyjson_mut_null(doc);
}

size_t yyjson_util::GetBlockSize(size_t byteLength)
{
    // 测试 10MB、100MB、200MB 文件在不同 BLOCK_SIZE 大小下的时间，大概在 10 ~ 20 次循环附近最低
    //          100kb   500kb   1mb     10mb    100mb   200mb
    // 10MB     0.211   0.204   0.215   0.219
    // 100MB    1.629   1.635   1.604   1.595   1.605
    // 200MB    2.817   2.873   2.826   2.788   2.826   2.802
    constexpr size_t roundTime = 20;
    size_t blockSize;
    if (byteLength <= roundTime) {
        blockSize = byteLength;
    } else {
        blockSize = byteLength / (roundTime - 1);
    }
    return blockSize;
}
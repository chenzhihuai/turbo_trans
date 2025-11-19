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
#include <string>
#include "napi_util.h"

namespace turbo_trans {
namespace napi_util {

/**
 * @brief Extracts a double value from a NAPI value
 * 
 * Converts a NAPI value to a double precision floating-point number.
 * This function handles type conversion from JavaScript number to C++ double.
 * 
 * @param env NAPI environment pointer
 * @param arg NAPI value to extract the double from
 * @param value Pointer to store the extracted double value
 * @return napi_status Status of the extraction operation
 */
napi_status GetDouble(napi_env env, napi_value arg, double *value) {
    CHECK_NAPI_STATUS(napi_get_value_double(env, arg, value), "Failed to get double type");
    return napi_ok;
}

/**
 * @brief Extracts a float value from a NAPI value
 * 
 * Converts a NAPI value to a single precision floating-point number.
 * This function handles type conversion from JavaScript number to C++ float.
 * 
 * @param env NAPI environment pointer
 * @param arg NAPI value to extract the float from
 * @param value Pointer to store the extracted float value
 * @return napi_status Status of the extraction operation
 */
napi_status GetFloat(napi_env env, napi_value arg, float *value) {
    double double_value;
    CHECK_NAPI_STATUS(napi_get_value_double(env, arg, &double_value), "Failed to get double type");
    *value = static_cast<float>(double_value);
    return napi_ok;
}

/**
 * @brief Extracts a 32-bit signed integer from a NAPI value
 * 
 * Converts a NAPI value to a 32-bit signed integer.
 * This function handles type conversion from JavaScript number to C++ int32_t.
 * 
 * @param env NAPI environment pointer
 * @param arg NAPI value to extract the integer from
 * @param value Pointer to store the extracted integer value
 * @return napi_status Status of the extraction operation
 */
napi_status GetInt32(napi_env env, napi_value arg, int32_t *value) {
    CHECK_NAPI_STATUS(napi_get_value_int32(env, arg, value), "Failed to get int32 type");
    return napi_ok;
}

/**
 * @brief Extracts a 64-bit signed integer from a NAPI value
 * 
 * Converts a NAPI value to a 64-bit signed integer.
 * This function handles both JavaScript bigint and number types, converting
 * them to C++ int64_t. If precision is lost during conversion, an error is logged.
 * 
 * @param env NAPI environment pointer
 * @param arg NAPI value to extract the integer from
 * @param value Pointer to store the extracted integer value
 * @return napi_status Status of the extraction operation
 */
napi_status GetInt64(napi_env env, napi_value arg, int64_t *value) {
    napi_valuetype value_type = napi_undefined;
    CHECK_NAPI_STATUS(napi_typeof(env, arg, &value_type), "Failed to get type");
    CHECK_COND(value_type == napi_bigint || value_type == napi_number, napi_bigint_expected,
               "Type is not as expected number/bigint");
    
    if (value_type == napi_bigint) {
        bool success;
        CHECK_NAPI_STATUS(napi_get_value_bigint_int64(env, arg, value, &success), "Failed to get bigint type");
        CHECK_COND(success, napi_ok, "get bigint fail"); // If precision is lost, log error but still consider normal parsing
    } else {
        CHECK_NAPI_STATUS(napi_get_value_int64(env, arg, value), "Failed to get int64 value");
    }
    return napi_ok;
}

/**
 * @brief Extracts a 32-bit unsigned integer from a NAPI value
 * 
 * Converts a NAPI value to a 32-bit unsigned integer.
 * This function handles type conversion from JavaScript number to C++ uint32_t.
 * 
 * @param env NAPI environment pointer
 * @param arg NAPI value to extract the integer from
 * @param value Pointer to store the extracted integer value
 * @return napi_status Status of the extraction operation
 */
napi_status GetUInt32(napi_env env, napi_value arg, uint32_t *value) {
    CHECK_NAPI_STATUS(napi_get_value_uint32(env, arg, value), "Failed to get uint32 type");
    return napi_ok;
}

/**
 * @brief Extracts a 64-bit unsigned integer from a NAPI value
 * 
 * Converts a NAPI value to a 64-bit unsigned integer.
 * This function handles both JavaScript bigint and number types, converting
 * them to C++ uint64_t.
 * 
 * @param env NAPI environment pointer
 * @param arg NAPI value to extract the integer from
 * @param value Pointer to store the extracted integer value
 * @return napi_status Status of the extraction operation
 */
napi_status GetUInt64(napi_env env, napi_value arg, uint64_t *value) {
    napi_valuetype value_type = napi_undefined;
    CHECK_NAPI_STATUS(napi_typeof(env, arg, &value_type), "Failed to get type");
    CHECK_COND(value_type == napi_number || value_type == napi_bigint, napi_bigint_expected,
               "Type is not as expected number");
    
    if (value_type == napi_number) {
        int64_t temp_int64;
        CHECK_NAPI_STATUS(napi_get_value_int64(env, arg, &temp_int64), "Failed to get int64 value");
        *value = temp_int64;
        return napi_ok;
    }
    
    bool success;
    CHECK_NAPI_STATUS(napi_get_value_bigint_uint64(env, arg, value, &success), "Failed to get uint64 type");
    CHECK_COND(success, napi_bigint_expected, "Failed to get uint64 type");
    return napi_ok;
}

/**
 * @brief Extracts a boolean value from a NAPI value
 * 
 * Converts a NAPI value to a boolean.
 * This function handles type conversion from JavaScript boolean to C++ bool.
 * 
 * @param env NAPI environment pointer
 * @param arg NAPI value to extract the boolean from
 * @param value Pointer to store the extracted boolean value
 * @return napi_status Status of the extraction operation
 */
napi_status GetBool(napi_env env, napi_value arg, bool *value) {
    CHECK_NAPI_STATUS(napi_get_value_bool(env, arg, value), "Failed to get bool type");
    return napi_ok;
}

/**
 * @brief Extracts a UTF-8 string from a NAPI value
 * 
 * Converts a NAPI value to a UTF-8 encoded string.
 * This function handles type conversion from JavaScript string to C++ std::string.
 * 
 * @param env NAPI environment pointer
 * @param arg NAPI value to extract the string from
 * @param value Pointer to store the extracted string value
 * @return napi_status Status of the extraction operation
 */
napi_status GetStringUtf8(napi_env env, napi_value arg, std::string *value) {
    size_t result_length;
    CHECK_NAPI_STATUS(napi_get_value_string_utf8(env, arg, nullptr, 0, &result_length), "Failed to get string type");
    value->resize(result_length);
    CHECK_NAPI_STATUS(napi_get_value_string_utf8(env, arg, &(*value)[0], result_length + 1, nullptr),
                      "Failed to get string type");
    return napi_ok;
}

/**
 * @brief Extracts a Uint8Array from a NAPI typed array value
 * 
 * Converts a NAPI typed array value to a Uint8Array.
 * This function extracts the array information including length, data pointer,
 * and buffer details for Uint8Array typed arrays.
 * 
 * @param env NAPI environment pointer
 * @param arg NAPI typed array value to extract from
 * @param length Pointer to store the array length
 * @param data Pointer to store the data pointer
 * @param arraybuffer Pointer to store the array buffer
 * @param byte_offset Pointer to store the byte offset
 * @return napi_status Status of the extraction operation
 */
napi_status GetUint8Array(napi_env env, napi_value arg, size_t *length, void **data,
                          napi_value *arraybuffer, size_t *byte_offset) {
    napi_typedarray_type array_type;
    CHECK_NAPI_STATUS(napi_get_typedarray_info(env, arg, &array_type, length, data, arraybuffer, byte_offset),
                      "napi get typedarray error");
    CHECK_COND(array_type == napi_uint8_array, napi_string_expected, "type is not uint8array type");
    return napi_ok;
}

/**
 * @brief Extracts an ArrayBuffer from a NAPI value
 * 
 * Converts a NAPI value to an ArrayBuffer.
 * This function extracts the ArrayBuffer information including data pointer
 * and buffer size.
 * 
 * @param env NAPI environment pointer
 * @param arg NAPI ArrayBuffer value to extract from
 * @param data Pointer to store the data pointer
 * @param buffer_size Pointer to store the buffer size
 * @return napi_status Status of the extraction operation
 */
napi_status GetArrayBuffer(napi_env env, napi_value arg, void **data, size_t *buffer_size) {
    CHECK_NAPI_STATUS(napi_get_arraybuffer_info(env, arg, data, buffer_size), "napi get arraybuffer error");
    return napi_ok;
}

/**
 * @brief Checks if a NAPI value is an object
 * 
 * Validates that a NAPI value is of object type.
 * This function is used for type checking to ensure a value is a JavaScript object.
 * 
 * @param env NAPI environment pointer
 * @param arg NAPI value to check
 * @return bool true if the value is an object, false otherwise
 */
bool CheckObject(napi_env env, napi_value arg) {
    napi_valuetype value_type = napi_undefined;
    CHECK_COND(napi_typeof(env, arg, &value_type) == napi_ok, false, "Failed to get type");
    CHECK_COND(value_type == napi_object, false, "Type is not as expected object");
    return true;
}

}  // namespace napi_util
}  // namespace turbo_trans

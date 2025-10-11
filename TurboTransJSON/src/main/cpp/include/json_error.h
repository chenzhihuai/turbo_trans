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

#ifndef HMSERIALIZATION_ERROR_H
#define HMSERIALIZATION_ERROR_H

#include <string>
#include <unordered_map>
#include <napi/native_api.h>
#include "yyjson.h"
#include "securec.h"

namespace json_error {

// NAPI侧错误码偏移量
constexpr size_t NAPI_ERROR_CODE_OFFSET = 20020000;

// 安全函数侧错误码偏移量
constexpr size_t BOUNDS_CHECK_ERROR_CODE_OFFSET = 20030000;
constexpr char* SPRINTF_S_ERROR_STR_SEPARATOR = "20030099";

// YYJSON侧错误码偏移量
constexpr size_t YYJSON_ERROR_CODE_OFFSET = 10010000;

constexpr size_t JSON_ERROR_CODE_STR_LEN = 32;

/**
 * napi侧错误码
 */
typedef enum {
    napi_param_number_error = 25,
    napi_param_type_error,
    napi_invalid_raw_str,
} napi_errno;

/**
 * 安全函数侧错误码
 */
typedef enum {
    memcpy_s_error = 1,
    sprintf_s_error,
} bounds_check_errno;

/**
 * yyjson侧错误码
 */
typedef enum {
    YYJSON_CREATE_STATE_FAILED = 15,
    YYJSON_CREATE_DOC_FAILED,
    YYJSON_DOC_TO_JSON_ERROR,
    YYJSON_INCR_READ_FAILED,
} yyjson_errno;

inline const std::unordered_map<size_t, const char*> NapiErrorMessages = {
    {napi_invalid_arg, "Invalid argument passed to function."},
    {napi_object_expected, "Expected object but got different type."},
    {napi_string_expected, "Expected string but got different type."},
    {napi_name_expected, "Expected string or Symbol for property name."},
    {napi_function_expected, "Expected function but got different type."},
    {napi_number_expected, "Expected number but got different type."},
    {napi_boolean_expected, "Expected boolean but got different type."},
    {napi_array_expected, "Expected array but got different type."},
    {napi_generic_failure, "Unspecified generic failure."},
    {napi_pending_exception, "An exception is already pending."},
    {napi_cancelled, "Asynchronous operation was cancelled."},
    {napi_escape_called_twice, "napi_escape_handle called twice on same handle."},
    {napi_handle_scope_mismatch, "Handle scope mismatch detected."},
    {napi_callback_scope_mismatch, "Callback scope mismatch detected."},
    {napi_queue_full, "Work queue is full."},
    {napi_closing, "Environment is closing and cannot complete operation."},
    {napi_bigint_expected, "Expected BigInt but got different type."},
    {napi_date_expected, "Expected Date object but got different type."},
    {napi_arraybuffer_expected, "Expected ArrayBuffer but got different type."},
    {napi_detachable_arraybuffer_expected, "Expected detachable ArrayBuffer."},
    {napi_would_deadlock, "Operation would cause deadlock."},
    {napi_create_ark_runtime_too_many_envs, "Exceeded maximum allowed environments."},
    {napi_create_ark_runtime_only_one_env_per_thread, "Only one environment per thread allowed."},
    {napi_destroy_ark_runtime_env_not_exist, "Environment does not exist for destruction."},
    {napi_param_number_error, "Native input param number error."},
    {napi_param_type_error, "Expected param type error."},
    {napi_invalid_raw_str, "The error occurs when parsing a raw string that represents a number."}
};

inline const std::unordered_map<size_t, const char*> BoundCheckErrorMessages = {
    {memcpy_s_error, "memcpy_s failed. "},
    {sprintf_s_error, "sprintf_s failed. "},
};

inline const std::unordered_map<size_t, const char*> YYJSONErrorMessages = {
    {YYJSON_CREATE_STATE_FAILED, "Create yyjson_incr_state failed."},
    {YYJSON_CREATE_DOC_FAILED, "Create yyjson_doc failed."},
    {YYJSON_DOC_TO_JSON_ERROR, "Write a document to JSON string failed."},
    {YYJSON_INCR_READ_FAILED, "IncrRead failed. The JSON file is incomplete."},
};

#define HANDLE_NAPI_ERROR(env, err) \
    do { \
        if ((err) != napi_ok) { \
            char errorCodeStr[JSON_ERROR_CODE_STR_LEN] = {'\0'}; \
            if (sprintf_s(errorCodeStr, JSON_ERROR_CODE_STR_LEN, "%d", NAPI_ERROR_CODE_OFFSET + (err)) == -1) { \
                napi_throw_error(env, SPRINTF_S_ERROR_STR_SEPARATOR, \
                            BoundCheckErrorMessages.find(sprintf_s_error)->second); \
            } else { \
                napi_throw_error(env, errorCodeStr, NapiErrorMessages.find(err)->second); \
            } \
            return nullptr; \
        } \
    } while (0)

#define HANDLE_YYJSON_ERROR(env, err) \
    do { \
        char errorCodeStr[JSON_ERROR_CODE_STR_LEN] = {'\0'}; \
        if (sprintf_s(errorCodeStr, JSON_ERROR_CODE_STR_LEN, "%d", YYJSON_ERROR_CODE_OFFSET + (err)) == -1) { \
            napi_throw_error(env, SPRINTF_S_ERROR_STR_SEPARATOR, \
                        BoundCheckErrorMessages.find(sprintf_s_error)->second); \
        } else { \
            napi_throw_error(env, errorCodeStr, YYJSONErrorMessages.find(err)->second); \
        } \
        return nullptr; \
    } while (0)

#define HANDLE_YYJSON_ERROR_WITH_WRITE_ERR(env, err) \
    do { \
        char errorCodeStr[JSON_ERROR_CODE_STR_LEN] = {'\0'}; \
        if (sprintf_s(errorCodeStr, JSON_ERROR_CODE_STR_LEN, "%d", YYJSON_ERROR_CODE_OFFSET + (err).code) == -1) { \
            napi_throw_error(env, SPRINTF_S_ERROR_STR_SEPARATOR, \
                        BoundCheckErrorMessages.find(sprintf_s_error)->second); \
        } else { \
            napi_throw_error(env, errorCodeStr, (err).msg); \
        } \
        return nullptr; \
    } while (0)

#define HANDLE_YYJSON_ERROR_WITH_READ_ERR(env, errorCode, jsonStr, jsonStrLen, err) \
    do { \
        char errorCodeStr[JSON_ERROR_CODE_STR_LEN] = {'\0'}; \
        if (sprintf_s(errorCodeStr, JSON_ERROR_CODE_STR_LEN, "%d", (errorCode)) == -1) { \
            napi_throw_error(env, SPRINTF_S_ERROR_STR_SEPARATOR, \
                        BoundCheckErrorMessages.find(sprintf_s_error)->second); \
        } else { \
            std::string str = GetErrorMsgByYYJSONReadErr(jsonStr, jsonStrLen, err); \
            napi_throw_error((env), errorCodeStr, str.c_str()); \
        } \
        return nullptr; \
    } while (0)

typedef enum JsonErrorCode {
    //*************---yyjson error code begin---*************************//
    YYJSON_ERROR_DEFAULT = 10000000,
    //*************---yyjson error code end---*************************//

    //*************--no yyjson error code begin---*************************//
    NO_YYJSON_ERROR_DEFAULT = 20010000,
    NO_YYJSON_ERROR_JSON_STR_INVALID = 20010001,
    NO_YYJSON_ERROR_PARAM_INVALID = 20010002,
    NO_YYJSON_ERROR_MEMORY_FAILED = 20010003
    //*************---no yyjson error code end---*************************//
} JsonErrorCode;

void HandleBoundsCheckError(napi_env env, size_t errorCode, const char *errorMsg);

void JsonThrowHandle(napi_env env, JsonErrorCode errorCode, const char *jsonStr, size_t jsonStrLen,
                     yyjson_read_err &err);

void JsonThrowHandle(napi_env env, JsonErrorCode errorCode, const std::string &errorDescStr);

std::string GetErrorMsgByYYJSONReadErr(const char *jsonStr, size_t jsonStrLen, yyjson_read_err &err);

} // namespace json_error

#endif // HMSERIALIZATION_ERROR_H

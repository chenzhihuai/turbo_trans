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

#ifndef TURBO_TRANS_PROTOBUF_ERROR_H
#define TURBO_TRANS_PROTOBUF_ERROR_H

#include <napi/native_api.h>

#include <string>

namespace pb_error {

#define PB_NAPI_ERROR_CODE_OFFSET 7000
#define PB_SPRINTF_S_ERROR_STR_SEPARATOR "7099"

typedef enum PBErrorCode {
    NAPI_PARAM_NUMBER_ERROR = 25,     // 7025
    NAPI_PARAM_TYPE_ERROR = 26,       // 7026
    NAPI_INVALID_RAW_STR = 27,        // 7027
    MEMCPY_S_ERROR = 28,              // 7028
    SPRINTF_S_ERROR = 29,             // 7029
    OUT_OF_MEMORY = 30,               // 7030
    INVALID_NAMESPACE = 31,           // 7031
    MESSAGE_CREATION_FAILED = 32,     // 7032
    REQUIRED_FIELD_MISSING = 33,      // 7033
    BIGINT_OUT_OF_RANGE = 34,         // 7034
    NUMBER_OUT_OF_RANGE = 35,         // 7035
    DECODE_CREATE_OBJECT_ERROR = 36,  // 7036
    ENCODE_ERROR = 100,               // 7100
    DECODE_ERROR = 101,               // 7101
    UPB_MESSAGE_NEW_ERROR = 102,      // 7102
} PBErrorCode;

#define PB_ERROR_INFORMATION                                                                                           \
    {napi_invalid_arg, "Invalid argument passed to function."},                                                        \
        {napi_object_expected, "Expected object but got different type."},                                             \
        {napi_string_expected, "Expected string but got different type."},                                             \
        {napi_name_expected, "Expected string or Symbol for property name."},                                          \
        {napi_function_expected, "Expected function but got different type."},                                         \
        {napi_number_expected, "Expected number but got different type."},                                             \
        {napi_boolean_expected, "Expected boolean but got different type."},                                           \
        {napi_array_expected, "Expected array but got different type."},                                               \
        {napi_generic_failure, "Unspecified generic failure."},                                                        \
        {napi_pending_exception, "An exception is already pending."},                                                  \
        {napi_cancelled, "Asynchronous operation was cancelled."},                                                     \
        {napi_escape_called_twice, "Called napi_escape_handle twice on same handle."},                                 \
        {napi_handle_scope_mismatch, "Handle scope mismatch detected."},                                               \
        {napi_callback_scope_mismatch, "Callback scope mismatch detected."}, {napi_queue_full, "Work queue is full."}, \
        {napi_closing, "Environment is closing and cannot complete operation."},                                       \
        {napi_bigint_expected, "Expected BigInt but got different type."},                                             \
        {napi_date_expected, "Expected Date object but got different type."},                                          \
        {napi_arraybuffer_expected, "Expected ArrayBuffer but got different type."},                                   \
        {napi_detachable_arraybuffer_expected, "Expected detachable ArrayBuffer."},                                    \
        {napi_would_deadlock, "Operation would cause deadlock."},                                                      \
        {napi_create_ark_runtime_too_many_envs, "Exceeded maximum allowed environments."},                             \
        {napi_create_ark_runtime_only_one_env_per_thread, "Only one environment per thread allowed."},                 \
        {napi_destroy_ark_runtime_env_not_exist, "Environment does not exist for destruction."},                       \
        {NAPI_PARAM_NUMBER_ERROR, "Native input param number error."},                                                 \
        {NAPI_PARAM_TYPE_ERROR, "Expected param type error."},                                                         \
        {NAPI_INVALID_RAW_STR, "The error occurs when parsing a raw string that represents a number."},                \
        {MEMCPY_S_ERROR, "Call memcpy_s failed."}, {SPRINTF_S_ERROR, "Call sprintf_s failed."},                        \
        {OUT_OF_MEMORY, "Out of memory."},                                                                             \
        {INVALID_NAMESPACE, "Invalid namespace provided for message descriptor. %s."},                                 \
        {MESSAGE_CREATION_FAILED, "Failed to create message from MiniTable."},                                         \
        {REQUIRED_FIELD_MISSING, "Required field is missing, missing field: %s."},                                     \
        {BIGINT_OUT_OF_RANGE, "BigInt value out of int64/uint64 range. field: %s."},                                   \
        {NUMBER_OUT_OF_RANGE, "Number value out of int32/uint32 range. field: %s."},                                   \
        {DECODE_CREATE_OBJECT_ERROR, "Create Object failed,error is %s, type url is %s."},                             \
        {ENCODE_ERROR, "upb encode error ,error code is %d,error message is %s, type url is %s."},                     \
        {DECODE_ERROR, "upb decode error ,error code is %d,error message is %s, type url is %s."},                     \
        {UPB_MESSAGE_NEW_ERROR, "upb new message error , type url is %s."},

void PBErrorHandle(napi_env env, size_t errorCode, const char* errorMsg = "An unknown error occurred");
const char* GetErrorMsg(size_t errorCode);

void PBErrorHandleByFormat(napi_env env, size_t errorCode, ...);
}  // namespace pb_error

#endif  // TURBO_TRANS_PROTOBUF_ERROR_H

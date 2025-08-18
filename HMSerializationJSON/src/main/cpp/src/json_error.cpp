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

#include "json_error.h"
#include <unordered_map>

#define JSON_ERROR_CODE_STR_LEN 32
#define LINE_COLUMN_INFO_LEN 128
#define JSON_RETAIN_STR_INFO_LEN 512
#define JSON_ERROR_STR_SEPARATOR "\n"

using namespace json_error;

std::unordered_map<size_t, Napi_Error> NapiErrorMessages = {
    {napi_invalid_arg, {"napi_invalid_arg", "Invalid argument passed to function."}},
    {napi_object_expected, {"napi_object_expected", "Expected object but got different type."}},
    {napi_string_expected, {"napi_string_expected", "Expected string but got different type."}},
    {napi_name_expected, {"napi_name_expected", "Expected string or Symbol for property name."}},
    {napi_function_expected, {"napi_function_expected", "Expected function but got different type."}},
    {napi_number_expected, {"napi_number_expected", "Expected number but got different type."}},
    {napi_boolean_expected, {"napi_boolean_expected", "Expected boolean but got different type."}},
    {napi_array_expected, {"napi_array_expected", "Expected array but got different type."}},
    {napi_generic_failure, {"napi_generic_failure", "Unspecified generic failure."}},
    {napi_pending_exception, {"napi_pending_exception", "An exception is already pending."}},
    {napi_cancelled, {"napi_cancelled", "Asynchronous operation was cancelled."}},
    {napi_escape_called_twice, {"napi_escape_called_twice", "napi_escape_handle called twice on same handle."}},
    {napi_handle_scope_mismatch, {"napi_handle_scope_mismatch", "Handle scope mismatch detected."}},
    {napi_callback_scope_mismatch, {"napi_callback_scope_mismatch", "Callback scope mismatch detected."}},
    {napi_queue_full, {"napi_queue_full", "Work queue is full."}},
    {napi_closing, {"napi_closing", "Environment is closing and cannot complete operation."}},
    {napi_bigint_expected, {"napi_bigint_expected", "Expected BigInt but got different type."}},
    {napi_date_expected, {"napi_date_expected", "Expected Date object but got different type."}},
    {napi_arraybuffer_expected, {"napi_arraybuffer_expected", "Expected ArrayBuffer but got different type."}},
    {napi_detachable_arraybuffer_expected,
     {"napi_detachable_arraybuffer_expected", "Expected detachable ArrayBuffer."}},
    {napi_would_deadlock, {"napi_would_deadlock", "Operation would cause deadlock."}},
    {napi_create_ark_runtime_too_many_envs,
     {"napi_create_ark_runtime_too_many_envs", "Exceeded maximum allowed environments."}},
    {napi_create_ark_runtime_only_one_env_per_thread,
     {"napi_create_ark_runtime_only_one_env_per_thread", "Only one environment per thread allowed."}},
    {napi_destroy_ark_runtime_env_not_exist,
     {"napi_destroy_ark_runtime_env_not_mnexist", "Environment does not exist for destruction."}},
    {napi_param_number_error, {"napi_param_number_error", "Native input param number error."}},
    {napi_param_type_error, {"napi_param_type_error", "Expected param type error."}},
};

std::unordered_map<size_t, Napi_Error> YYJSONErrorMessages = {
    {YYJSON_CREATE_STATE_FAILED, {"YYJSON_CREATE_STATE_FAILED", "Create yyjson_incr_state failed."}},
    {YYJSON_CREATE_DOC_FAILED, {"YYJSON_CREATE_DOC_FAILED", "Create yyjson_doc failed."}},
    {YYJSON_DOC_TO_JSON_ERROR, {"YYJSON_DOC_TO_JSON_ERROR", "Write a document to JSON string failed."}},
};

void json_error::handleNapiError(napi_env env, size_t err) {
    if (err != napi_ok) {
        napi_throw_error(env, NapiErrorMessages[err].code, NapiErrorMessages[err].msg);
    }
}

void json_error::handleYYJSONError(napi_env env, size_t err) {
    napi_throw_error(env, YYJSONErrorMessages[err].code, YYJSONErrorMessages[err].msg);
}

void json_error::JsonThrowHandle(napi_env env, JsonErrorCode errorCode, const char *jsonStr, size_t jsonStrLen,
                                 yyjson_read_err &err) {
    char errorCodeStr[JSON_ERROR_CODE_STR_LEN] = {'\0'};
    sprintf(errorCodeStr, "%d", errorCode);

    std::string str = err.msg;
    if ((jsonStr != nullptr) && (jsonStrLen != 0)) {
        size_t line = 0, col = 0, chr = 0;
        if (yyjson_locate_pos(jsonStr, jsonStrLen, err.pos, &line, &col, &chr)) {
            char lineColumnStr[LINE_COLUMN_INFO_LEN] = {'\0'};
            sprintf(lineColumnStr, "error at:(line:%lu, column:%lu)", line, col);
            str += JSON_ERROR_STR_SEPARATOR;
            str += lineColumnStr;
        }
        if (err.pos < jsonStrLen) {
            char retainJsonStr[JSON_RETAIN_STR_INFO_LEN] = {'\0'};
            strncpy(retainJsonStr, jsonStr + err.pos, JSON_RETAIN_STR_INFO_LEN - 1);
            str += JSON_ERROR_STR_SEPARATOR;
            str += retainJsonStr;
        }
    }

    napi_throw_error(env, errorCodeStr, str.c_str());
}

void json_error::JsonThrowHandle(napi_env env, JsonErrorCode errorCode, const std::string &errorDescStr) {
    char errorCodeStr[JSON_ERROR_CODE_STR_LEN] = {'\0'};
    sprintf(errorCodeStr, "%d", errorCode);

    napi_throw_error(env, errorCodeStr, errorDescStr.c_str());
}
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

#include "yyjson.h"
#include <napi/native_api.h>
#include <string>

namespace json_error {
/**
 * napi侧错误码
 */
typedef enum {
    napi_param_number_error = 25,
    napi_param_type_error,
} napi_errno;

/**
 * yyjson侧错误码
 */
typedef enum {
    YYJSON_CREATE_STATE_FAILED = 15,
    YYJSON_CREATE_DOC_FAILED,
    YYJSON_DOC_TO_JSON_ERROR,
} yyjson_errno;

struct Napi_Error {
    const char *code;
    const char *msg;
};

void handleNapiError(napi_env env, size_t err);

void handleYYJSONError(napi_env env, size_t err);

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

void JsonThrowHandle(napi_env env, JsonErrorCode errorCode, const char *jsonStr, size_t jsonStrLen,
                     yyjson_read_err &err);

void JsonThrowHandle(napi_env env, JsonErrorCode errorCode, const std::string &errorDescStr);

} // namespace json_error

#endif // HMSERIALIZATION_ERROR_H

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

constexpr size_t JSON_ERROR_CODE_STR_LEN = 32;
constexpr size_t LINE_COLUMN_INFO_LEN = 128;
constexpr size_t JSON_RETAIN_STR_INFO_LEN = 512;
constexpr char* JSON_ERROR_STR_SEPARATOR = "\n";

void json_error::JsonThrowHandle(napi_env env, JsonErrorCode errorCode, const char *jsonStr, size_t jsonStrLen,
                                 yyjson_read_err &err)
{
    char errorCodeStr[JSON_ERROR_CODE_STR_LEN] = {'\0'};
    sprintf(errorCodeStr, "%d", errorCode);

    std::string str = err.msg;
    if ((jsonStr != nullptr) && (jsonStrLen != 0)) {
        size_t line = 0;
        size_t col = 0;
        size_t chr = 0;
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

void json_error::JsonThrowHandle(napi_env env, JsonErrorCode errorCode, const std::string &errorDescStr)
{
    char errorCodeStr[JSON_ERROR_CODE_STR_LEN] = {'\0'};
    sprintf(errorCodeStr, "%d", errorCode);

    napi_throw_error(env, errorCodeStr, errorDescStr.c_str());
}

std::string json_error::getErrorMsgByYYJSONReadErr(const char *jsonStr, size_t jsonStrLen, yyjson_read_err &err)
{
    std::string str = (err).msg;
    if (((jsonStr) != nullptr) && ((jsonStrLen) != 0)) {
        size_t line = 0;
        size_t col = 0;
        size_t chr = 0;
        if (yyjson_locate_pos((jsonStr), (jsonStrLen), (err).pos, &line, &col, &chr)) {
            char lineColumnStr[JSON_RETAIN_STR_INFO_LEN] = {'\0'};
            sprintf(lineColumnStr, ". Error at: (line:%lu, column:%lu). ", line, col);
            str += lineColumnStr;
        }
        if ((err).pos < (jsonStrLen)) {
            char retainJsonStr[JSON_RETAIN_STR_INFO_LEN] = {'\0'};
            strncpy(retainJsonStr, (jsonStr) + (err).pos, JSON_RETAIN_STR_INFO_LEN - 1);
            str += "First Error Character: ";
            str += retainJsonStr;
            str += ".";
        }
    }
    return str;
}
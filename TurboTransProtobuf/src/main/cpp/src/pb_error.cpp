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

#include "pb_error.h"
#include <unordered_map>
#include "securec.h"
using namespace pb_error;

#define PB_ERROR_CODE_STR_LEN 256
#define PB_ERROR_STR_MAX_LEN  1024

static std::unordered_map<size_t, const char*> g_pbErrorMessages = {
    PB_ERROR_INFORMATION
};

void pb_error::PBErrorHandle(napi_env env, size_t errorCode, const char *errorMsg)
{
    char errorCodeStr[PB_ERROR_CODE_STR_LEN] = {'\0'};
    if (sprintf_s(errorCodeStr, PB_ERROR_CODE_STR_LEN, "%d", errorCode + PB_NAPI_ERROR_CODE_OFFSET) == -1) {
        napi_throw_error(env, PB_SPRINTF_S_ERROR_STR_SEPARATOR,
                         g_pbErrorMessages.find(SPRINTF_S_ERROR)->second);
    } else {
        auto messageIter = g_pbErrorMessages.find(errorCode);
        if (messageIter != g_pbErrorMessages.end()) {
            napi_throw_error(env, errorCodeStr, messageIter->second);
        } else {
            napi_throw_error(env, errorCodeStr, errorMsg);
        }
    }
}

const char* pb_error::GetErrorMsg(size_t errorCode)
{
    auto messageIter = g_pbErrorMessages.find(errorCode);
    if (messageIter != g_pbErrorMessages.end()) {
        return messageIter->second;
    } else {
        return "";
    }
}

void pb_error::PBErrorHandleByFormat(napi_env env, size_t errorCode, ...)
{
    char errorCodeStr[PB_ERROR_CODE_STR_LEN] = {'\0'};
    if (sprintf_s(errorCodeStr, PB_ERROR_CODE_STR_LEN, "%d", errorCode + PB_NAPI_ERROR_CODE_OFFSET) == -1) {
        napi_throw_error(env, PB_SPRINTF_S_ERROR_STR_SEPARATOR,
                         g_pbErrorMessages.find(SPRINTF_S_ERROR)->second);
    } else {
        auto messageIter = g_pbErrorMessages.find(errorCode);
        if (messageIter != g_pbErrorMessages.end()) {
            va_list args;
            char errBuffer[PB_ERROR_STR_MAX_LEN] = {0};
            va_start(args, messageIter->second);
            int msg_len = vsnprintf(errBuffer, sizeof(errBuffer), messageIter->second, args);
            va_end(args);
            if (msg_len < 0) {
                napi_throw_error(env, errorCodeStr, "Format string too long or format invalid.");
            } else {
                napi_throw_error(env, errorCodeStr, errBuffer);
            }
        } else {
            napi_throw_error(env, errorCodeStr, "An unknown error occurred.");
        }
    }
}

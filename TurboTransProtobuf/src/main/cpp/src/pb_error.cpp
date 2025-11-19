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
#include <cstdarg>
#include "securec.h"

namespace pb_error {

// Constants for error message formatting
constexpr size_t PB_ERROR_CODE_STR_LEN = 256;
constexpr size_t PB_ERROR_STR_MAX_LEN = 1024;

// Global map storing error code to error message mappings
static std::unordered_map<size_t, const char*> g_pbErrorMessages = {
    PB_ERROR_INFORMATION
};

/**
 * @brief Handles protocol buffer errors by throwing a NAPI error
 * 
 * This function formats the error code with the appropriate error message and throws
 * a NAPI error to the JavaScript side. It adds the PB_NAPI_ERROR_CODE_OFFSET to the
 * error code to distinguish it from NAPI internal errors.
 * 
 * @param env NAPI environment pointer
 * @param errorCode The protocol buffer error code
 * @param errorMsg The error message to display if no specific message is found for the error code
 */
void PBErrorHandle(napi_env env, size_t errorCode, const char *errorMsg)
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

/**
 * @brief Retrieves the error message for a given error code
 * 
 * This function looks up the error message associated with the specified error code
 * in the global error message map.
 * 
 * @param errorCode The protocol buffer error code
 * @return const char* The error message, or empty string if not found
 */
const char* GetErrorMsg(size_t errorCode)
{
    auto messageIter = g_pbErrorMessages.find(errorCode);
    if (messageIter != g_pbErrorMessages.end()) {
        return messageIter->second;
    } else {
        return "";
    }
}

/**
 * @brief Handles protocol buffer errors with formatted error messages
 * 
 * This function handles errors by formatting a custom error message using variable arguments
 * and then throwing a NAPI error. It adds the PB_NAPI_ERROR_CODE_OFFSET to the error code
 * to distinguish it from NAPI internal errors.
 * 
 * @param env NAPI environment pointer
 * @param errorCode The protocol buffer error code
 * @param ... Variable arguments for error message formatting
 */
void PBErrorHandleByFormat(napi_env env, size_t errorCode, ...)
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

}  // namespace pb_error

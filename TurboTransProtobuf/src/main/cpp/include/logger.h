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

#ifndef TURBO_TRANS_LOGGER_H
#define TURBO_TRANS_LOGGER_H
#include <string>
#include "hilog/log.h"
#include "pb_error.h"
#include <cstdint>
namespace turbo_trans {
namespace logger {

#define PROTOBUF_TAG "TURBO_TRANS_PROTOBUF_TAG"
#define APP_LOG_DOMAIN 0x00D00

void ProtobufErrorLog(LogLevel loglevel, const char *filename, const char *format, ...);
template <typename... Args>
void ProtobufLog(LogLevel loglevel, const char *filename, int32_t line, int32_t error_code, Args &&...args) 
{
    if (filename == nullptr) {
        filename = "<unknown>";
    }
    turbo_trans::logger::ProtobufErrorLog(loglevel, filename, pb_error::GetErrorMsg(error_code), line,
                                          error_code + PB_NAPI_ERROR_CODE_OFFSET, std::forward<Args>(args)...);
}

#define LOG_E(error_code, arg...)                                                                                      \
    turbo_trans::logger::ProtobufLog(LOG_ERROR, __FILE_NAME__, __LINE__, error_code, ##arg)

#define LOGE(...) ((void)OH_LOG_Print(LOG_APP, LOG_ERROR, APP_LOG_DOMAIN, PROTOBUF_TAG, __VA_ARGS__))
#define LOGI(...) ((void)OH_LOG_Print(LOG_APP, LOG_INFO, APP_LOG_DOMAIN, PROTOBUF_TAG, __VA_ARGS__))
#define LOGW(...) ((void)OH_LOG_Print(LOG_APP, LOG_WARN, APP_LOG_DOMAIN, PROTOBUF_TAG, __VA_ARGS__))
#define LOGD(...) ((void)OH_LOG_Print(LOG_APP, LOG_DEBUG, APP_LOG_DOMAIN, PROTOBUF_TAG, __VA_ARGS__))
} // namespace logger
} // namespace turbo_trans


#endif // TURBO_TRANS_LOGGER_H

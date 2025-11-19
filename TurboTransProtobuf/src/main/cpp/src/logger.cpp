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

#include "logger.h"
#include "hilog/log.h"
#include <cstdarg>
#include <string>

namespace turbo_trans {
namespace logger {

/**
 * @brief Logs a protobuf-related error message with formatted output
 * 
 * This function provides a centralized logging mechanism for protobuf-related
 * errors, formatting the output with source file information and error code.
 * The log message includes the filename, line number, error code, and the
 * formatted error message.
 * 
 * @param loglevel Log level for the message (determines priority in logging)
 * @param filename Source file name where the error occurred (usually __FILE__)
 * @param format Format string for the error message (printf-style)
 * @param ... Variable arguments for the format string
 */
void ProtobufErrorLog(LogLevel loglevel, const char *filename, const char *format, ...) {
    va_list arg;
    va_start(arg, format);
    
    // Format the log message with source file information and error code
    std::string full_format = "[" + std::string(filename) + ":%{public}d] code:%{public}d msg: " + format;
    
    // Output the formatted log message using HarmonyOS logging system
    OH_LOG_VPrint(LOG_APP, loglevel, LOG_DOMAIN, PROTOBUF_TAG, full_format.c_str(), arg);
    
    va_end(arg);
}

}  // namespace logger
}  // namespace turbo_trans

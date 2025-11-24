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

#ifndef TURBO_TRANS_ARKTS_GENERATE_LOG_H
#define TURBO_TRANS_ARKTS_GENERATE_LOG_H

#include <iostream>
#include <string>

#include "arkts_generator_options.h"

namespace google {
namespace protobuf {
namespace compiler {
namespace arkts {

class ArkTSGeneratorLogger {
public:
    static void Log(const std::string& message, const std::string& function, int line, int logLevel);
};

/**
 * 打印日志信息。
 * @param message
 * @param function
 * @param line
 */
void Log(const std::string& message, const char* function = __builtin_FUNCTION(), int line = __builtin_LINE());

/**
 * 打印调试日志信息，仅在调试模式下输出。
 * @param message
 * @param function
 * @param line
 */
void DebugLog(const std::string& message, const char* function = __builtin_FUNCTION(), int line = __builtin_LINE());

}  // namespace arkts
}  // namespace compiler
}  // namespace protobuf
}  // namespace google

#endif  // TURBO_TRANS_ARKTS_GENERATE_LOG_H

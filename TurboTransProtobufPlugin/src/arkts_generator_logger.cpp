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

#include "arkts_generator_logger.h"

namespace google {
namespace protobuf {
namespace compiler {
namespace arkts {

void ArkTSGeneratorLogger::Log(const std::string& message, const std::string& function, int line, int logLevel)
{
    if (g_options.logPattern < logLevel) {
        return;
    }
    
    // 设置固定宽度，对齐打印信息
    const int functionWidth = 20;
    const int lineWidth = 15;
    
    switch (logLevel) {
        case GeneratorOptions::DefaultLog: {
            std::cerr << message << std::endl;
            break;
        }
        case GeneratorOptions::Debug: {
            std::cerr << "[DEBUG] "
                << std::left << std::setw(functionWidth) << function
                << std::left << std::setw(lineWidth) << (" : Line " + std::to_string(line))
                << message << std::endl;
            break;
        }
        default:
            break;
    }
}

void Log(const std::string& message, const char* function, int line)
{
    ArkTSGeneratorLogger::Log(message, function, line, GeneratorOptions::DefaultLog);
}

void DebugLog(const std::string& message, const char* function, int line)
{
    ArkTSGeneratorLogger::Log(message, function, line, GeneratorOptions::Debug);
}

} // namespace arkts
} // namespace compiler
} // namespace protobuf
} // namespace google
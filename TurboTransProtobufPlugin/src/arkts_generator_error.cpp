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

#include "arkts_generator_error.h"

namespace google {
namespace protobuf {
namespace compiler {
namespace arkts {

void ArkTSGeneratorError::ThrowFromCode(int code, const std::string& extraMessage)
{
    std::string finalMessage;

    // 获取默认消息
    auto it = g_error_code_message.find(code);
    if (it != g_error_code_message.end()) {
        finalMessage = it->second;
    } else {
        finalMessage = "Unknown error";
    }

    // 拼接额外消息（如果有的话）
    if (!extraMessage.empty()) {
        finalMessage += " " + extraMessage;
    }

    throw ArkTSGeneratorError(code, finalMessage);
}

}  // namespace arkts
}  // namespace compiler
}  // namespace protobuf
}  // namespace google
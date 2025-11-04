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

#ifndef TURBO_TRANS_ARKTS_GENERATOR_ERROR_H
#define TURBO_TRANS_ARKTS_GENERATOR_ERROR_H

#include <string>
#include <unordered_map>

namespace google {
namespace protobuf {
namespace compiler {
namespace arkts {

// 错误码
// 标准异常
const int ERROR_STD_EXCEPTION   = 6000;
// 未知异常
const int ERROR_UNKNOWN         = 6001;
// Sendable异常
const int ERROR_SENDABLE_NESTED = 6002;
// TreeNode添加异常
const int ERROR_TREE_NODE_ADD   = 6003;
// 处理到未知字段
const int ERROR_UNKNOWN_FIELD   = 6004;

inline const std::unordered_map<int, std::string> g_error_code_message = {
    {ERROR_UNKNOWN, "Unknown exception occurred."},
    {ERROR_STD_EXCEPTION, "Unexpected standard exception occurred."},
    {ERROR_SENDABLE_NESTED, "The 'Sendable' annotation cannot be applied to nested types."},
    {ERROR_TREE_NODE_ADD, "Failed to add a node to the tree."},
    {ERROR_UNKNOWN_FIELD, "Encountered an unknown field."},
};

/**
 * 异常信息类，含错误码（code_）与详细错误信息（message_）。
 */
class ArkTSGeneratorError : public std::exception {
public:
    ArkTSGeneratorError(int code, const std::string& message) : code_(code), message_(message) {}
    
    /**
     * 根据错误码抛出 ArkTSGeneratorError 异常，可选附加信息拼接到默认消息后。
     * @param code
     * @param extraMessage
     * @return
     */
    static void ThrowFromCode(int code, const std::string& extraMessage = "");
    
    int Code() const noexcept
    {
        return code_;
    }
    
    const std::string& Message() const noexcept
    {
        return message_;
    }

private:
    int code_;
    std::string message_;
};

} // namespace arkts
} // namespace compiler
} // namespace protobuf
} // namespace google


#endif // TURBO_TRANS_ARKTS_GENERATOR_ERROR_H

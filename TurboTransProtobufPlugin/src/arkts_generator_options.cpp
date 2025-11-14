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

#include "arkts_generator_options.h"
#include "arkts_generator_logger.h"

namespace google {
namespace protobuf {
namespace compiler {
namespace arkts {

/**
 * 全局选项
 */
GeneratorOptions g_options;

/**
 * 命名模式 映射表
 */
static const std::unordered_map<std::string, GeneratorOptions::NamingPattern> g_name_pattern = {
    {"DefaultPattern", GeneratorOptions::DefaultPattern},
    {"CamelCase", GeneratorOptions::CamelCase}
};

/**
 * 日志级别 映射表
 */
static const std::unordered_map<std::string, GeneratorOptions::LogPattern> g_log_pattern = {
    {"DefaultLog", GeneratorOptions::DefaultLog},
    {"Debug", GeneratorOptions::Debug}
};
/**
 * 方法映射表
 */
static const std::unordered_map<std::string, GenerateFunc> g_generate_function = {
    {"create", CREATE},      {"encode", ENCODE}, {"decode", DECODE},           {"fromObject", FROM_OBJECT},
    {"toObject", TO_OBJECT}, {"verify", VERIFY}, {"getTypeUrl", GET_TYPE_URL},
};

/**
 * 全局选项处理映射表，用于解析命令行或配置选项。
 */
static const std::unordered_map<std::string,
                                std::function<bool(GeneratorOptions &, const std::string &, std::string *)>>
    g_optionHandlers = {

        {"namePattern",
         [](GeneratorOptions &opts, const std::string &value, std::string *error) -> bool {
             auto it = g_name_pattern.find(value);
             if (it != g_name_pattern.end()) {
                 opts.namePattern = it->second;
                 return true;
             } else {
                 *error = "Unexpected option value for namePattern: " + value;
                 return false;
             }
         }},
        {"sendable",
         [](GeneratorOptions &opts, const std::string &value, std::string *error) -> bool {
             if (value == "true") {
                 opts.sendable = true;
                 return true;
             } else if (value == "false") {
                 opts.sendable = false;
                 return true;
             } else {
                 *error = "Unexpected option value for sendable: " + value;
                 return false;
             }
         }},
        {"logPattern",
         [](GeneratorOptions &opts, const std::string &value, std::string *error) -> bool {
             auto it = g_log_pattern.find(value);
             if (it != g_log_pattern.end()) {
                 opts.logPattern = it->second;
                 return true;
             } else {
                 *error = "Unexpected option value for logPattern: " + value;
                 return false;
             }
         }},
        {"generateFunctions", [](GeneratorOptions &opts, const std::string &value, std::string *error) -> bool {
            google::protobuf::compiler::arkts::Log("begin name is "+value);
             auto process = [&opts, &error](const std::string &sub) -> bool { 
                 auto it = g_generate_function.find(sub); 
                 if (it != g_generate_function.end()) {
                     opts.generateFuncSet.insert(it->second);
                     return true;
                 } else {
                     if (error != nullptr) {
                         *error = "Unexpected option value for generateFunctions: " + sub; 
                     }
                     return false;
                 }
             };

             size_t pos = 0;
             size_t comma_pos;
             opts.generateFuncSet.clear();
             while ((comma_pos = value.find('&', pos)) != std::string::npos) {
                 std::string sub = value.substr(pos, comma_pos - pos); 
             google::protobuf::compiler::arkts::Log("function name is "+sub);
                 bool res = process(sub);
                 if (!res) {
                     return false;
                 }
                 pos = comma_pos + 1;
             }

             std::string last_sub = value.substr(pos);
        google::protobuf::compiler::arkts::Log("function name is "+last_sub);
             bool res = process(last_sub);
             if (!res) {
                 return false;
             }

             return true; 
         }}
};

bool GeneratorOptions::ParseFromOptions(const std::vector<std::pair<std::string, std::string>>& options,
                                        std::string* error)
{
    for (const auto& [key, value] : options) {
        auto it = g_optionHandlers.find(key);
        if (it != g_optionHandlers.end()) {
            if (!it->second(*this, value, error)) {
                return false;
            }
        } else {
            *error = "Unknown option: " + key;
            return false;
        }
    }
    return true;
}

} // namespace arkts
} // namespace compiler
} // namespace protobuf
} // namespace google
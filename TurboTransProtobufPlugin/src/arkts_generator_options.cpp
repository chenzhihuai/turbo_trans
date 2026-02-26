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
    {"DefaultPattern", GeneratorOptions::DefaultPattern}, {"CamelCase", GeneratorOptions::CamelCase}};

/**
 * 日志级别 映射表
 */
static const std::unordered_map<std::string, GeneratorOptions::LogPattern> g_log_pattern = {
    {"DefaultLog", GeneratorOptions::DefaultLog}, {"Debug", GeneratorOptions::Debug}};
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
        {"packageOption",
         [](GeneratorOptions &opts, const std::string &value, std::string *error) -> bool {
            std::string processedValue = value;
            std::istringstream iss(processedValue);
            std::string item;
            std::vector<std::pair<std::string, std::string>> parsedPairs;
            // 分隔符为分号';'
            while (std::getline(iss, item, ';')) {
                 // 去除项中的空格
                item.erase(std::remove_if(item.begin(), item.end(), ::isspace), item.end());
                if (item.empty()) {
                    if (error) *error = "Empty item in packageOption";
                    return false;
                }
                // 按冒号分割键值对
                size_t colonPos = item.find(':');
                if (colonPos == std::string::npos) {
                    if (error) *error = "Invalid format in packageOption: missing colon";
                    return false;
                }
                std::string protoFile = item.substr(0, colonPos);
                std::string packageName = item.substr(colonPos + 1);
                // 验证 protoFile 是否以 .proto 结尾
                if (protoFile.size() < 6 || protoFile.substr(protoFile.size() - 6) != ".proto") {
                    if (error) {
                        *error = "Invalid protoFile format: " + protoFile;
                    }
                    return false;
                }
                // 验证 packageName 是否符合命名规则
                if (!g_options.ValidatePackageName(packageName, error)) {
                    return false;
                }
                parsedPairs.emplace_back(protoFile, packageName);
            }
            // 将解析结果存入 packageOption
            for (const auto &pair : parsedPairs) {
                opts.packageOption[pair.first] = pair.second;
            }
            return true;
         }},
        {"enableFunctions", [](GeneratorOptions &opts, const std::string &value, std::string *error) -> bool {
             auto process = [&opts, &error](const std::string &sub) -> bool {
                 auto it = g_generate_function.find(sub);
                 if (it != g_generate_function.end()) {
                     opts.generateFuncSet.insert(it->second);
                     return true;
                 } else {
                     if (error != nullptr) {
                         *error = "Unexpected option value for enableFunctions: " + sub;
                     }
                     return false;
                 }
             };

             size_t pos = 0;
             size_t comma_pos;
             opts.generateFuncSet.clear();
             while ((comma_pos = value.find('&', pos)) != std::string::npos) {
                 std::string sub = value.substr(pos, comma_pos - pos);
                 bool res = process(sub);
                 if (!res) {
                     return false;
                 }
                 pos = comma_pos + 1;
             }

             std::string last_sub = value.substr(pos);
             bool res = process(last_sub);
             if (!res) {
                 return false;
             }

             return true;
         }}};

bool GeneratorOptions::ParseFromOptions(const std::vector<std::pair<std::string, std::string>> &options,
                                        std::string *error)
{
    for (const auto &[key, value] : options) {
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

bool GeneratorOptions::ValidatePackageName(const std::string &packageName, std::string *error) {
    // 1. 检查是否为空
    if (packageName.empty()) {
        if (error) *error = "Empty package name";
        return false;
    }
    // 2. 分隔点分隔的标识符
    std::vector<std::string> parts;
    std::istringstream iss(packageName);
    std::string part;
    while (std::getline(iss, part, '.')) {
        if (part.empty()) {
            if (error) *error = "Invalid package name: empty part";
            return false;
        }
        parts.push_back(part);
    }
    // 3. 验证每个标识符
    for (const auto &part : parts) {
        // 检查是否以数字开头
        if (std::isdigit(part[0])) {
            if (error) *error = "Invalid package name: part starts with digit";
            return false;
        }
        // 检查是否包含大写字母
        if (std::any_of(part.begin(), part.end(), [](char c) {
            return std::isupper(c);
        })) {
            if (error) *error = "Invalid package name: contains uppercase letter";
            return false;
        }
        // 检查是否包含连字符
        if (std::any_of(part.begin(), part.end(), [](char c) {
            return c == '-';
        })) {
            if (error) *error = "Invalid package name: contains hyphen";
            return false;
        }
        // 最后检查是否只包含小写字母、数字和下划线（覆盖所有非法字符）
        if (!std::all_of(part.begin(), part.end(), [](char c) {
            return std::islower(c) || std::isdigit(c) || c == '_';
        })) {
            if (error) *error = "Invalid package name: contains invalid characters";
            return false;
        }
    }
    return true;
}

}  // namespace arkts
}  // namespace compiler
}  // namespace protobuf
}  // namespace google
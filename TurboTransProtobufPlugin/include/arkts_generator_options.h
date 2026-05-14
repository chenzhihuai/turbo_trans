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

#ifndef TURBO_TRANS_ARKTS_GENERATOR_OPTIONS_H
#define TURBO_TRANS_ARKTS_GENERATOR_OPTIONS_H

#include <google/protobuf/compiler/code_generator.h>
#include <google/protobuf/compiler/scc.h>

#include <set>
#include <string>

namespace google {
namespace protobuf {
namespace compiler {
namespace arkts {

enum GenerateFunc {
    CREATE,        // create
    ENCODE,        // encode
    DECODE,        // decode
    FROM_OBJECT,   // fromObject
    TO_OBJECT,     // toObject
    VERIFY,        // verify
    GET_TYPE_URL,  // getTypeUrl
};

struct GeneratorOptions {
    // 命名模式
    enum NamingPattern {
        DefaultPattern,  // 默认命名模式
        CamelCase        // 驼峰命名模式
    } namePattern;

    // sendable 注解开关
    bool sendable;

    // 日志级别
    enum LogPattern {
        DefaultLog,  // 默认日志级别
        Debug        // 调试日志级别
    } logPattern;

    std::set<GenerateFunc> generateFuncSet;

    std::map<std::string, std::string> packageOption;

    // 构造函数
    GeneratorOptions()
        : namePattern(NamingPattern::DefaultPattern),  // 默认为默认命名模式
          sendable(true),                              // 默认开启 sendable 注解
          logPattern(LogPattern::DefaultLog),          // 默认日志级别为默认
          generateFuncSet({CREATE, ENCODE, DECODE, FROM_OBJECT, TO_OBJECT, VERIFY, GET_TYPE_URL}),  // 默认所有的函数都会生成
          packageOption()
    {}

    /**
     * 解析命令行选项
     * @param options
     * @param error
     * @return
     */
    bool ParseFromOptions(const std::vector<std::pair<std::string, std::string>> &options, std::string *error);

    bool ValidatePackageName(const std::string &packageName, std::string *error);
};

/**
 * 全局选项
 */
extern GeneratorOptions g_options;

}  // namespace arkts
}  // namespace compiler
}  // namespace protobuf
}  // namespace google

#endif  // TURBO_TRANS_ARKTS_GENERATOR_OPTIONS_H

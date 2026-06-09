/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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

#include "protobuf_rpc.h"
#include <algorithm>
#include <iostream>
#include <sstream>
#include <cstring>

static void LogMethodInfo(const char* serviceName, const char* packageName,
                          int methodCount, const MethodInfo* methods)
{
    std::cerr << "========== GenerateServiceDefinition 被调用 ==========" << std::endl;
    std::cerr << "serviceName: " << (serviceName ? serviceName : "nullptr") << std::endl;
    std::cerr << "packageName: " << (packageName ? packageName : "nullptr") << std::endl;
    std::cerr << "methodCount: " << methodCount << std::endl;
    std::cerr << "methods: " << (methods ? "valid pointer" : "nullptr") << std::endl;
    if (methods && methodCount > 0) {
        for (int i = 0; i < methodCount; ++i) {
            std::cerr << "  method[" << i << "]:" << std::endl;
            std::cerr << "    name: " << (methods[i].name ? methods[i].name : "nullptr")
                      << std::endl;
            std::cerr << "    inputType: "
                      << (methods[i].inputType ? methods[i].inputType : "nullptr")
                      << std::endl;
            std::cerr << "    outputType: "
                      << (methods[i].outputType ? methods[i].outputType : "nullptr")
                      << std::endl;
            std::cerr << "    clientStreaming: " << methods[i].clientStreaming << std::endl;
            std::cerr << "    serverStreaming: " << methods[i].serverStreaming << std::endl;
        }
    }
    std::cerr << "====================================================" << std::endl;
}

static void GenerateMethodSignature(std::ostringstream& oss, const MethodInfo& method)
{
    std::string methodName = method.name;
    std::string inputType = method.inputType;
    std::string outputType = method.outputType;

    oss << "  ";

    if (!method.clientStreaming && !method.serverStreaming) {
        oss << methodName << "(request: " << inputType << "): Promise<"
            << outputType << ">;\n";
    } else if (!method.clientStreaming && method.serverStreaming) {
        oss << methodName << "(request: " << inputType << "): AsyncIterable<"
            << outputType << ">;\n";
    } else if (method.clientStreaming && !method.serverStreaming) {
        oss << methodName << "(request: AsyncIterable<" << inputType
            << ">): Promise<" << outputType << ">;\n";
    } else {
        oss << methodName << "(request: AsyncIterable<" << inputType
            << ">): AsyncIterable<" << outputType << ">;\n";
    }
}

static char* AllocateStringBuffer(const std::string& result)
{
    char* buffer = new char[result.size() + 1];
    std::copy(result.begin(), result.end(), buffer);
    buffer[result.size()] = '\0';
    return buffer;
}

extern "C"
{
EXPORT char* GenerateImports()
{
    std::ostringstream oss;
    oss << "// Auto-generated Service Interface\n\n";

    std::string result = oss.str();
    return AllocateStringBuffer(result);
}

EXPORT char* GenerateServiceDefinition(
    const char* serviceName,
    const char* packageName,
    int methodCount,
    const MethodInfo* methods
)
{
    LogMethodInfo(serviceName, packageName, methodCount, methods);

    if (!serviceName || methodCount < 0 || !methods) {
        return nullptr;
    }

    std::ostringstream oss;
    std::string service = serviceName;

    oss << "export interface " << service << " {\n";

    for (int i = 0; i < methodCount; ++i) {
        GenerateMethodSignature(oss, methods[i]);
    }

    oss << "}\n";

    std::string result = oss.str();
    std::cerr << "✅ GenerateServiceDefinition 执行成功，生成 "
              << result.size() << " 字节" << std::endl;
    return AllocateStringBuffer(result);
}

EXPORT void FreeGeneratedString(char* str)
{
    if (str) {
        delete[] str;
    }
}
}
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

#ifndef PROTOBUF_RPC_H
#define PROTOBUF_RPC_H

#include <string>

#ifdef _WIN32
#define EXPORT __declspec(dllexport)
#else
#define EXPORT
#endif

#ifdef __cplusplus
extern "C" {
#endif

typedef struct MethodInfo {
    const char* name;
    const char* inputType;
    const char* outputType;
    int clientStreaming;
    int serverStreaming;
} MethodInfo;

EXPORT char* GenerateImports();

EXPORT char* GenerateServiceDefinition(
    const char* serviceName,
    const char* packageName,
    int methodCount,
    const MethodInfo* methods
);

EXPORT void FreeGeneratedString(char* str);

#ifdef __cplusplus
}
#endif

#endif
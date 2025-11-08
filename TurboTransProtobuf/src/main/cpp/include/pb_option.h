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

#ifndef TURBO_TRANS_PB_OPTION_H
#define TURBO_TRANS_PB_OPTION_H

#include <map>
#include <string>
#include <napi/native_api.h>

using namespace std;

class PBMessageOption {
public:
    bool OptionHandle(napi_env env, napi_value napiGeneratorOption);
    std::string GetNameByAlias(std::string alias);
    std::string GetAliasByName(std::string name);
    bool GetSendableFlag();
    bool SetFunRef(napi_env env, napi_value callBack);
    napi_value CreateObject(napi_env env);
private:
    bool FieldInfoHandle(napi_env env, napi_value naipNameArr, napi_value napiAliasArr);
private:
    bool sendableFlag_ = true;
    napi_ref createInstanceFunRef_ = nullptr;
    map<string, string> fieldInfoMap_; // { name, alias }
};

class PBOption {
public:
    static napi_value AddFileOption(napi_env env, napi_callback_info info);
    static bool GetNameByAlias(std::string typeUrl, std::string alias, std::string &name);
    static bool GetAliasByName(std::string typeUrl, std::string name, std::string &alias);
    static bool GetSendableFlag(std::string typeUrl);
    static napi_value CreateObject(napi_env env, std::string typeUrl);
private:
    static bool FileOptionHandle(napi_env env, napi_value fileOption);
    static bool MessageOptionHandle(napi_env env, napi_value msgOption);
private:
    static std::map<string, PBMessageOption *> fileOptionMap_; // { typeUrl, PBMessageOption * }
};

#endif // TURBO_TRANS_PB_OPTION_H

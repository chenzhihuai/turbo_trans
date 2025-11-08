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

#include "pb_option.h"
#include "hilog/log.h"
#include "pb_error.h"

#define MAX_FILED_URL_STR_LEN 128

std::map<string, PBMessageOption *> PBOption::fileOptionMap_;

bool PBMessageOption::GetSendableFlag()
{
    return this->sendableFlag_;
}

std::string PBMessageOption::GetNameByAlias(std::string alias)
{
    auto it = fieldInfoMap_.find(alias);
    if (it == fieldInfoMap_.end()) {
        return "";
    }

    return it->second;
}

std::string PBMessageOption::GetAliasByName(std::string name)
{
    for (auto it = fieldInfoMap_.begin(); it != fieldInfoMap_.end(); ++it) {
        if (it->second == name) {
            return it->first;
        }
    }

    return "";
}

bool PBMessageOption::SetFunRef(napi_env env, napi_value createInstanceFun)
{
    napi_ref createInstanceFunRef = nullptr;
    napi_status status = napi_create_reference(env, createInstanceFun, 1, &createInstanceFunRef);
    if (status != napi_ok) {
        return false;
    }
    this->createInstanceFunRef_ = createInstanceFunRef;
    return true;
}

napi_value PBMessageOption::CreateObject(napi_env env)
{
    napi_value instanceFun = nullptr;
    napi_status status = napi_get_reference_value(env, this->createInstanceFunRef_, &instanceFun);
    if (status != napi_ok) {
        return nullptr;
    }
    napi_value obj = nullptr;
    status = napi_call_function(env, nullptr, instanceFun, 0, nullptr, &obj);
    if (status != napi_ok) {
        return nullptr;
    }
    return obj;
}

bool PBMessageOption::FieldInfoHandle(napi_env env, napi_value napiNameArr, napi_value napiAliasArr)
{
    uint32_t nameCount = 0;
    uint32_t aliasCount = 0;
    napi_status status = napi_get_array_length(env, napiNameArr, &nameCount);
    napi_status aliasStatus = napi_get_array_length(env, napiAliasArr, &aliasCount);
    if ((status != napi_ok) || (aliasStatus != napi_ok) || (nameCount != aliasCount)) {
        OH_LOG_WARN(LOG_APP, "Field info handle, count get failed, nameCount:%{public}u,aliasCount:%{public}u.",
                    nameCount, aliasCount);
        return false;
    }
    for (uint32_t i = 0; i < nameCount; i++) {
        napi_value napiName = nullptr;
        napi_value napiAlias = nullptr;
        status = napi_get_element(env, napiNameArr, i, &napiName);
        aliasStatus = napi_get_element(env, napiAliasArr, i, &napiAlias);
        if ((status != napi_ok) || (aliasStatus != napi_ok)) {
            OH_LOG_INFO(LOG_APP, "Field info handle, get element failed, index:%{public}u.", i);
            continue;
        }

        size_t nameLen = 0;
        size_t aliasLen = 0;
        char nameBuf[MAX_FILED_URL_STR_LEN] = { 0 };
        char alaisBuf[MAX_FILED_URL_STR_LEN] = { 0 };
        status = napi_get_value_string_utf8(env, napiName, nameBuf, MAX_FILED_URL_STR_LEN, &nameLen);
        aliasStatus = napi_get_value_string_utf8(env, napiAlias, alaisBuf, MAX_FILED_URL_STR_LEN, &aliasLen);
        if ((status != napi_ok) || (aliasStatus != napi_ok)) {
            OH_LOG_INFO(LOG_APP, "Field info handle, get name or alias failed.");
            return false;
        }
        std::string nameStr(nameBuf);
        std::string aliasStr(alaisBuf);
        this->fieldInfoMap_[aliasStr] = nameStr;
    }

    return true;
}

bool PBMessageOption::OptionHandle(napi_env env, napi_value napiGeneratorOption)
{
    napi_value napiSendable = nullptr;
    napi_status status = napi_get_named_property(env, napiGeneratorOption, "sendable", &napiSendable);
    if (status != napi_ok) {
        OH_LOG_WARN(LOG_APP, "Option info handle, get sendable property failed.");
        return false;
    }
    bool sendableFlag = false;
    status = napi_get_value_bool(env, napiSendable, &sendableFlag);
    if (status != napi_ok) {
        OH_LOG_WARN(LOG_APP, "Option info handle, get sendable value failed.");
        return false;
    }
    this->sendableFlag_ = sendableFlag;

    napi_value napiNameArr = nullptr;
    napi_value napiAliasArr = nullptr;
    status = napi_get_named_property(env, napiGeneratorOption, "name", &napiNameArr);
    napi_status aliasStatus = napi_get_named_property(env, napiGeneratorOption, "alias", &napiAliasArr);
    if ((status != napi_ok) || (aliasStatus != napi_ok)) {
        OH_LOG_WARN(LOG_APP, "Option info handle, get name or alias property failed.");
        return false;
    }
    bool isArrayName = false;
    bool isArrayAlias = false;
    status = napi_is_array(env, napiNameArr, &isArrayName);
    aliasStatus = napi_is_array(env, napiAliasArr, &isArrayAlias);
    if ((status != napi_ok) || (aliasStatus != napi_ok) || (!isArrayName) || (!isArrayAlias)) {
        OH_LOG_WARN(LOG_APP, "Option info handle, get name or alias type type is not array.");
        return false;
    }
    bool successFlag = FieldInfoHandle(env, napiNameArr, napiAliasArr);
    if (!successFlag) {
        OH_LOG_WARN(LOG_APP, "Option info handle failed.");
        return false;
    }

    return true;
}

bool PBOption::MessageOptionHandle(napi_env env, napi_value msgOption)
{
    napi_value napiTypeUrl = nullptr;
    napi_status status = napi_get_named_property(env, msgOption, "typeUrl", &napiTypeUrl);
    if (status != napi_ok) {
        OH_LOG_WARN(LOG_APP, "Message option info handle, get typeUrl property failed.");
        return false;
    }
    
    napi_value createInstanceFunc = nullptr;
    status = napi_get_named_property(env, msgOption, "createInstanceFunc", &createInstanceFunc);
    if (status != napi_ok) {
        OH_LOG_WARN(LOG_APP, "Message option info handle, get createFun property failed.");
        return false;
    }

    char buf[MAX_FILED_URL_STR_LEN] = { 0 };
    size_t len = 0;
    status = napi_get_value_string_utf8(env, napiTypeUrl, buf, MAX_FILED_URL_STR_LEN, &len);
    if (status != napi_ok) {
        OH_LOG_WARN(LOG_APP, "Message option info handle, get typeUrl value failed.");
        return false;
    }

    PBMessageOption *msgOptionObj = new PBMessageOption(); // Global data, no free
    if (msgOptionObj == nullptr) {
        pb_error::PBErrorHandle(env, pb_error::OUT_OF_MEMORY, "");
        return false;
    }
    msgOptionObj->SetFunRef(env, createInstanceFunc);

    napi_value napiGeneratorOption = nullptr;
    status = napi_get_named_property(env, msgOption, "option", &napiGeneratorOption);
    if (status != napi_ok) {
        OH_LOG_WARN(LOG_APP, "Message option info handle, get option property failed.");
        delete msgOptionObj;
        return false;
    }
    if (!msgOptionObj->OptionHandle(env, napiGeneratorOption)) {
        delete msgOptionObj;
        return false;
    }

    std::string typeUrlKey(buf);
    fileOptionMap_[typeUrlKey] = msgOptionObj;

    return true;
}

bool PBOption::FileOptionHandle(napi_env env, napi_value fileOption)
{
    bool isArray = false;
    napi_status status = napi_is_array(env, fileOption, &isArray);
    if ((status != napi_ok) || (!isArray)) {
        OH_LOG_WARN(LOG_APP, "File option info handle, get file option type type is not array.");
        return false;
    }
    uint32_t len = 0;
    status = napi_get_array_length(env, fileOption, &len);
    if (status != napi_ok) {
        OH_LOG_WARN(LOG_APP, "File option info handle, count get failed, count:%{public}u", len);
        return false;
    }
    for (uint32_t i = 0; i < len; i++) {
        napi_value napiMsgOption = nullptr;
        status = napi_get_element(env, fileOption, i, &napiMsgOption);
        if (status != napi_ok) {
            OH_LOG_INFO(LOG_APP, "File option info handle, get element failed, index:%{public}u.", i);
            return false;
        }
        if (!MessageOptionHandle(env, napiMsgOption)) {
            OH_LOG_INFO(LOG_APP, "File option info handle, save data failed, index:%{public}u.", i);
            return false;
        }
    }
    return true;
}

bool PBOption::GetAliasByName(std::string typeUrl, std::string name, std::string &alias)
{
    alias = "";
    auto it = fileOptionMap_.find(typeUrl);
    if (it == fileOptionMap_.end()) {
        OH_LOG_INFO(LOG_APP, "Get alias by name, type url(%{public}s) data is not exist.", typeUrl.c_str());
        return false;
    }
    PBMessageOption *msgOption = it->second;
    if (msgOption == nullptr) {
        OH_LOG_INFO(LOG_APP, "Get alias by name, data is null.");
        return false;
    }
    alias = msgOption->GetAliasByName(name);
    if (alias == "") {
        OH_LOG_INFO(LOG_APP, "Get alias by name, data is not exist, type url:%{public}s,name:%{public}s.",
                    typeUrl.c_str(), name.c_str());
        return false;
    }
    return true;
}

bool PBOption::GetNameByAlias(std::string typeUrl, std::string alias, std::string &name)
{
    name = "";
    auto it = fileOptionMap_.find(typeUrl);
    if (it == fileOptionMap_.end()) {
        OH_LOG_INFO(LOG_APP, "Get name by alias, type url(%{public}s) data is not exist.", typeUrl.c_str());
        return false;
    }
    PBMessageOption *msgOption = it->second;
    if (msgOption == nullptr) {
        OH_LOG_INFO(LOG_APP, "Get name by alias, data is null.");
        return false;
    }
    name = msgOption->GetNameByAlias(alias);
    if (name == "") {
        OH_LOG_INFO(LOG_APP, "Get name by alias, data is not exist, type url:%{public}s,alias:%{public}s.",
                    typeUrl.c_str(), alias.c_str());
        return false;
    }
    return true;
}

bool PBOption::GetSendableFlag(std::string typeUrl)
{
    auto it = fileOptionMap_.find(typeUrl);
    if (it == fileOptionMap_.end()) {
        OH_LOG_INFO(LOG_APP, "Get sendable flag, type url(%{public}s) data is not exist.", typeUrl.c_str());
        return false;
    }

    PBMessageOption *msgOption = it->second;
    if (msgOption == nullptr) {
        OH_LOG_INFO(LOG_APP, "Get sendable flag, data is null.");
        return true;
    }

    return msgOption->GetSendableFlag();
}

napi_value PBOption::CreateObject(napi_env env, std::string typeUrl)
{
    auto it = fileOptionMap_.find(typeUrl);
    if (it == fileOptionMap_.end()) {
        OH_LOG_INFO(LOG_APP, "Create Object failed, type url:%{public}s.", typeUrl.c_str());
        return nullptr;
    }

    PBMessageOption *msgOption = it->second;
    if (msgOption == nullptr) {
        OH_LOG_INFO(LOG_APP, "Create Object failed(msgOption == nullptr), type url:%{public}s.", typeUrl.c_str());
        return nullptr;
    }
    return msgOption->CreateObject(env);
}

napi_value PBOption::AddFileOption(napi_env env, napi_callback_info info)
{
    OH_LOG_INFO(LOG_APP, "AddFileOption begin");

    size_t argc = 1;
    napi_value args[1] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);
    if (argc < 1) {
        OH_LOG_WARN(LOG_APP, "AddFileOption para is null");
        pb_error::PBErrorHandle(env, napi_invalid_arg, "");
        return nullptr;
    }

    bool successFlag = PBOption::FileOptionHandle(env, args[0]);
    napi_value result = nullptr;
    napi_status status = napi_get_boolean(env, successFlag, &result);
    if (status != napi_ok) {
        OH_LOG_WARN(LOG_APP, "AddFileOption get boolean failed");
        pb_error::PBErrorHandle(env, status, "");
        return nullptr;
    }

    return result;
}

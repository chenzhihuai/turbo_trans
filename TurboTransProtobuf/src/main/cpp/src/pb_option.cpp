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

#include <napi/native_api.h>

#include "bundle/native_interface_bundle.h"
#include "logger.h"
#include "pb_error.h"
#include "protobuf_trace.h"

// Constants
constexpr size_t MAX_FILED_URL_STR_LEN = 128;

// Global file option map
std::map<std::string, PBMessageOption *> PBOption::fileOptionMap_;
// Global main thread id
pthread_t PBOption::mainThreadId_ = -1;

// ============ PBMessageOption Class Implementation ============

/**
 * @brief Gets the sendable flag for this message option
 *
 * @return bool True if the message is sendable, false otherwise
 */
bool PBMessageOption::GetSendableFlag()
{
    return sendableFlag_;
}

/**
 * @brief Gets the field name by its alias
 *
 * Looks up the field name associated with the given alias in the field info map.
 *
 * @param alias The field alias to look up
 * @return std::string The field name, or empty string if not found
 */
std::string PBMessageOption::GetNameByAlias(std::string alias)
{
    auto it = fieldInfoMap_.find(alias);
    if (it == fieldInfoMap_.end()) {
        return "";
    }

    return it->second;
}

/**
 * @brief Gets the field alias by its name
 *
 * Searches through the field info map to find the alias associated with the given name.
 *
 * @param name The field name to look up
 * @return std::string The field alias, or empty string if not found
 */
std::string PBMessageOption::GetAliasByName(std::string name)
{
    for (auto it = fieldInfoMap_.begin(); it != fieldInfoMap_.end(); ++it) {
        if (it->second == name) {
            return it->first;
        }
    }

    return "";
}

/**
 * @brief Sets the function reference for creating instances
 *
 * Creates a NAPI reference to the provided function that will be used to create instances
 * of this message type.
 *
 * @param env NAPI environment pointer
 * @param createInstanceFun The function to create instances
 * @return bool True if the reference was created successfully, false otherwise
 */
bool PBMessageOption::SetFunRef(napi_env env, napi_value createInstanceFun)
{
    napi_ref createInstanceFunRef = nullptr;
    napi_status status = napi_create_reference(env, createInstanceFun, 1, &createInstanceFunRef);
    if (status != napi_ok) {
        return false;
    }
    createInstanceFunRef_ = createInstanceFunRef;
    return true;
}

/**
 * @brief Creates a new JavaScript object instance
 *
 * Calls the stored function reference to create a new instance of this message type.
 *
 * @param env NAPI environment pointer
 * @return napi_value The created object instance, or nullptr if creation failed
 */
napi_value PBMessageOption::CreateObject(napi_env env)
{
    napi_value instanceFun = nullptr;
    napi_status status = napi_get_reference_value(env, createInstanceFunRef_, &instanceFun);
    if (status != napi_ok) {
        return nullptr;
    }

    napi_value obj = nullptr;
    status = napi_call_function(env, nullptr, instanceFun, 0, nullptr, &obj);
    if (status != napi_ok) {
        LOGE("Failed to call function to create object, error code is %{public}d", status);
        return nullptr;
    }
    return obj;
}

/**
 * @brief Handles field information mapping between names and aliases
 *
 * Processes the JavaScript arrays containing field names and aliases, creating
 * a mapping between them for efficient lookup.
 *
 * @param env NAPI environment pointer
 * @param napiNameArr JavaScript array of field names
 * @param napiAliasArr JavaScript array of field aliases
 * @return bool True if the mapping was created successfully, false otherwise
 */
bool PBMessageOption::FieldInfoHandle(napi_env env, napi_value napiNameArr, napi_value napiAliasArr)
{
    uint32_t nameCount = 0;
    uint32_t aliasCount = 0;
    napi_status status = napi_get_array_length(env, napiNameArr, &nameCount);
    napi_status aliasStatus = napi_get_array_length(env, napiAliasArr, &aliasCount);
    if ((status != napi_ok) || (aliasStatus != napi_ok) || (nameCount != aliasCount)) {
        LOGW("Field info handle, count get failed, nameCount:%{public}u, aliasCount:%{public}u.", nameCount,
             aliasCount);
        return false;
    }

    for (uint32_t i = 0; i < nameCount; i++) {
        napi_value napiName = nullptr;
        napi_value napiAlias = nullptr;
        status = napi_get_element(env, napiNameArr, i, &napiName);
        aliasStatus = napi_get_element(env, napiAliasArr, i, &napiAlias);
        if ((status != napi_ok) || (aliasStatus != napi_ok)) {
            LOGW("Field info handle, get element failed, index:%{public}u.", i);
            continue;
        }

        size_t nameLen = 0;
        size_t aliasLen = 0;
        char nameBuf[MAX_FILED_URL_STR_LEN] = {0};
        char aliasBuf[MAX_FILED_URL_STR_LEN] = {0};
        status = napi_get_value_string_utf8(env, napiName, nameBuf, MAX_FILED_URL_STR_LEN, &nameLen);
        aliasStatus = napi_get_value_string_utf8(env, napiAlias, aliasBuf, MAX_FILED_URL_STR_LEN, &aliasLen);
        if ((status != napi_ok) || (aliasStatus != napi_ok)) {
            LOGW("Field info handle, get name or alias failed.");
            return false;
        }

        std::string nameStr(nameBuf);
        std::string aliasStr(aliasBuf);
        fieldInfoMap_[aliasStr] = nameStr;
    }

    return true;
}

/**
 * @brief Handles message option processing
 *
 * Processes the complete message option including sendable flag and field mappings.
 *
 * @param env NAPI environment pointer
 * @param napiGeneratorOption JavaScript object containing generator options
 * @return bool True if options were processed successfully, false otherwise
 */
bool PBMessageOption::OptionHandle(napi_env env, napi_value napiGeneratorOption)
{
    // Handle sendable flag
    napi_value napiSendable = nullptr;
    napi_status status = napi_get_named_property(env, napiGeneratorOption, "sendable", &napiSendable);
    if (status != napi_ok) {
        LOGW("Option info handle, get sendable property failed.");
        return false;
    }

    bool sendableFlag = false;
    status = napi_get_value_bool(env, napiSendable, &sendableFlag);
    if (status != napi_ok) {
        LOGW("Option info handle, get sendable value failed.");
        return false;
    }
    sendableFlag_ = sendableFlag;

    // Handle name and alias arrays
    napi_value napiNameArr = nullptr;
    napi_value napiAliasArr = nullptr;
    status = napi_get_named_property(env, napiGeneratorOption, "name", &napiNameArr);
    napi_status aliasStatus = napi_get_named_property(env, napiGeneratorOption, "alias", &napiAliasArr);
    if ((status != napi_ok) || (aliasStatus != napi_ok)) {
        LOGW("Option info handle, get name or alias property failed.");
        return false;
    }

    bool isArrayName = false;
    bool isArrayAlias = false;
    status = napi_is_array(env, napiNameArr, &isArrayName);
    aliasStatus = napi_is_array(env, napiAliasArr, &isArrayAlias);
    if ((status != napi_ok) || (aliasStatus != napi_ok) || (!isArrayName) || (!isArrayAlias)) {
        LOGW("Option info handle, get name or alias type is not array.");
        return false;
    }

    bool successFlag = FieldInfoHandle(env, napiNameArr, napiAliasArr);
    if (!successFlag) {
        LOGW("Option info handle failed.");
        return false;
    }

    return true;
}

// ============ PBOption Class Implementation ============

/**
 * @brief Save main thread id.
 *
 * @param mainThreadId Main thread id
 */
void PBOption::SetMainThreadId(pthread_t mainThreadId)
{
    mainThreadId_ = mainThreadId;
}

/**
 * @brief Create object by load module.
 *
 * @param env NAPI environment pointer
 * @param typeUrl The type URL of the object to create
 */
void freeModuleMetadata(OH_NativeBundle_ModuleMetadata *moduleMetaData, size_t size)
{
    for (size_t i = 0; i < size; i++) {
        free(moduleMetaData[i].moduleName);
        for (size_t j = 0; j < moduleMetaData[i].metadataArraySize; j++) {
            free(moduleMetaData[i].metadataArray[j].name);
            free(moduleMetaData[i].metadataArray[j].value);
            free(moduleMetaData[i].metadataArray[j].resource);
        }
        free(moduleMetaData[i].metadataArray);
    }
    free(moduleMetaData);
}

napi_status loadModuleFromCacheOrMetadata(napi_env env, std::string &saveCombinedStr,
                                          std::map<pthread_t, napi_ref> &moduleRefMap,
                                          napi_value *result, pthread_t currentThreadId)
{
    napi_status status = napi_generic_failure;
    if (!saveCombinedStr.empty()) {
        status = napi_load_module_with_info(env, "@hadss/turbo-trans-protobuf/src/main/ets/LoadModule",
                                            saveCombinedStr.c_str(), result);
    }
    if (status == napi_ok) {
        napi_ref ref = nullptr;
        napi_create_reference(env, *result, 1, &ref);
        moduleRefMap[currentThreadId] = ref;
    }
    if (status != napi_ok) {
        size_t size = 0;
        OH_NativeBundle_ElementName element = OH_NativeBundle_GetMainElementName();
        OH_NativeBundle_ModuleMetadata *moduleMetaData = OH_NativeBundle_GetModuleMetadata(&size);
        if ((moduleMetaData == nullptr) || (size == 0)) {
            pb_error::PBErrorHandle(env, napi_generic_failure);
            return napi_generic_failure;
        }
        for (size_t i = 0; i < size; i++) {
            std::string combined = std::string(element.bundleName) + "/" + std::string(moduleMetaData[i].moduleName);
            status = napi_load_module_with_info(env, "@hadss/turbo-trans-protobuf/src/main/ets/LoadModule",
                                                combined.c_str(), result);
            if (status == napi_ok) {
                saveCombinedStr = combined;
                break;
            }
        }
        freeModuleMetadata(moduleMetaData, size);
    }
    return status;
}

napi_value PBOption::CreateObjectByLoadModule(napi_env env, const std::string &typeUrl)
{
    static std::string saveCombinedStr = "";
    static std::map<pthread_t, napi_ref> moduleRefMap;
    napi_value result = nullptr;
    napi_status status = napi_generic_failure;
    pthread_t currentThreadId = pthread_self();
    if (moduleRefMap.find(currentThreadId) != moduleRefMap.end()) {
        napi_ref moduleRef = moduleRefMap[currentThreadId];
        status = napi_get_reference_value(env, moduleRef, &result);
    } else {
        status = loadModuleFromCacheOrMetadata(env, saveCombinedStr, moduleRefMap, &result, currentThreadId);
    }
    if (status != napi_ok) {
        pb_error::PBErrorHandle(env, status);
        return nullptr;
    }
    napi_value napiFun = nullptr;
    napi_get_named_property(env, result, "createInstance", &napiFun);
    napi_value napiTypeUrl = nullptr;
    napi_create_string_utf8(env, typeUrl.c_str(), typeUrl.size(), &napiTypeUrl);
    napi_value obj = nullptr;
    napi_call_function(env, result, napiFun, 1, &napiTypeUrl, &obj); // 1:para count
    return obj;
}


/**
 * @brief create or get messageOption object.
 *
 * @param typeUrl The type URL of the object to get or create
 */
PBMessageOption* PBOption::GetOrCreateOptionByTypeUrl(const std::string &typeUrl)
{
    PBMessageOption *msgOptionObj = nullptr;
    auto it = fileOptionMap_.find(typeUrl);
    if (it == fileOptionMap_.end()) {
        // Create message option object
        msgOptionObj = new PBMessageOption();  // Global data, no free
        if (msgOptionObj == nullptr) {
            return nullptr;
        }
    } else {
        msgOptionObj = it->second;
    }
    return msgOptionObj;
}

/**
 * @brief Handles individual message option processing
 *
 * Processes a single message option, extracting type URL, creation function,
 * and generator options, then stores the information in the global map.
 *
 * @param env NAPI environment pointer
 * @param msgOption JavaScript object containing message option data
 * @return bool True if the message option was processed successfully, false otherwise
 */
bool PBOption::MessageOptionHandle(napi_env env, napi_value msgOption)
{
    // Extract type URL
    napi_value napiTypeUrl = nullptr;
    napi_status status = napi_get_named_property(env, msgOption, "typeUrl", &napiTypeUrl);
    if (status != napi_ok) {
        LOGW("Message option info handle, get typeUrl property failed.");
        return false;
    }

    // Extract creation function
    napi_value createInstanceFunc = nullptr;
    if (pthread_self() == mainThreadId_) {
        status = napi_get_named_property(env, msgOption, "createInstanceFunc", &createInstanceFunc);
        if (status != napi_ok) {
            LOGW("Message option info handle, get createFun property failed.");
            return false;
        }
    }

    // Convert type URL to string
    char buf[MAX_FILED_URL_STR_LEN] = {0};
    size_t len = 0;
    status = napi_get_value_string_utf8(env, napiTypeUrl, buf, MAX_FILED_URL_STR_LEN, &len);
    if (status != napi_ok) {
        LOGW("Message option info handle, get typeUrl value failed.");
        return false;
    }

    PBMessageOption *msgOptionObj = GetOrCreateOptionByTypeUrl(std::string(buf));
    if (msgOptionObj == nullptr) {
        pb_error::PBErrorHandle(env, pb_error::OUT_OF_MEMORY, "");
        return false;
    }
    if (pthread_self() == mainThreadId_) {
        msgOptionObj->SetFunRef(env, createInstanceFunc);
    }

    // Process generator options
    napi_value napiGeneratorOption = nullptr;
    status = napi_get_named_property(env, msgOption, "option", &napiGeneratorOption);
    if (status != napi_ok) {
        LOGW("Message option info handle, get option property failed.");
        delete msgOptionObj;
        return false;
    }

    if (!msgOptionObj->OptionHandle(env, napiGeneratorOption)) {
        delete msgOptionObj;
        return false;
    }

    std::string typeUrlKey(buf); // Store in global map
    fileOptionMap_[typeUrlKey] = msgOptionObj;

    return true;
}

/**
 * @brief Handles file-level option processing
 *
 * Processes an array of message options at the file level, handling each
 * message option individually.
 *
 * @param env NAPI environment pointer
 * @param fileOption JavaScript array containing file option data
 * @return bool True if all options were processed successfully, false otherwise
 */
bool PBOption::FileOptionHandle(napi_env env, napi_value fileOption)
{
    // Verify array type
    bool isArray = false;
    napi_status status = napi_is_array(env, fileOption, &isArray);
    if ((status != napi_ok) || (!isArray)) {
        LOGW("File option info handle, get file option type is not array.");
        return false;
    }

    // Process each message option
    uint32_t len = 0;
    status = napi_get_array_length(env, fileOption, &len);
    if (status != napi_ok) {
        LOGW("File option info handle, count get failed, count:%{public}u", len);
        return false;
    }

    for (uint32_t i = 0; i < len; i++) {
        napi_value napiMsgOption = nullptr;
        status = napi_get_element(env, fileOption, i, &napiMsgOption);
        if (status != napi_ok) {
            LOGI("File option info handle, get element failed, index:%{public}u.", i);
            return false;
        }

        if (!MessageOptionHandle(env, napiMsgOption)) {
            LOGI("File option info handle, save data failed, index:%{public}u.", i);
            return false;
        }
    }
    return true;
}

/**
 * @brief Gets the field alias by its name
 *
 * Looks up the field alias associated with a given field name for a specific type URL.
 *
 * @param typeUrl The type URL of the message
 * @param name The field name to look up
 * @param alias Reference to store the found alias
 * @return bool True if the alias was found, false otherwise
 */
bool PBOption::GetAliasByName(std::string typeUrl, std::string name, std::string &alias)
{
    alias = "";
    auto it = fileOptionMap_.find(typeUrl);
    if (it == fileOptionMap_.end()) {
        LOGI("Get alias by name, type url(%{public}s) data does not exist.", typeUrl.c_str());
        return false;
    }

    PBMessageOption *msgOption = it->second;
    if (msgOption == nullptr) {
        LOGI("Get alias by name, data is null.");
        return false;
    }

    alias = msgOption->GetAliasByName(name);
    if (alias == "") {
        LOGI("Get alias by name, data does not exist, type url:%{public}s, name:%{public}s.", typeUrl.c_str(),
             name.c_str());
        return false;
    }
    return true;
}

/**
 * @brief Gets the field name by its alias
 *
 * Looks up the field name associated with a given field alias for a specific type URL.
 *
 * @param typeUrl The type URL of the message
 * @param alias The field alias to look up
 * @param name Reference to store the found name
 * @return bool True if the name was found, false otherwise
 */
bool PBOption::GetNameByAlias(std::string typeUrl, std::string alias, std::string &name)
{
    name = "";
    auto it = fileOptionMap_.find(typeUrl);
    if (it == fileOptionMap_.end()) {
        LOGI("Get name by alias, type url(%{public}s) data does not exist.", typeUrl.c_str());
        return false;
    }

    PBMessageOption *msgOption = it->second;
    if (msgOption == nullptr) {
        LOGI("Get name by alias, data is null.");
        return false;
    }

    name = msgOption->GetNameByAlias(alias);
    if (name == "") {
        LOGI("Get name by alias, data does not exist, type url:%{public}s, alias:%{public}s.", typeUrl.c_str(),
             alias.c_str());
        return false;
    }
    return true;
}

/**
 * @brief Gets the sendable flag for a message type
 *
 * Retrieves the sendable flag associated with a specific type URL.
 *
 * @param typeUrl The type URL of the message
 * @return bool True if the message is sendable, false otherwise or if not found
 */
bool PBOption::GetSendableFlag(std::string typeUrl)
{
    auto it = fileOptionMap_.find(typeUrl);
    if (it == fileOptionMap_.end()) {
        LOGI("Get sendable flag, type url(%{public}s) data does not exist.", typeUrl.c_str());
        return false;
    }

    PBMessageOption *msgOption = it->second;
    if (msgOption == nullptr) {
        LOGI("Get sendable flag, data is null.");
        return true;
    }

    return msgOption->GetSendableFlag();
}

/**
 * @brief Creates a JavaScript object instance for a given type URL
 *
 * Creates a new instance of the message type associated with the provided type URL.
 *
 * @param env NAPI environment pointer
 * @param typeUrl The type URL of the message to create
 * @return napi_value The created object instance, or nullptr if creation failed
 */
napi_value PBOption::CreateObject(napi_env env, const std::string &typeUrl)
{
    if (pthread_self() != mainThreadId_) {
        return CreateObjectByLoadModule(env, typeUrl);
    }
    auto it = fileOptionMap_.find(typeUrl);
    if (it == fileOptionMap_.end()) {
        LOG_E(pb_error::DECODE_CREATE_OBJECT_ERROR, "cannot find option", typeUrl.c_str());
        return nullptr;
    }

    PBMessageOption *msgOption = it->second;
    if (msgOption == nullptr) {
        LOG_E(pb_error::DECODE_CREATE_OBJECT_ERROR, "msgOption == nullptr", typeUrl.c_str());
        return nullptr;
    }

    return msgOption->CreateObject(env);
}

/**
 * @brief NAPI function to add file options
 *
 * Exported NAPI function that adds file-level options to the global map.
 * This function is called from JavaScript to register message options.
 *
 * @param env NAPI environment pointer
 * @param info NAPI callback info
 * @return napi_value Boolean indicating success or failure
 */
napi_value PBOption::AddFileOption(napi_env env, napi_callback_info info)
{
    turbo_trans::protobuf_trace::TurboTransProtobufTracer tracer;
    tracer.Start("turbo_trans_protobuf_AddOption", "");
    size_t argc = 1;
    napi_value args[1] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    if (argc < 1) {
        LOG_E(napi_invalid_arg);
        pb_error::PBErrorHandle(env, napi_invalid_arg, "");
        return nullptr;
    }

    bool successFlag = PBOption::FileOptionHandle(env, args[0]);
    napi_value result = nullptr;
    napi_status status = napi_get_boolean(env, successFlag, &result);
    if (status != napi_ok) {
        LOGW("AddFileOption get boolean failed");
        LOG_E(status);
        pb_error::PBErrorHandle(env, status, "");
        return nullptr;
    }

    return result;
}

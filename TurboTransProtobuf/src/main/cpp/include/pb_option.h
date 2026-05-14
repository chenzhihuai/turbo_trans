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

#include <napi/native_api.h>

#include <map>
#include <string>

using namespace std;

/**
 * @brief PBMessageOption class handles individual message option configuration
 *
 * This class manages options for individual Protocol Buffer messages including
 * sendable flags, field name/alias mappings, and creation function references.
 */
class PBMessageOption {
public:
    /**
     * @brief Processes message option configuration
     *
     * Handles the complete message option including sendable flag and field mappings.
     *
     * @param env NAPI environment pointer
     * @param napiGeneratorOption JavaScript object containing generator options
     * @return bool True if options were processed successfully, false otherwise
     */
    bool OptionHandle(napi_env env, napi_value napiGeneratorOption);

    /**
     * @brief Gets the field name by its alias
     *
     * Looks up the field name associated with the given alias in the field info map.
     *
     * @param alias The field alias to look up
     * @return std::string The field name, or empty string if not found
     */
    std::string GetNameByAlias(std::string alias);

    /**
     * @brief Gets the field alias by its name
     *
     * Searches through the field info map to find the alias associated with the given name.
     *
     * @param name The field name to look up
     * @return std::string The field alias, or empty string if not found
     */
    std::string GetAliasByName(std::string name);

    /**
     * @brief Gets the sendable flag for this message option
     *
     * @return bool True if the message is sendable, false otherwise
     */
    bool GetSendableFlag();

    /**
     * @brief Sets the function reference for creating instances
     *
     * Creates a NAPI reference to the provided function that will be used to create instances
     * of this message type.
     *
     * @param env NAPI environment pointer
     * @param callBack The function to create instances
     * @return bool True if the reference was created successfully, false otherwise
     */
    bool SetFunRef(napi_env env, napi_value callBack);

    /**
     * @brief Creates a new JavaScript object instance
     *
     * Calls the stored function reference to create a new instance of this message type.
     *
     * @param env NAPI environment pointer
     * @return napi_value The created object instance, or nullptr if creation failed
     */
    napi_value CreateObject(napi_env env);

private:
    /**
     * @brief Handles field information mapping between names and aliases
     *
     * Processes the JavaScript arrays containing field names and aliases, creating
     * a mapping between them for efficient lookup.
     *
     * @param env NAPI environment pointer
     * @param naipNameArr JavaScript array of field names
     * @param napiAliasArr JavaScript array of field aliases
     * @return bool True if the mapping was created successfully, false otherwise
     */
    bool FieldInfoHandle(napi_env env, napi_value naipNameArr, napi_value napiAliasArr);

private:
    bool sendableFlag_ = true;                 ///< Flag indicating if the message is sendable
    napi_ref createInstanceFunRef_ = nullptr;  ///< NAPI reference to creation function
    map<string, string> fieldInfoMap_;         ///< Map storing field name to alias mappings { name, alias }
};

/**
 * @brief PBOption class handles global file-level option management
 *
 * This class manages file-level Protocol Buffer message options and provides
 * static methods for accessing and creating message instances.
 */
class PBOption {
public:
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
    static napi_value AddFileOption(napi_env env, napi_callback_info info);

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
    static bool GetNameByAlias(std::string typeUrl, std::string alias, std::string &name);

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
    static bool GetAliasByName(std::string typeUrl, std::string name, std::string &alias);

    /**
     * @brief Gets the sendable flag for a message type
     *
     * Retrieves the sendable flag associated with a specific type URL.
     *
     * @param typeUrl The type URL of the message
     * @return bool True if the message is sendable, false otherwise or if not found
     */
    static bool GetSendableFlag(std::string typeUrl);

    /**
     * @brief Creates a JavaScript object instance for a given type URL
     *
     * Creates a new instance of the message type associated with the provided type URL.
     *
     * @param env NAPI environment pointer
     * @param typeUrl The type URL of the message to create
     * @return napi_value The created object instance, or nullptr if creation failed
     */
    static napi_value CreateObject(napi_env env, const std::string &typeUrl);

    /**
     * @brief Save main thread id.
     *
     * @param mainThreadId Main thread id
     */
    static void SetMainThreadId(pthread_t mainThreadId);

private:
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
    static bool FileOptionHandle(napi_env env, napi_value fileOption);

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
    static bool MessageOptionHandle(napi_env env, napi_value msgOption);

    /**
     * @brief Create object by load module.
     *
     * @param env NAPI environment pointer
     * @param typeUrl The type URL of the object to create
     */
    static napi_value CreateObjectByLoadModule(napi_env env, const std::string &typeUrl);

    /**
     * @brief create or get messageOption object.
     *
     * @param typeUrl The type URL of the object to get or create
     */
    static PBMessageOption* GetOrCreateOptionByTypeUrl(const std::string &typeUrl);

private:
    static std::map<string, PBMessageOption *>
        fileOptionMap_;  ///< Global map storing type URL to message option mappings { typeUrl, PBMessageOption * }
    static pthread_t mainThreadId_;
};

#endif  // TURBO_TRANS_PB_OPTION_H

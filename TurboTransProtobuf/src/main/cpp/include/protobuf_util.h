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

#ifndef TURBO_TRANS_PROTOBUF_UTL_H
#define TURBO_TRANS_PROTOBUF_UTL_H

#include "google/protobuf/descriptor.pb.h"
#include "google/protobuf/descriptor_lite.h"
#include "google/protobuf/dynamic_message.h"
#include "google/protobuf/message.h"
#include "napi/native_api.h"

namespace turbo_trans {
namespace protobuf_util {

struct MessageContext {
    napi_env env;
    const google::protobuf::Message *msg;
    const google::protobuf::Descriptor *desc;
    int32_t fieldCount;
    std::string typeUrl;
    bool sendableFlag;
    std::vector<napi_value> valueVec;
    std::vector<std::string> valueKeyVec;
};

/**
 * 转换类
 */
class ConverterSingleton {
public:
    /**
     * js to message function
     */
    using JsToMessageFunction = std::function<bool(const napi_env, google::protobuf::Message *,
                                                   const google::protobuf::FieldDescriptor *, napi_value, bool)>;

    using MessageToJsFunction = std::function<bool(const napi_env, const google::protobuf::Message *,
                                                   const google::protobuf::FieldDescriptor *, napi_value *, int32_t)>;

    using GetFieldDescriptorFunction =
        std::function<bool(const google::protobuf::Descriptor *desc, const std::string &property_name,
                           const google::protobuf::FieldDescriptor *&field)>;

    static ConverterSingleton &getInstance();
    /**
     * JS转换为Message
     * @param napi_env
     * @param napi_value JS value
     * @param Message
     * @return bool
     */
    bool JsToMessage(napi_env, napi_value, google::protobuf::Message *);
    /**
     * Message转换为JS
     * @param napi_env
     * @param napi_value JS value
     * @param Message
     * @return bool
     */
    bool MessageToJs(napi_env, const google::protobuf::Message *, napi_value *);
    /**
     * js类型转换为message类型，比如在pb中定义的是var关键字，在ets中生成的结果是PB_var,需要将PB_var的值赋值给var,输入是PB_var，输出是var
     * @param propertyName
     * @return
     */
    std::string PropertyToMessage(std::string propertyName);

    /**
     * 根据名称获取field
     * @param propertyName
     * @return
     */
    bool GetFieldDescriptorByName(const google::protobuf::Descriptor *desc, std::string propertyName,
                                  const google::protobuf::FieldDescriptor *&field);
    /**
     * message类型转换为js，比如在pb中定义的是var关键字，在ets中生成的结果是PB_var,需要将var的值赋值给PB_var,输入是var，输出是PB_var
     * @param propertyName
     * @return
     */
    std::string PropertyToJs(std::string propertyName);
    /**
     * 获取map
     * @return
     */
    std::map<google::protobuf::internal::FieldDescriptorLite::Type, JsToMessageFunction> &GetJsToMessageFunctionMap()
    {
        return js_to_message_function_map;
    }

    std::map<google::protobuf::internal::FieldDescriptorLite::Type, MessageToJsFunction> &GetMessageToJsFunctionMap()
    {
        return message_to_js_function_map;
    }
    std::vector<GetFieldDescriptorFunction> &GetFieldDescriptorFunctionVec()
    {
        return get_field_descriptor_function_vec;
    }
private:
    ConverterSingleton() = default;

    ~ConverterSingleton() = default;

    ConverterSingleton(const ConverterSingleton &) = delete;
    ConverterSingleton &operator=(const ConverterSingleton &) = delete;
    
    bool MessageToJsGetAliasName(MessageContext& context, int32_t index, std::string& aliasName);
    bool MessageToJsInitContext(napi_env env, const google::protobuf::Message *msg, MessageContext& context);
    bool CreateArrayInfo(MessageContext& context,
                         int32_t index, 
                         const google::protobuf::FieldDescriptor *field,
                         int32_t& fieldCout);
    void MessageToJsObjectHandle(MessageContext& context, napi_value *value);
    const google::protobuf::FieldDescriptor* JsToMessageGetFieldData(MessageContext& context,
                                                                     uint32_t index,
                                                                     napi_value aliasNames,
                                                                     std::string& aliasNameStr);
    bool JsToMessageRepeated(MessageContext& context, google::protobuf::Message *msg,
                             const google::protobuf::FieldDescriptor *field,
                             napi_value aliasName, JsToMessageFunction& func);
    
    // key=>Type ,value 转换方法
    std::map<google::protobuf::internal::FieldDescriptorLite::Type, JsToMessageFunction> js_to_message_function_map;

    std::map<google::protobuf::internal::FieldDescriptorLite::Type, MessageToJsFunction> message_to_js_function_map;

    std::vector<GetFieldDescriptorFunction> get_field_descriptor_function_vec;
};

class DynamicMessageFactorySingleton {
public:
    DynamicMessageFactorySingleton(const DynamicMessageFactorySingleton &) = delete;
    DynamicMessageFactorySingleton &operator=(const DynamicMessageFactorySingleton &) = delete;

    static google::protobuf::DynamicMessageFactory *GetInstance()
    {
        static google::protobuf::DynamicMessageFactory instance;
        return &instance;
    }

private:
    DynamicMessageFactorySingleton() = default;
};
/**
 * base64 encode
 * @param bytes_to_encode
 * @param in_len
 * @return
 */
std::string Base64Encode(unsigned char const *bytes_to_encode, unsigned int in_len);
/**
 * base64 decode
 * @param encoded_string
 * @return
 */
std::string Base64Decode(std::string const &encoded_string);

/**
 *
 * @return DescriptorPool
 */
google::protobuf::DescriptorPool &getGlobalDescPool();
}  // namespace protobuf_util
}  // namespace turbo_trans

#endif  // TURBO_TRANS_PROTOBUF_UTL_H

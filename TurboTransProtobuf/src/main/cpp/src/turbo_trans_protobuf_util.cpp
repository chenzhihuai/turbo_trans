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

#include "turbo_trans_protobuf_util.h"
#include "google/protobuf/compiler/command_line_interface.h"
#include "google/protobuf/util/message_differencer.h"
#include "google/protobuf/dynamic_message.h"
#include "protobuf_util.h"
#include "protobuf_trace.h"
#include "napi_util.h"
#include <cstdint>
#include <string>

/**
 * @brief Adds a file descriptor to the global descriptor pool
 * 
 * This function decodes and adds a Base64-encoded file descriptor set to the
 * global descriptor pool. The first call to this function will be time-consuming
 * as it builds the file descriptors, but subsequent calls are fast.
 * Note: This function is NOT thread-safe.
 * 
 * @param env The NAPI environment pointer
 * @param info The NAPI callback info containing function arguments
 * @return NAPI value indicating success (true) or failure (false)
 */
napi_value turbo_trans::turbo_trans_protobuf_util::AddFileDescriptor(napi_env env, napi_callback_info info)
{
    size_t argc = 1;
    napi_value args[1] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);
    
    std::string file_descriptor_str;
    napi_value res;
    napi_status status = turbo_trans::napi_util::GetStringUtf8(env, args[0], &file_descriptor_str);
    napi_get_boolean(env, false, &res);
    
    if (status != napi_ok) {
        return res;
    }
    
    std::string file_descriptor = turbo_trans::protobuf_util::Base64Decode(std::move(file_descriptor_str));
    google::protobuf::FileDescriptorSet descriptor_set;
    bool success = descriptor_set.ParseFromString(file_descriptor);
    
    if (!success) {
        return res;
    }
    
    google::protobuf::DescriptorPool& desc_pool = protobuf_util::getGlobalDescPool();

    // First execution is time-consuming, subsequent executions are fast
    // NOT thread-safe - ensure thread safety at application level
    for (const auto& file_desc : descriptor_set.file()) {
        desc_pool.BuildFile(file_desc);
    }
    
    napi_get_boolean(env, true, &res);
    return res;
}

/**
 * @brief Decodes a protobuf binary array into a JavaScript object
 * 
 * This function takes an ArrayBuffer containing protobuf data and a message
 * namespace string, then decodes the data into a JavaScript object using
 * the dynamic message factory.
 * 
 * @param env The NAPI environment pointer
 * @param info The NAPI callback info containing function arguments
 * @return JavaScript object representing the decoded protobuf message,
 *         or nullptr if decoding fails
 */
napi_value turbo_trans::turbo_trans_protobuf_util::Decode(napi_env env, napi_callback_info info)
{
    size_t argc = 2;
    napi_value args[2] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    napi_valuetype type;
    napi_typeof(env, args[0], &type);

    if (type != napi_object) {
        napi_throw_error(env, nullptr, "param must be an object");
        return nullptr;
    }

    void* data_ptr = nullptr;
    size_t data_length = 0;
    turbo_trans::napi_util::GetArrayBuffer(env, args[0], &data_ptr, &data_length);
    
    std::string namespace_str;
    turbo_trans::napi_util::GetStringUtf8(env, args[1], &namespace_str);
    
    turbo_trans::protobuf_trace::TurboTransProtobufTracer tracer;
    tracer.Start("turbo_trans_protobuf_decode", namespace_str.c_str());
    
    google::protobuf::DescriptorPool& desc_pool = protobuf_util::getGlobalDescPool();
    const google::protobuf::Descriptor* msg_desc = desc_pool.FindMessageTypeByName(namespace_str);
    
    if (!msg_desc) {
        LOGE("can not get desc, name is %{public}s", namespace_str.c_str());
        return nullptr;
    }
    
    const google::protobuf::Message* prototype =
        protobuf_util::DynamicMessageFactorySingleton::GetInstance()->GetPrototype(msg_desc);
    std::unique_ptr<google::protobuf::Message> msg(prototype->New());
    
    if (!msg->ParseFromArray(data_ptr, data_length)) {
        std::string error = msg->InitializationErrorString();
        if (!error.empty()) {
            LOGE("can not parse from array, name is %{public}s", error.c_str());
        } else {
            LOGE("can not parse from array, name is %{public}s", namespace_str.c_str());
        }
        LOGE("can not parse from array, name is %{public}s", namespace_str.c_str());
        return nullptr;
    }
    
    protobuf_util::ConverterSingleton& instance = protobuf_util::ConverterSingleton::getInstance();
    napi_value res = nullptr;
    bool success = instance.MessageToJs(env, msg.get(), &res);
    
    if (!success) {
        LOGE("message to js error");
    }
    
    return res;
}

/**
 * @brief Encodes a JavaScript object into a protobuf binary array
 * 
 * This function takes a JavaScript object and a message namespace string,
 * then encodes the object into a protobuf binary array using the dynamic
 * message factory.
 * 
 * @param env The NAPI environment pointer
 * @param info The NAPI callback info containing function arguments
 * @return ArrayBuffer containing the encoded protobuf data,
 *         or nullptr if encoding fails
 */
napi_value turbo_trans::turbo_trans_protobuf_util::Encode(napi_env env, napi_callback_info info)
{
    size_t argc = 2;
    napi_value args[2] = {};
    LOGI("encode begin");
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    std::string namespace_str;
    turbo_trans::napi_util::GetStringUtf8(env, args[1], &namespace_str);

    turbo_trans::protobuf_trace::TurboTransProtobufTracer tracer;
    tracer.Start("turbo_trans_protobuf_encode", namespace_str.c_str());

    google::protobuf::DescriptorPool& desc_pool = protobuf_util::getGlobalDescPool();
    const google::protobuf::Descriptor* msg_desc = desc_pool.FindMessageTypeByName(namespace_str);
    
    if (!msg_desc) {
        LOGE("can not get desc, name is %{public}s", namespace_str.c_str());
        return nullptr;
    }

    const google::protobuf::Message* prototype =
        protobuf_util::DynamicMessageFactorySingleton::GetInstance()->GetPrototype(msg_desc);
    std::unique_ptr<google::protobuf::Message> msg(prototype->New());
    protobuf_util::ConverterSingleton& instance = protobuf_util::ConverterSingleton::getInstance();

    instance.JsToMessage(env, args[0], msg.get());
    LOGD("msg is %{public}s", msg->DebugString().c_str());

    size_t serialized_size = msg->ByteSizeLong();
    void* arr_buf_ptr = nullptr;
    napi_value arraybuffer = nullptr;
    napi_create_arraybuffer(env, serialized_size, &arr_buf_ptr, &arraybuffer);

    bool serialize_status = msg->SerializeToArray(static_cast<char*>(arr_buf_ptr), serialized_size);
    
    if (!serialize_status) {
        return nullptr;
    }
    
    return (arr_buf_ptr != nullptr) ? arraybuffer : nullptr;
}
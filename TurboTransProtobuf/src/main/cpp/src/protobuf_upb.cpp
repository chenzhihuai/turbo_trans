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

#include <string>
#include "napi_util.h"
#include "protobuf_trace.h"
#include "protobuf_util.h"
#include "protobuf_upb_convert.h"
#include "pb_error.h"
#include "securec.h"
#include "protobuf_upb.h"

constexpr size_t PARAMETER_TWO = 2;

/**
 * 获取全局唯一的 upb_DefPool 实例。用于管理所有 protobuf 类型定义.
 * @return
 */
static upb_DefPool* GetGlobalUpbDefPool()
{
    static upb_DefPool* pool = nullptr;
    if (!pool) {
        pool = upb_DefPool_New();
    }
    return pool;
}

/**
 * 根据全限定类型名（namespace）查找消息定义描述符。
 * @param namespaceStr
 * @return
 */
static const upb_MessageDef* GetMessageDescriptor(const std::string& namespaceStr)
{
    upb_DefPool* defPool = GetGlobalUpbDefPool();
    return upb_DefPool_FindMessageByName(defPool, namespaceStr.c_str());
}

/**
 * 将 Base64 编码的 FileDescriptorSet 注册到全局 upb 定义池中。
 * @param env
 * @param info
 * @return
 */
napi_value protobuf_upb::AddFileDescriptor(napi_env env, napi_callback_info info)
{
    napi_value res;
    napi_get_boolean(env, false, &res);
    
    size_t argc = 1;
    napi_value args[1] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    std::string base64Str;
    if (turbo_trans::napi_util::GetStringUtf8(env, args[0], &base64Str) != napi_ok) {
        return res;
    }
    
    std::string fileDescriptor = turbo_trans::protobuf_util::Base64Decode(std::move(base64Str));
    if (fileDescriptor.empty()) {
        return res;
    }

    upb_DefPool* defPool = GetGlobalUpbDefPool();
    upb_Arena* arena = upb_Arena_New();
    const UPB_DESC(FileDescriptorSet)* fds = UPB_DESC(FileDescriptorSet_parse_ex)(fileDescriptor.data(),
        fileDescriptor.size(), nullptr, 0, arena);
    if (!fds) {
        upb_Arena_Free(arena);
        return res;
    }
    
    upb_Status status;
    size_t file_count = 0;
    const UPB_DESC(FileDescriptorProto)* const* files = UPB_DESC(FileDescriptorSet_file)(fds, &file_count);
    for (size_t i = 0; i < file_count; ++i) {
        const UPB_DESC(FileDescriptorProto)* file_proto = files[i];
        if (!file_proto) {
            continue;
        }
        
        upb_Status_Clear(&status);
        const upb_FileDef* file_def = upb_DefPool_AddFile(defPool, file_proto, &status);
        if (!file_def) {
            upb_Arena_Free(arena);
            return res;
        }
    }

    upb_Arena_Free(arena);
    napi_get_boolean(env, true, &res);
    return res;
}

/**
 * Encodes a object into a Protobuf message and returns the encoded data as an ArrayBuffer.
 * @param env
 * @param info
 * @return
 */
napi_value protobuf_upb::Encode(napi_env env, napi_callback_info info)
{
    napi_value undefined;
    napi_get_undefined(env, &undefined);
    size_t argc = PARAMETER_TWO;
    napi_value args[PARAMETER_TWO] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    std::string namespace_str;
    turbo_trans::napi_util::GetStringUtf8(env, args[1], &namespace_str);

    turbo_trans::protobuf_trace::TurboTransProtobufTracer tracer;
    tracer.Start("turbo_trans_protobuf_encode", namespace_str.c_str());
    const upb_MessageDef *msgDef = GetMessageDescriptor(namespace_str);
    if (!msgDef) {
        LOG_E(pb_error::INVALID_NAMESPACE, namespace_str.c_str());
        pb_error::PBErrorHandle(env, pb_error::INVALID_NAMESPACE);
        return undefined;
    }

    upb_Arena* arena = upb_Arena_New();
    const upb_MiniTable* miniTable = upb_MessageDef_MiniTable(msgDef);
    upb_Message* msg = upb_Message_New(miniTable, arena);
    if (!msg) {
        upb_Arena_Free(arena);
        LOG_E(pb_error::MESSAGE_CREATION_FAILED);
        pb_error::PBErrorHandle(env, pb_error::MESSAGE_CREATION_FAILED);
        return undefined;
    }
    if (!protobuf_upb_convert::JSObjectToUpbMessage(env, args[0], msg, msgDef, arena)) {
        upb_Arena_Free(arena);
        return undefined;
    }
    size_t encodedSize = 0;
    char* encodedData = nullptr;
    upb_EncodeStatus encode_status = upb_Encode(msg, miniTable, 0, arena, &encodedData, &encodedSize);
    if (encode_status != kUpb_EncodeStatus_Ok) {
        upb_Arena_Free(arena);
        return undefined;
    }
    
    napi_value result = nullptr;
    void *buffer;
    napi_create_arraybuffer(env, encodedSize, &buffer, &result);
    if (result == undefined) {
        upb_Arena_Free(arena);
        return undefined;
    }
    if (buffer != nullptr) {
        if (memcpy_s(buffer, encodedSize, encodedData, encodedSize) != EOK) {
            free(buffer);
            return undefined;
        }
    }
    upb_Arena_Free(arena);
    return result;
}

/**
 * Decodes a Protobuf-encoded ArrayBuffer into a object.
 * @param env
 * @param info
 * @return
 */
napi_value protobuf_upb::Decode(napi_env env, napi_callback_info info)
{
    napi_value res;
    napi_get_undefined(env, &res);
    
    size_t argc = 2;
    napi_value args[2] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    napi_value binVal = args[0];

    std::string namespace_str;
    napi_status status = turbo_trans::napi_util::GetStringUtf8(env, args[1], &namespace_str);
    if(status != napi_ok){
        pb_error::PBErrorHandle(env, status,"can not get namespace");
        return res;
    }
    
    turbo_trans::protobuf_trace::TurboTransProtobufTracer tracer;
    tracer.Start("turbo_trans_protobuf_decode", namespace_str.c_str());

    const upb_MessageDef *msgDef = GetMessageDescriptor(namespace_str);
    if (!msgDef) {
        LOG_E(pb_error::INVALID_NAMESPACE, namespace_str.c_str());
        return res;
    }
    
    void* buffer = nullptr;
    size_t buffer_size = 0;
    napi_get_arraybuffer_info(env, binVal, &buffer, &buffer_size);

    status = turbo_trans::napi_util::GetArrayBuffer(env, binVal, &buffer, &buffer_size);
    if (status != napi_ok) {
        pb_error::PBErrorHandle(env, status, "can not get array into");
        LOG_E(status,"can not get array into");
        return res;
    }

    upb_Arena* arena = upb_Arena_New();
    const upb_MiniTable* miniTable = upb_MessageDef_MiniTable(msgDef);
    upb_Message *msg = upb_Message_New(miniTable, arena);
    if (!msg) {
        LOG_E(pb_error::DECODE_ERROR, namespace_str.c_str());
        upb_Arena_Free(arena);
        return res;
    }
    
    upb_ExtensionRegistry* ext_reg = nullptr;
    upb_DecodeStatus decode_status = upb_Decode((const char*)buffer, buffer_size, msg, miniTable, ext_reg, 0, arena);
    if (decode_status != kUpb_DecodeStatus_Ok) {
        LOG_E(pb_error::DECODE_ERROR, decode_status, std::move(upb_DecodeStatus_String(decode_status)),
              namespace_str.c_str());
        upb_Arena_Free(arena);
        return res;
    }
    
    napi_value result = protobuf_upb_convert::UpbMessageToJSObject(env, msg, msgDef, arena);
    upb_Arena_Free(arena);
    return result;
}
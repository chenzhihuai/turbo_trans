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

namespace protobuf_upb {

// Constants
constexpr size_t PARAMETER_TWO = 2;

/**
 * @brief Gets the globally unique upb_DefPool instance
 * 
 * Creates and manages the global upb definition pool for managing all protobuf type definitions.
 * This function ensures thread-safe lazy initialization of the global pool.
 * 
 * @return upb_DefPool* Pointer to the global definition pool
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
 * @brief Finds a message definition descriptor by fully qualified type name (message name)
 * 
 * Looks up the message definition descriptor in the global upb definition pool using the provided message name.
 * 
 * @param messageName The fully qualified message name string of the message type
 * @return const upb_MessageDef* Pointer to the message definition, or nullptr if not found
 */
static const upb_MessageDef* GetMessageDescriptor(const std::string& messageName)
{
    upb_DefPool* defPool = GetGlobalUpbDefPool();
    return upb_DefPool_FindMessageByName(defPool, messageName.c_str());
}

/**
 * @brief Adds a Base64-encoded FileDescriptorSet to the global upb definition pool
 * 
 * Parses and registers protobuf file descriptors from a Base64-encoded FileDescriptorSet.
 * This allows the runtime to understand and work with the message types defined in the files.
 * 
 * @param env NAPI environment pointer
 * @param info NAPI callback info
 * @return napi_value Boolean indicating success or failure
 */
napi_value AddFileDescriptor(napi_env env, napi_callback_info info)
{
    turbo_trans::protobuf_trace::TurboTransProtobufTracer tracer;
    tracer.Start("turbo_trans_protobuf_AddFileDescriptor", "");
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
 * @brief Encodes a JavaScript object into a Protobuf message
 * 
 * Converts a JavaScript object to a Protobuf-encoded ArrayBuffer using the specified message name.
 * The function validates the input, creates the appropriate message structure, and encodes it.
 * 
 * @param env NAPI environment pointer
 * @param info NAPI callback info containing the object to encode and the message name
 * @return napi_value ArrayBuffer containing the encoded Protobuf data, or undefined on failure
 */
napi_value Encode(napi_env env, napi_callback_info info)
{
    napi_value undefined;
    napi_get_undefined(env, &undefined);
    size_t argc = PARAMETER_TWO;
    napi_value args[PARAMETER_TWO] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    std::string message_name;
    turbo_trans::napi_util::GetStringUtf8(env, args[1], &message_name);

    turbo_trans::protobuf_trace::TurboTransProtobufTracer tracer;
    tracer.Start("turbo_trans_protobuf_encode", message_name.c_str());
    
    const upb_MessageDef *msgDef = GetMessageDescriptor(message_name);
    if (!msgDef) {
        pb_error::PBErrorHandleByFormat(env, pb_error::INVALID_NAMESPACE, message_name.c_str());
        return undefined;
    }

    upb_Arena* arena = upb_Arena_New();
    const upb_MiniTable* miniTable = upb_MessageDef_MiniTable(msgDef);
    upb_Message* msg = upb_Message_New(miniTable, arena);
    if (!msg) {
        upb_Arena_Free(arena);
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
            upb_Arena_Free(arena);
            return undefined;
        }
    }
    
    upb_Arena_Free(arena);
    return result;
}

/**
 * @brief Decodes a Protobuf-encoded ArrayBuffer into a JavaScript object
 * 
 * Converts a Protobuf-encoded ArrayBuffer back to a JavaScript object using the specified message name.
 * The function validates the input, decodes the message structure, and converts it to JS format.
 * 
 * @param env NAPI environment pointer
 * @param info NAPI callback info containing the ArrayBuffer to decode and the message name
 * @return napi_value JavaScript object representing the decoded Protobuf message, or undefined on failure
 */
napi_value Decode(napi_env env, napi_callback_info info)
{
    napi_value res;
    napi_get_undefined(env, &res);

    size_t argc = 2;
    napi_value args[2] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    napi_value binVal = args[0];
    std::string message_name_str;
    napi_status status = turbo_trans::napi_util::GetStringUtf8(env, args[1], &message_name_str);
    if (status != napi_ok) {
        pb_error::PBErrorHandle(env, status, "cannot get message name");
        return res;
    }

    turbo_trans::protobuf_trace::TurboTransProtobufTracer tracer;
    tracer.Start("turbo_trans_protobuf_decode", message_name_str.c_str());

    const upb_MessageDef *msgDef = GetMessageDescriptor(message_name_str);
    if (!msgDef) {
        pb_error::PBErrorHandleByFormat(env, pb_error::INVALID_NAMESPACE, message_name_str.c_str());
        return res;
    }

    void* buffer = nullptr;
    size_t buffer_size = 0;
    status = turbo_trans::napi_util::GetArrayBuffer(env, binVal, &buffer, &buffer_size);
    if (status != napi_ok) {
        pb_error::PBErrorHandle(env, status, "cannot get array buffer");
        return res;
    }

    upb_Arena* arena = upb_Arena_New();
    const upb_MiniTable* miniTable = upb_MessageDef_MiniTable(msgDef);
    upb_Message *msg = upb_Message_New(miniTable, arena);
    if (!msg) {
        pb_error::PBErrorHandle(env, pb_error::OUT_OF_MEMORY);
        upb_Arena_Free(arena);
        return res;
    }

    upb_ExtensionRegistry* ext_reg = nullptr;
    upb_DecodeStatus decode_status = upb_Decode((const char*)buffer, buffer_size, msg, miniTable, ext_reg, 0, arena);
    if (decode_status != kUpb_DecodeStatus_Ok) {
        pb_error::PBErrorHandleByFormat(env, pb_error::DECODE_ERROR, decode_status,
                                        std::move(upb_DecodeStatus_String(decode_status)),
                                        message_name_str.c_str());
        upb_Arena_Free(arena);
        return res;
    }

    napi_value result = protobuf_upb_convert::UpbMessageToJSObject(env, msg, msgDef, arena);
    upb_Arena_Free(arena);
    return result;
}

} // namespace protobuf_upb
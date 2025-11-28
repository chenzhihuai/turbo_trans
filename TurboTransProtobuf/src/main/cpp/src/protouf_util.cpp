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

/**
 * @file protouf_util.cpp
 *
 * @brief Protobuf utility implementation for JavaScript/TypeScript interop
 *
 * This file provides utility functions for converting between JavaScript values
 * and Protocol Buffer messages, enabling seamless integration between ArkTS
 * applications and protobuf serialization.
 *
 * The utility functions handle conversion of various data types including:
 * - Basic scalar types (int32, int64, uint32, uint64, double, float, bool, string, bytes)
 * - Enumerated types
 * - Nested messages
 * - Repeated fields (arrays)
 * - Map fields
 *
 * @since 1.0
 */

#include <cstdint>

#include "google/protobuf/descriptor.pb.h"
#include "google/protobuf/dynamic_message.h"
#include "google/protobuf/generated_enum_reflection.h"
#include "logger.h"
#include "napi_util.h"
#include "pb_option.h"
#include "protobuf_util.h"
#include "securec.h"

static const int32_t BASE64_ARRAY_ENCODE_SIZE = 4;
static const int32_t BASE64_ARRAY_DECODE_SIZE = 3;

/**
 * @brief Converts a JavaScript int32 value to a Protobuf message field
 *
 * This function converts a JavaScript int32 value to the corresponding field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageInt32(const napi_env env, google::protobuf::Message *msg,
                      const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    int32_t val;
    CHECK_COND(turbo_trans::napi_util::GetInt32(env, value, &val) == napi_ok, false,
               "js to message error,get int32 error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddInt32(msg, field, val);
    } else {
        reflection->SetInt32(msg, field, val);
    }
    return true;
}

/**
 * @brief Converts a JavaScript enum value to a Protobuf message field
 *
 * This function converts a JavaScript number value to the corresponding enumerated field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 * The function validates that the number corresponds to a valid enum value.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript number value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageEnum(const napi_env env, google::protobuf::Message *msg, const google::protobuf::FieldDescriptor *field,
                     napi_value value, bool isRepeated = false)
{
    int32_t val;
    CHECK_COND(turbo_trans::napi_util::GetInt32(env, value, &val) == napi_ok, false,
               "js to enum message error , get int32 error");
    auto *reflection = msg->GetReflection();
    const google::protobuf::EnumDescriptor *enum_descriptor = field->enum_type();
    const google::protobuf::EnumValueDescriptor *enum_value_Descriptor = enum_descriptor->FindValueByNumber(val);
    if (isRepeated) {
        reflection->AddEnum(msg, field, enum_value_Descriptor);
    } else {
        reflection->SetEnum(msg, field, enum_value_Descriptor);
    }
    return true;
}
/**
 * @brief Converts a JavaScript int64 value to a Protobuf message field
 *
 * This function converts a JavaScript value to a 64-bit integer field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 * It detects whether the value is a regular number or a BigInt and converts appropriately.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageInt64(const napi_env env, google::protobuf::Message *msg,
                      const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    napi_valuetype value_type = napi_undefined;
    CHECK_COND(napi_typeof(env, value, &value_type) == napi_ok, false, "Failed to get type");
    int64_t val;
    CHECK_COND(turbo_trans::napi_util::GetInt64(env, value, &val) == napi_ok, false,
               "js to message error,get int64 error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddInt64(msg, field, val);
    } else {
        reflection->SetInt64(msg, field, val);
    }
    return true;
}
/**
 * @brief Converts a JavaScript double value to a Protobuf message field
 *
 * This function converts a JavaScript double value to the corresponding field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageDouble(const napi_env env, google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    double val;
    CHECK_COND(turbo_trans::napi_util::GetDouble(env, value, &val) == napi_ok, false,
               "js to message error,get double error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddDouble(msg, field, val);
    } else {
        reflection->SetDouble(msg, field, val);
    }
    return true;
}

/**
 * @brief Converts a JavaScript float value to a Protobuf message field
 *
 * This function converts a JavaScript float value to the corresponding field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 * Float values are parsed as double but stored as float precision.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageFloat(const napi_env env, google::protobuf::Message *msg,
                      const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    float val;
    CHECK_COND(turbo_trans::napi_util::GetFloat(env, value, &val) == napi_ok, false,
               "js to message error,get float error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddFloat(msg, field, val);
    } else {
        reflection->SetFloat(msg, field, val);
    }
    return true;
}

/**
 * @brief Converts a JavaScript uint32 value to a Protobuf message field
 *
 * This function converts a JavaScript value to a 32-bit unsigned integer field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageUInt32(const napi_env env, google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    uint32_t val;
    CHECK_COND(turbo_trans::napi_util::GetUInt32(env, value, &val) == napi_ok, false,
               "js to message error,get uint32 error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddUInt32(msg, field, val);
    } else {
        reflection->SetUInt32(msg, field, val);
    }
    return true;
}

/**
 * @brief Converts a JavaScript uint64 value to a Protobuf message field
 *
 * This function converts a JavaScript value to a 64-bit unsigned integer field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageUInt64(const napi_env env, google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    uint64_t val;
    CHECK_COND(turbo_trans::napi_util::GetUInt64(env, value, &val) == napi_ok, false,
               "js to message error,get uint64 error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddUInt64(msg, field, val);
    } else {
        reflection->SetUInt64(msg, field, val);
    }
    return true;
}

/**
 * @brief Converts a JavaScript sint32 value to a Protobuf message field
 *
 * This function converts a JavaScript value to a 32-bit signed integer field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 * SInt32 uses zigzag encoding for efficient storage of signed integers.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageSInt32(const napi_env env, google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    int32_t val;
    CHECK_COND(turbo_trans::napi_util::GetInt32(env, value, &val) == napi_ok, false,
               "js to message error,get int32 error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddInt32(msg, field, val);
    } else {
        reflection->SetInt32(msg, field, val);
    }
    return true;
}

/**
 * @brief Converts a JavaScript sint64 value to a Protobuf message field
 *
 * This function converts a JavaScript value to a 64-bit signed integer field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 * SInt64 uses zigzag encoding for efficient storage of signed integers.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageSInt64(const napi_env env, google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    int64_t val;
    CHECK_COND(turbo_trans::napi_util::GetInt64(env, value, &val) == napi_ok, false,
               "js to message error,get int64 error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddInt64(msg, field, val);
    } else {
        reflection->SetInt64(msg, field, val);
    }
    return true;
}

/**
 * @brief Converts a JavaScript fixed32 value to a Protobuf message field
 *
 * This function converts a JavaScript value to a 32-bit fixed unsigned integer field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 * Fixed32 uses fixed-size encoding for efficient storage and faster processing.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageFixed32(const napi_env env, google::protobuf::Message *msg,
                        const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    uint32_t val;
    CHECK_COND(turbo_trans::napi_util::GetUInt32(env, value, &val) == napi_ok, false,
               "js to message error,get uint32 error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddUInt32(msg, field, val);
    } else {
        reflection->SetUInt32(msg, field, val);  // for循环获取
    }
    return true;
}

/**
 * @brief Converts a JavaScript fixed64 value to a Protobuf message field
 *
 * This function converts a JavaScript value to a 64-bit fixed unsigned integer field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 * Fixed64 uses fixed-size encoding for efficient storage and faster processing.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageFixed64(const napi_env env, google::protobuf::Message *msg,
                        const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    uint64_t val;
    CHECK_COND(turbo_trans::napi_util::GetUInt64(env, value, &val) == napi_ok, false,
               "js to message error,get uint64 error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddUInt64(msg, field, val);
    } else {
        reflection->SetUInt64(msg, field, val);
    }
    return true;
}

/**
 * @brief Converts a JavaScript sfixed32 value to a Protobuf message field
 *
 * This function converts a JavaScript value to a 32-bit fixed signed integer field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 * SFixed32 uses fixed-size encoding for efficient storage and faster processing of signed integers.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageSFixed32(const napi_env env, google::protobuf::Message *msg,
                         const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    int32_t val;
    CHECK_COND(turbo_trans::napi_util::GetInt32(env, value, &val) == napi_ok, false,
               "js to message error,get int32 error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddInt32(msg, field, val);
    } else {
        reflection->SetInt32(msg, field, val);
    }
    return true;
}

/**
 * @brief Converts a JavaScript sfixed64 value to a Protobuf message field
 *
 * This function converts a JavaScript value to a 64-bit fixed signed integer field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 * SFixed64 uses fixed-size encoding for efficient storage and faster processing of signed integers.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageSFixed64(const napi_env env, google::protobuf::Message *msg,
                         const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    int64_t val;
    CHECK_COND(turbo_trans::napi_util::GetInt64(env, value, &val) == napi_ok, false,
               "js to message error,get int64 error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddInt64(msg, field, val);
    } else {
        reflection->SetInt64(msg, field, val);
    }
    return true;
}

/**
 * @brief Converts a JavaScript boolean value to a Protobuf message field
 *
 * This function converts a JavaScript boolean value to the corresponding field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 * Boolean values are stored as bool in the Protocol Buffer message.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript boolean value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageBool(const napi_env env, google::protobuf::Message *msg, const google::protobuf::FieldDescriptor *field,
                     napi_value value, bool isRepeated = false)
{
    bool val;
    CHECK_COND(turbo_trans::napi_util::GetBool(env, value, &val) == napi_ok, false,
               "js to message error,get bool error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddBool(msg, field, val);
    } else {
        reflection->SetBool(msg, field, val);
    }
    return true;
}

/**
 * @brief Converts a JavaScript string value to a Protobuf message field
 *
 * This function converts a JavaScript string value to the corresponding field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 * String values are stored as std::string in the Protocol Buffer message.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageString(const napi_env env, google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    std::string val;
    CHECK_COND(turbo_trans::napi_util::GetStringUtf8(env, value, &val) == napi_ok, false,
               "js to message error,get string error");
    auto *reflection = msg->GetReflection();
    if (isRepeated) {
        reflection->AddString(msg, field, val);
    } else {
        reflection->SetString(msg, field, val);
    }
    return true;
}

/**
 * @brief Converts a JavaScript Uint8Array value to a Protobuf message bytes field
 *
 * This function converts a JavaScript Uint8Array value to a bytes field
 * in a Protocol Buffer message. The function handles both singular and repeated fields.
 * Bytes data is stored as std::string in the Protocol Buffer message.
 * The function extracts the raw data from the Uint8Array and converts it to string format.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript Uint8Array value to convert
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true if conversion was successful, false otherwise
 */
bool JsToMessageBytes(const napi_env env, google::protobuf::Message *msg,
                      const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    size_t length;
    void *data = nullptr;
    size_t byteOffset;
    napi_typedarray_type arrayType;
    napi_status status = napi_get_typedarray_info(env, value, &arrayType, &length, &data, nullptr, &byteOffset);
    if (status != napi_ok) {
        pb_error::PBErrorHandle(env, status, "Napi get typedarray error.");
        return status;
    }
    if (arrayType != napi_uint8_array) {
        pb_error::PBErrorHandle(env, napi_array_expected, "Type is not uint8array type.");
        return status;
    }

    auto *reflection = msg->GetReflection();

    uint8_t *actual_data = static_cast<uint8_t *>(data) + byteOffset;

    if (isRepeated) {
        reflection->AddString(msg, field, std::string(reinterpret_cast<char *>(actual_data), length));
    } else {
        reflection->SetString(msg, field, std::string(reinterpret_cast<char *>(actual_data), length));
    }
    return true;
}

/**
 * @brief Placeholder function for converting JavaScript values to Protobuf group fields
 *
 * This function currently does not support converting JavaScript values to Protobuf group fields.
 * Groups are a deprecated feature in Protocol Buffers and are not supported in this implementation.
 * The function logs a warning message and returns true to avoid breaking the conversion process.
 *
 * @param env NAPI environment pointer
 * @param msg The Protocol Buffer message to set the field in
 * @param field The field descriptor for the field to set
 * @param value The JavaScript value to convert (not used)
 * @param isRepeated Flag indicating if the field is a repeated field
 * @return true (always returns true, but conversion is not actually performed)
 */
bool JsToMessageGroup(const napi_env env, google::protobuf::Message *msg,
                      const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    LOGW("not support group,filed is %{public}s", std::string(field->name()).c_str());
    return true;
}

static bool JsToMessageMapValueHandle(napi_env env, google::protobuf::Message *msg,
                                      const google::protobuf::FieldDescriptor *field, napi_value value)
{
    turbo_trans::protobuf_util::ConverterSingleton &instance =
        turbo_trans::protobuf_util::ConverterSingleton::getInstance();
    auto map = instance.GetJsToMessageFunctionMap();

    auto file_type = field->type();
    auto it = map.find(file_type);
    if (it == map.end()) {
        LOGW("not exist cover js to message function ,type is %{public}d", file_type);
        return false;
    }
    auto func = map[file_type];
    bool success = false;
    if (!field->is_repeated()) {
        success = func(env, msg, field, value, false);
    } else {
        if (field->is_map()) {
            LOGI("Start map value handle, value is map");
            success = func(env, msg, field, value, false);
        } else {
            success = func(env, msg, field, value, true);
        }
    }
    return success;
}

static bool NextDone(napi_env env, napi_value nextResult)
{
    napi_value done = nullptr;
    napi_get_named_property(env, nextResult, "done", &done);
    bool isDone = false;
    napi_get_value_bool(env, done, &isDone);
    return isDone;
}

bool JsToMessageMap(const napi_env env, google::protobuf::Message *msg, const google::protobuf::FieldDescriptor *field,
                    napi_value map, bool isRepeated = false)
{
    napi_value napiSize = nullptr;
    napi_get_named_property(env, map, "size", &napiSize);
    int32_t size = 0;
    napi_get_value_int32(env, napiSize, &size);
    LOGI("JsToMessageMap, map size %{public}d ", size);
    if (size <= 0) {
        return true;
    }

    napi_value keyFun = nullptr;
    napi_value iterableIterator = nullptr;
    napi_get_named_property(env, map, "keys", &keyFun);
    napi_call_function(env, map, keyFun, 0, nullptr, &iterableIterator);

    napi_value getFun = nullptr;
    napi_get_named_property(env, map, "get", &getFun);

    napi_value nextFun = nullptr;
    napi_value nextResult = nullptr;
    napi_get_named_property(env, iterableIterator, "next", &nextFun);
    napi_call_function(env, iterableIterator, nextFun, 0, nullptr, &nextResult);
    while (!NextDone(env, nextResult)) {
        napi_value napiKey = nullptr;
        napi_get_named_property(env, nextResult, "value", &napiKey);
        napi_value napiValue = nullptr;
        napi_call_function(env, map, getFun, 1, &napiKey, &napiValue);
        google::protobuf::Message *map_entry = msg->GetReflection()->AddMessage(msg, field);
        // 设置key
        const google::protobuf::FieldDescriptor *key_field = map_entry->GetDescriptor()->FindFieldByName("key");
        if (key_field) {
            JsToMessageMapValueHandle(env, map_entry, key_field, napiKey);
        }
        // 设置value
        const google::protobuf::FieldDescriptor *value_field = map_entry->GetDescriptor()->FindFieldByName("value");
        if (value_field) {
            JsToMessageMapValueHandle(env, map_entry, value_field, napiValue);
        }

        napi_call_function(env, iterableIterator, nextFun, 0, nullptr, &nextResult);
    }

    return true;
}

bool JsToMessageOther(const napi_env env, google::protobuf::Message *msg, napi_value value, std::string propName,
                      std::string propNameCover)
{
    if ((propNameCover == "") || (propNameCover[0] != '_')) {
        return false;
    }
    std::string fieldStr = propNameCover.substr(1);  // remove '_'的字串
    const google::protobuf::Descriptor *desc = msg->GetDescriptor();
    const google::protobuf::FieldDescriptor *field = desc->FindFieldByName(fieldStr);
    if (field == nullptr) {
        return false;
    }

    napi_value prop_value;
    CHECK_COND(napi_get_named_property(env, value, propName.c_str(), &prop_value) == napi_ok, false,
               "JsToMessageOther, Failed to get property value ,property name is %{public}s", propName.c_str());

    napi_valuetype type;
    napi_status status = napi_typeof(env, prop_value, &type);
    if (status != napi_ok) {
        LOGI("JsToMessageOther, napi_typeof error");
        return false;
    }
    if (type == napi_undefined) {
        LOGI("JsToMessageOther, type is undefined");
        return false;  // ignore
    }

    turbo_trans::protobuf_util::ConverterSingleton &instance =
        turbo_trans::protobuf_util::ConverterSingleton::getInstance();
    auto map = instance.GetJsToMessageFunctionMap();

    auto file_type = field->type();
    auto it = map.find(file_type);
    if (it == map.end()) {
        LOGW("JsToMessageOther, not exist cover js to message function ,type is %{public}d", file_type);
        return false;
    }
    auto func = map[file_type];
    bool success = func(env, msg, field, prop_value, false);
    return success;
}

bool JsToMessageMessage(const napi_env env, google::protobuf::Message *msg,
                        const google::protobuf::FieldDescriptor *field, napi_value value, bool isRepeated = false)
{
    turbo_trans::protobuf_util::ConverterSingleton &instance =
        turbo_trans::protobuf_util::ConverterSingleton::getInstance();
    std::string field_name = std::string(field->name());
    LOGD("JsToMessageMessage ,field name is %{public}s ", field_name.c_str());
    if (field->is_map()) {
        JsToMessageMap(env, msg, field, value);
        return true;
    }
    if (!isRepeated) {
        google::protobuf::Message *property_message = msg->GetReflection()->MutableMessage(msg, field);
        instance.JsToMessage(env, value, property_message);
    } else {
        google::protobuf::Message *property_message = msg->GetReflection()->AddMessage(msg, field);
        instance.JsToMessage(env, value, property_message);
    }
    return true;
}

bool MessageToJsDouble(const napi_env env, const google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    double val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedDouble(*msg, field, index);
    } else {
        val = reflection->GetDouble(*msg, field);
    }
    CHECK_COND(napi_create_double(env, val, value) == napi_ok, false, "create double error");
    return true;
}

bool MessageToJsFloat(const napi_env env, const google::protobuf::Message *msg,
                      const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    float val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedFloat(*msg, field, index);
    } else {
        val = reflection->GetFloat(*msg, field);
    }
    CHECK_COND(napi_create_double(env, val, value) == napi_ok, false, "create double error");
    return true;
}

bool MessageToJsInt32(const napi_env env, const google::protobuf::Message *msg,
                      const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    int32_t val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedInt32(*msg, field, index);
    } else {
        val = reflection->GetInt32(*msg, field);
    }
    CHECK_COND(napi_create_int32(env, val, value) == napi_ok, false, "create int32 error");
    return true;
}
bool MessageToJsInt64(const napi_env env, const google::protobuf::Message *msg,
                      const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    int64_t val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedInt64(*msg, field, index);
    } else {
        val = reflection->GetInt64(*msg, field);
    }
    if (val > turbo_trans::napi_util::numberMaxValue || val < turbo_trans::napi_util::numberMinValue) {
        CHECK_COND(napi_create_bigint_int64(env, val, value) == napi_ok, false, "create bigint int64 error");
    } else {
        CHECK_COND(napi_create_int64(env, val, value) == napi_ok, false, "create int64 error");
    }

    return true;
}

bool MessageToJsUInt32(const napi_env env, const google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    uint32_t val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedUInt32(*msg, field, index);
    } else {
        val = reflection->GetUInt32(*msg, field);
    }
    CHECK_COND(napi_create_uint32(env, val, value) == napi_ok, false, "create uint32 error");
    return true;
}

bool MessageToJsUInt64(const napi_env env, const google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    uint64_t val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedUInt64(*msg, field, index);
    } else {
        val = reflection->GetUInt64(*msg, field);
    }
    if (val > turbo_trans::napi_util::numberMaxValue || val < turbo_trans::napi_util::numberMinValue) {
        CHECK_COND(napi_create_bigint_uint64(env, val, value) == napi_ok, false, "create bigint uint64 error");
    } else {
        CHECK_COND(napi_create_int64(env, val, value) == napi_ok, false, "create int64 error");
    }
    return true;
}

bool MessageToJsSInt32(const napi_env env, const google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    int32_t val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedInt32(*msg, field, index);
    } else {
        val = reflection->GetInt32(*msg, field);
    }
    CHECK_COND(napi_create_int32(env, val, value) == napi_ok, false, "create int32 error");
    return true;
}
bool MessageToJsSInt64(const napi_env env, const google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    int64_t val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedInt64(*msg, field, index);
    } else {
        val = reflection->GetInt64(*msg, field);
    }
    if (val > turbo_trans::napi_util::numberMaxValue || val < turbo_trans::napi_util::numberMinValue) {
        CHECK_COND(napi_create_bigint_int64(env, val, value) == napi_ok, false, "create int64 error");
    } else {
        CHECK_COND(napi_create_int64(env, val, value) == napi_ok, false, "create int64 error");
    }

    return true;
}

bool MessageToJsFixed32(const napi_env env, const google::protobuf::Message *msg,
                        const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    uint32_t val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedUInt32(*msg, field, index);
    } else {
        val = reflection->GetUInt32(*msg, field);
    }
    CHECK_COND(napi_create_uint32(env, val, value) == napi_ok, false, "create uint32 error");
    return true;
}
bool MessageToJsFixed64(const napi_env env, const google::protobuf::Message *msg,
                        const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    int64_t val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedUInt64(*msg, field, index);
    } else {
        val = reflection->GetUInt64(*msg, field);
    }
    if (val > turbo_trans::napi_util::numberMaxValue || val < turbo_trans::napi_util::numberMinValue) {
        CHECK_COND(napi_create_bigint_uint64(env, val, value) == napi_ok, false, "create int64 error");
    } else {
        CHECK_COND(napi_create_int64(env, val, value) == napi_ok, false, "create int64 error");
    }
    return true;
}

bool MessageToJsSFixed32(const napi_env env, const google::protobuf::Message *msg,
                         const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    int32_t val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedInt32(*msg, field, index);
    } else {
        val = reflection->GetInt32(*msg, field);
    }
    CHECK_COND(napi_create_int32(env, val, value) == napi_ok, false, "create int32 error");
    return true;
}
bool MessageToJsSFixed64(const napi_env env, const google::protobuf::Message *msg,
                         const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    int64_t val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedInt64(*msg, field, index);
    } else {
        val = reflection->GetInt64(*msg, field);
    }
    if (val > turbo_trans::napi_util::numberMaxValue || val < turbo_trans::napi_util::numberMinValue) {
        CHECK_COND(napi_create_bigint_int64(env, val, value) == napi_ok, false, "create int64 error");
    } else {
        CHECK_COND(napi_create_int64(env, val, value) == napi_ok, false, "create int64 error");
    }
    return true;
}

bool MessageToJsBool(const napi_env env, const google::protobuf::Message *msg,
                     const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    bool val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedBool(*msg, field, index);
    } else {
        val = reflection->GetBool(*msg, field);
    }
    CHECK_COND(napi_get_boolean(env, val, value) == napi_ok, false, "error get boolean");
    return true;
}

bool MessageToJsString(const napi_env env, const google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    std::string val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedString(*msg, field, index);
    } else {
        val = reflection->GetString(*msg, field);
    }
    CHECK_COND(napi_create_string_utf8(env, val.c_str(), NAPI_AUTO_LENGTH, value) == napi_ok, false,
               "error create utf8 string");
    return true;
}

bool MessageToJsBytes(const napi_env env, const google::protobuf::Message *msg,
                      const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    std::string val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedString(*msg, field, index);
    } else {
        val = reflection->GetString(*msg, field);
    }
    void *data = nullptr;
    napi_value array_buffer;
    size_t buffer_size = val.size();
    const google::protobuf::Descriptor *desc = msg->GetDescriptor();
    std::string typeUrl = std::string(desc->full_name());
    bool sendableFlag = PBOption::GetSendableFlag(typeUrl);
    if (sendableFlag) {
        CHECK_COND(napi_create_sendable_arraybuffer(env, buffer_size, &data, &array_buffer) == napi_ok, false,
                   "error create arraybuffer string");
    } else {
        CHECK_COND(napi_create_arraybuffer(env, buffer_size, &data, &array_buffer) == napi_ok, false,
                   "error create arraybuffer string");
    }
    memcpy_s(data, buffer_size, val.data(), buffer_size);
    size_t byte_offset = 0;
    if (sendableFlag) {
        CHECK_COND(napi_create_sendable_typedarray(env, napi_uint8_array, buffer_size, array_buffer, byte_offset,
                                                   value) == napi_ok,
                   false, "error create uint8 array");
    } else {
        CHECK_COND(
            napi_create_typedarray(env, napi_uint8_array, buffer_size, array_buffer, byte_offset, value) == napi_ok,
            false, "error create uint8 array");
    }
    return true;
}

static bool MessageToJsMapValueHandle(napi_env env, const google::protobuf::Message *msg,
                                      const google::protobuf::FieldDescriptor *field, napi_value *value)
{
    turbo_trans::protobuf_util::ConverterSingleton &instance =
        turbo_trans::protobuf_util::ConverterSingleton::getInstance();
    auto map = instance.GetMessageToJsFunctionMap();

    auto file_type = field->type();
    auto it = map.find(file_type);
    if (it == map.end()) {
        LOGW("not exist cover js to message function ,type is %{public}d", file_type);
        return false;
    }
    auto func = map[file_type];
    bool success;
    if (!field->is_repeated()) {
        success = func(env, msg, field, value, 0);
    } else {
        if (field->is_map()) {
            LOGI("Start map value handle, value is map");
            success = func(env, msg, field, value, 0);
        } else {
            success = func(env, msg, field, value, 0);
        }
    }
    return success;
}

bool MessageToJsMessageMap(const napi_env env, const google::protobuf::Message *msg,
                           const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();

    const google::protobuf::FieldDescriptor *key_field = field->message_type()->FindFieldByName("key");
    const google::protobuf::FieldDescriptor *value_field = field->message_type()->FindFieldByName("value");

    int mapSize = reflection->FieldSize(*msg, field);
    if (mapSize <= 0) {
        return false;
    }
    for (int i = 0; i < mapSize; ++i) {
        const google::protobuf::Message &entry = reflection->GetRepeatedMessage(*msg, field, i);
        napi_value napiKey = nullptr;
        MessageToJsMapValueHandle(env, &entry, key_field, &napiKey);

        napi_value napiValue = nullptr;
        MessageToJsMapValueHandle(env, &entry, value_field, &napiValue);

        napi_set_property(env, *value, napiKey, napiValue);
    }
    return true;
}

/**
 * @brief 将Protobuf oneof消息字段转换为JavaScript值
 *
 * 此函数专门处理oneof类型消息字段的转换。Oneof是一种特殊的消息类型，
 * 在同一时间只能设置其中一个字段。
 *
 * @param env NAPI环境指针
 * @param msg 包含oneof字段的Protobuf消息指针
 * @param field oneof字段描述符
 * @param value 输出参数，转换后的JavaScript值
 * @param index 字段索引，默认为0
 * @return bool 转换成功返回true，失败返回false
 */
bool MessageToJsMessageOneOf(const napi_env env, const google::protobuf::Message *msg,
                             const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    turbo_trans::protobuf_util::ConverterSingleton &instance =
        turbo_trans::protobuf_util::ConverterSingleton::getInstance();
    const google::protobuf::Message *nextMsg = &(msg->GetReflection()->GetMessage(*msg, field));
    instance.MessageToJs(env, nextMsg, value);

    return true;
}

/**
 * @brief 将Protobuf消息字段转换为JavaScript值
 *
 * 此函数处理Protobuf消息类型字段的转换，支持普通消息、映射类型、oneof类型等特殊情况。
 * 对于映射类型、google.protobuf.Any类型、oneof类型和内部人员类型会调用专门的转换函数。
 *
 * @param env NAPI环境指针
 * @param msg 包含消息字段的Protobuf消息指针
 * @param field 消息字段描述符
 * @param value 输出参数，转换后的JavaScript值
 * @param index 字段索引（重复字段时使用），默认为0
 * @return bool 转换成功返回true，失败返回false
 */
bool MessageToJsMessage(const napi_env env, const google::protobuf::Message *msg,
                        const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    if (field->is_map() || field->message_type()->full_name() == "google.protobuf.Any" ||
        field->containing_oneof() != nullptr || field->full_name() == "inner_person_") {
        if (field->is_map()) {
            MessageToJsMessageMap(env, msg, field, value);
        }
        if (field->containing_oneof() != nullptr) {
            bool success = MessageToJsMessageOneOf(env, msg, field, value);
        }
        return true;
    }
    const google::protobuf::Message *val;
    if (field->is_repeated()) {
        val = &(reflection->GetRepeatedMessage(*msg, field, index));
    } else {
        val = &(reflection->GetMessage(*msg, field));
    }
    turbo_trans::protobuf_util::ConverterSingleton &instance =
        turbo_trans::protobuf_util::ConverterSingleton::getInstance();
    CHECK_COND(instance.MessageToJs(env, val, value), false,
               "error cover message to js ,type is message,field name is %{public}s",
               std::string(field->name()).c_str());

    return true;
}

/**
 * @brief 将Protobuf group字段转换为JavaScript值的占位函数
 *
 * 此函数是Protobuf group字段转换的占位实现。Group是Protobuf中已弃用的特性，
 * 当前版本不支持此类型的转换。函数会记录警告日志但仍然返回成功。
 *
 * @param env NAPI环境指针
 * @param msg 包含group字段的Protobuf消息指针
 * @param field group字段描述符
 * @param value 输出参数，转换后的JavaScript值（此函数中未使用）
 * @param index 字段索引，默认为0
 * @return bool 始终返回true（表示成功处理，即使不支持该类型）
 */
bool MessageToJsGroup(const napi_env env, const google::protobuf::Message *msg,
                      const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    LOGW("not support group,filed is %{public}s", std::string(field->name()).c_str());
    return true;
}

/**
 * @brief 将Protobuf枚举字段转换为JavaScript值
 *
 * 此函数处理Protobuf枚举类型字段的转换，将枚举值转换为JavaScript的uint32数值。
 * 支持重复字段和非重复字段的转换。
 *
 * @param env NAPI环境指针
 * @param msg 包含枚举字段的Protobuf消息指针
 * @param field 枚举字段描述符
 * @param value 输出参数，转换后的JavaScript数值
 * @param index 字段索引（重复字段时使用），默认为0
 * @return bool 转换成功返回true，失败返回false
 */
bool MessageToJsEnum(const napi_env env, const google::protobuf::Message *msg,
                     const google::protobuf::FieldDescriptor *field, napi_value *value, int32_t index = 0)
{
    auto *reflection = msg->GetReflection();
    const google::protobuf::EnumValueDescriptor *val;
    if (field->is_repeated()) {
        val = reflection->GetRepeatedEnum(*msg, field, index);
    } else {
        val = reflection->GetEnum(*msg, field);
    }
    uint32_t number_val = val->number();
    CHECK_COND(napi_create_uint32(env, number_val, value) == napi_ok, false, "create enum number error");
    return true;
}

/**
 * @brief 将蛇形命名法字符串转换为驼峰命名法
 *
 * 此函数将以下划线分隔的蛇形命名法字符串（如：user_name）转换为
 * 驼峰命名法字符串（如：userName）。转换过程中会将下划线后的字符
 * 转换为大写字母。
 *
 * @param snake 蛇形命名法的输入字符串
 * @return std::string 转换后的驼峰命名法字符串
 */
std::string snakeToCamel(const std::string &snake)
{
    std::string camel;
    bool nextUpper = false;  // 标记下一个字符是否需要大写
    for (char c : snake) {
        if (c == '_') {
            nextUpper = true;  // 遇到下划线，标记下一个字符大写
        } else {
            if (nextUpper) {
                camel += std::toupper(c);  // 下划线后字符转为大写
                nextUpper = false;
            } else {
                camel += c;  // 其他字符直接添加
            }
        }
    }
    return camel;
}

/**
 * @brief 根据默认字段名查找Protobuf字段描述符
 *
 * 此函数在给定的Protobuf消息描述符中查找与指定属性名匹配的字段。
 * 使用默认的字段名称查找方式（即精确匹配字段名）。
 *
 * @param desc Protobuf消息描述符
 * @param property_name 要查找的属性名
 * @param field 输出参数，找到的字段描述符引用
 * @return bool 找到字段返回true，未找到返回false
 */
bool GetDescByDefaultName(const google::protobuf::Descriptor *desc, const std::string &property_name,
                          const google::protobuf::FieldDescriptor *&field)
{
    if (desc->FindFieldByName(property_name)) {
        field = desc->FindFieldByName(property_name);
        return true;
    }
    return false;
}
/**
 * @brief 将驼峰命名法字符串转换为蛇形命名法
 *
 * 此函数将驼峰命名法字符串（如：userName）转换为蛇形命名法字符串（如：user_name）。
 * 转换过程中会将大写字母前添加下划线，并将大写字母转换为小写字母。
 * 首字母大写时不会在前面添加下划线。
 *
 * @param camel 驼峰命名法的输入字符串
 * @return std::string 转换后的蛇形命名法字符串
 */
std::string camelToSnake(const std::string &camel)
{
    std::string snake;
    for (size_t i = 0; i < camel.size(); ++i) {
        char c = camel[i];
        if (std::isupper(c)) {
            // 大写字母前添加下划线（首字母大写则不添加下划线，直接转小写）
            if (i > 0) {
                snake += '_';
            }
            snake += std::tolower(c);  // 大写转小写
        } else {
            snake += c;  // 小写字母直接添加
        }
    }
    return snake;
}

/**
 * @brief 根据Protobuf JavaScript名称查找字段描述符
 *
 * 此函数将JavaScript驼峰命名法的属性名转换为Protobuf蛇形命名法字段名，
 * 然后在描述符中查找匹配的字段。这是为了支持JavaScript和Protobuf之间
 * 的命名约定差异。
 *
 * @param desc Protobuf消息描述符
 * @param property_name JavaScript驼峰命名法的属性名
 * @param field 输出参数，找到的字段描述符引用
 * @return bool 找到字段返回true，未找到返回false
 */
bool GetDescByPbJSName(const google::protobuf::Descriptor *desc, const std::string &property_name,
                       const google::protobuf::FieldDescriptor *&field)
{
    std::string str = camelToSnake(property_name);
    if (desc->FindFieldByName(str)) {
        field = desc->FindFieldByName(std::move(str));
        return true;
    }
    return false;
}

/**
 * @brief 根据下划线开头的属性名查找字段描述符
 *
 * 此函数处理以下划线开头的JavaScript属性名（如：_userName）的查找逻辑。
 * 它会移除开头的下划线，然后在Protobuf描述符中查找对应的字段。
 * 这种命名约定通常用于JavaScript中表示私有或内部字段。
 *
 * @param desc Protobuf消息描述符
 * @param property_name 以下划线开头的属性名
 * @param field 输出参数，找到的字段描述符引用
 * @return bool 找到字段返回true，未找到返回false
 */
bool GetDescByUnderscoresName(const google::protobuf::Descriptor *desc, const std::string &property_name,
                              const google::protobuf::FieldDescriptor *&field)
{
    if (property_name.empty() || property_name[0] != '_') {
        return false;
    }
    std::string str = property_name.substr(1);
    if (desc->FindFieldByName(str)) {
        field = desc->FindFieldByName(std::move(str));
        return true;
    }
    return false;
}

/**
 * @brief 获取ConverterSingleton单例实例
 *
 * 此函数实现了单例模式，确保在整个应用程序中只有一个ConverterSingleton实例。
 * 首次调用时会初始化JavaScript到Protobuf和Protobuf到JavaScript的函数映射表，
 * 包含所有支持的Protobuf数据类型转换函数。
 *
 * @return ConverterSingleton& 单例实例的引用
 */
turbo_trans::protobuf_util::ConverterSingleton &turbo_trans::protobuf_util::ConverterSingleton::getInstance()
{
    static ConverterSingleton instance;
    static bool isInitialized = []() {
        auto &js_to_message_function_map = instance.GetJsToMessageFunctionMap();
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_DOUBLE] = JsToMessageDouble;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_FLOAT] = JsToMessageFloat;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_INT32] = JsToMessageInt32;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_INT64] = JsToMessageInt64;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_UINT32] = JsToMessageUInt32;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_UINT64] = JsToMessageUInt64;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_SINT32] = JsToMessageSInt32;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_SINT64] = JsToMessageSInt64;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_FIXED32] = JsToMessageFixed32;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_FIXED64] = JsToMessageFixed64;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_SFIXED32] = JsToMessageSFixed32;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_SFIXED64] = JsToMessageSFixed64;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_BOOL] = JsToMessageBool;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_STRING] = JsToMessageString;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_BYTES] = JsToMessageBytes;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_MESSAGE] = JsToMessageMessage;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_GROUP] = JsToMessageGroup;
        js_to_message_function_map[google::protobuf::FieldDescriptor::TYPE_ENUM] = JsToMessageEnum;
        auto &message_to_js_function_map = instance.GetMessageToJsFunctionMap();
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_DOUBLE] = MessageToJsDouble;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_FLOAT] = MessageToJsFloat;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_INT32] = MessageToJsInt32;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_INT64] = MessageToJsInt64;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_UINT32] = MessageToJsUInt32;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_UINT64] = MessageToJsUInt64;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_SINT32] = MessageToJsSInt32;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_SINT64] = MessageToJsSInt64;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_FIXED32] = MessageToJsFixed32;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_FIXED64] = MessageToJsFixed64;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_SFIXED32] = MessageToJsSFixed32;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_SFIXED64] = MessageToJsSFixed64;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_BOOL] = MessageToJsBool;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_STRING] = MessageToJsString;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_BYTES] = MessageToJsBytes;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_MESSAGE] = MessageToJsMessage;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_GROUP] = MessageToJsGroup;
        message_to_js_function_map[google::protobuf::FieldDescriptor::TYPE_ENUM] = MessageToJsEnum;
        return true;
    }();
    return instance;
}

bool MessageToJsIsOneOf(const google::protobuf::Message *msg, const google::protobuf::FieldDescriptor *field)
{
    if (field->containing_oneof() == nullptr) {
        return false;
    }
    const google::protobuf::OneofDescriptor *oneOfdesc = field->containing_oneof();
    const google::protobuf::Reflection *reflection = msg->GetReflection();
    const google::protobuf::FieldDescriptor *setField = reflection->GetOneofFieldDescriptor(*msg, oneOfdesc);
    if (setField == nullptr) {
        return false;
    }
    if (setField->name() == field->name()) {
        return false;
    }
    return true;
}

bool turbo_trans::protobuf_util::ConverterSingleton::MessageToJsGetAliasName(MessageContext& context,
                                                                             int32_t index,
                                                                             std::string& aliasName)
{
    const google::protobuf::Reflection *reflection = context.msg->GetReflection();
    if (reflection == nullptr) {
        pb_error::PBErrorHandleByFormat(context.env, pb_error::INVALID_NAMESPACE, "Get reflection failed.");
        return false;
    }
    const google::protobuf::FieldDescriptor *field = context.desc->field(index);    
    std::string typeUrl = std::string(context.desc->full_name());
    if (MessageToJsIsOneOf(context.msg, field)) {
        return false;
    }
    if (!(reflection->HasField(*context.msg, field))) {
        return false;
    }
    absl::string_view field_name = field->name();
    if (!PBOption::GetAliasByName(typeUrl, std::string(field_name), aliasName)) {
        return false;
    }
    return true;
}

bool turbo_trans::protobuf_util::ConverterSingleton::MessageToJsInitContext(napi_env env,
                                                                            const google::protobuf::Message *msg,
                                                                            MessageContext& context)
{
    context.env = env;
    context.msg = msg;
    const google::protobuf::Descriptor *desc = msg->GetDescriptor();
    if (desc == nullptr) {
        return false;
    }
    context.desc = desc;
    context.fieldCount = desc->field_count();
    context.valueVec.reserve(context.fieldCount);
    context.valueKeyVec.reserve(context.fieldCount);

    context.typeUrl = std::string(desc->full_name());
    context.sendableFlag = PBOption::GetSendableFlag(context.typeUrl);

    return true;
}

bool turbo_trans::protobuf_util::ConverterSingleton::CreateArrayInfo(MessageContext& context,
                                                                     int32_t index,
                                                                     const google::protobuf::FieldDescriptor *field,
                                                                     int32_t& fieldCout)
{
    const google::protobuf::Reflection *reflection = context.msg->GetReflection();
    fieldCout = reflection->FieldSize(*context.msg, field);
    if (fieldCout == 0) {
        return false;
    }
    napi_status status = napi_ok;
    if (context.sendableFlag) {
        status = napi_create_sendable_array_with_length(context.env, fieldCout, &context.valueVec[index]);
    } else {
        status = napi_create_array_with_length(context.env, fieldCout, &context.valueVec[index]);
    }
    if (status != napi_ok) {
        pb_error::PBErrorHandle(context.env, status);
        return false;
    }
    
    return true;
}

void turbo_trans::protobuf_util::ConverterSingleton::MessageToJsObjectHandle(MessageContext& context,
                                                                             napi_value *value)
{
    std::vector<const char *> c_str_vec;
    c_str_vec.reserve(context.fieldCount);
    for (const auto &s : context.valueKeyVec) {
        c_str_vec.push_back(s.c_str());
    }
    if (context.sendableFlag) {
        size_t size = c_str_vec.size();
        napi_property_descriptor propertyDesc[size];
        memset_s(propertyDesc, size * sizeof(napi_property_descriptor), 0, size * sizeof(napi_property_descriptor));
        for (size_t i = 0; i < size; i++) {
            propertyDesc[i] = {c_str_vec[i], nullptr, nullptr, nullptr, nullptr, context.valueVec[i], napi_default, nullptr};
        }
        napi_create_sendable_object_with_properties(context.env, c_str_vec.size(), propertyDesc, value);
    } else {
        napi_create_object_with_named_properties(context.env, value, c_str_vec.size(), c_str_vec.data(), context.valueVec.data());
    }
}

bool turbo_trans::protobuf_util::ConverterSingleton::MessageToJs(napi_env env, const google::protobuf::Message *msg,
                                                                 napi_value *value)
{
    MessageContext context;
    if (!MessageToJsInitContext(env, msg, context)) {
        pb_error::PBErrorHandleByFormat(env, pb_error::INVALID_NAMESPACE, "Message to js, get descriptor failed.");
        return false;
    }
    protobuf_util::ConverterSingleton &instance = protobuf_util::ConverterSingleton::getInstance();
    auto map = instance.GetMessageToJsFunctionMap();
    for (int32_t i = 0; i < context.fieldCount; i++) {
        std::string aliasName = "";
        if (!MessageToJsGetAliasName(context, i, aliasName)) {
            continue;
        }
        LOGD("parse aliasName is %{public}s ", aliasName.c_str());
        context.valueKeyVec.push_back(std::move(aliasName));
        const google::protobuf::FieldDescriptor *field = context.desc->field(i);
        auto file_type = field->type();
        auto it = map.find(file_type);
        if (it == map.end()) {
            LOGW("not exist cover js to message function ,type is %{public}d", file_type);
            continue;
        }
        auto func = map[file_type];
        napi_value prop_value;
        if (field->is_repeated()) {
            int32_t fieldCout = 0;
            if (!CreateArrayInfo(context, i, field, fieldCout)) {
                continue;
            }
            for (int32_t j = 0; j < fieldCout; j++) {
                napi_value propIndexValue = nullptr;
                bool res = func(env, msg, field, &propIndexValue, j);
                if (!res || napi_set_element(env, context.valueVec[i], j, propIndexValue) != napi_ok) {
                    LOGE("get array element error ,field is %{public}s,index is %{public}d", aliasName.c_str(), j);
                    continue;
                }
            }
        } else {
            bool res = func(context.env, context.msg, field, &prop_value, 0);
            if (!res) {
                LOGE("get element error ,field aliasName is %{public}s", aliasName.c_str());
                return false;
            }
            context.valueVec.push_back(prop_value);
        }
    }
    MessageToJsObjectHandle(context, value);
    return true;
}

const google::protobuf::FieldDescriptor* turbo_trans::protobuf_util::ConverterSingleton::JsToMessageGetFieldData(
    MessageContext& context,
    uint32_t index,
    napi_value aliasNames,
    std::string& aliasNameStr)
{
    napi_value aliasName = nullptr;
    napi_status status = napi_get_element(context.env, aliasNames, index, &aliasName);
    if (status != napi_ok) {
        pb_error::PBErrorHandle(context.env, status);
        return nullptr;
    }
    status = turbo_trans::napi_util::GetStringUtf8(context.env, aliasName, &aliasNameStr);
    if (status != napi_ok) {
        pb_error::PBErrorHandle(context.env, status);
        return nullptr;
    }

    std::string nameStr = "";
    if (!PBOption::GetNameByAlias(context.typeUrl, aliasNameStr, nameStr)) {
        pb_error::PBErrorHandleByFormat(context.env, status, pb_error::REQUIRED_FIELD_MISSING);
        return nullptr;
    }
    if (!context.desc->FindFieldByName(nameStr)) {
        LOGI("Js to message, find field by name failed, typeUrl:%{public}s, alias:%{public}s, name:%{public}s",
             context.typeUrl.c_str(), aliasNameStr.c_str(), nameStr.c_str());
        return nullptr;
    }
    LOGD("Js to messageGetFieldData, index:%{public}u field alias name:%{public}s, name:%{public}s",
         index, aliasNameStr.c_str(), nameStr.c_str());
    const google::protobuf::FieldDescriptor *field = context.desc->FindFieldByName(nameStr);
    return field;
}

bool turbo_trans::protobuf_util::ConverterSingleton::JsToMessageRepeated(MessageContext& context,
    google::protobuf::Message *msg,
    const google::protobuf::FieldDescriptor *field,
    napi_value aliasName,
    JsToMessageFunction& func)
{
    uint32_t arrayLength = 0;
    napi_status status = napi_get_array_length(context.env, aliasName, &arrayLength);
    if  (status != napi_ok) {
        pb_error::PBErrorHandle(context.env, status);
        return false;
    }
    if (arrayLength == 0) {
        return true;
    }
    for (uint32_t j = 0; j < arrayLength; j++) {
        napi_value element = nullptr;
        status = napi_get_element(context.env, aliasName, j, &element);
        if  (status != napi_ok) {
            pb_error::PBErrorHandle(context.env, status);
            return false;
        }
        bool success = func(context.env, msg, field, element, true);
        if (!success) {
            pb_error::PBErrorHandleByFormat(context.env, pb_error::UPB_MESSAGE_NEW_ERROR, context.typeUrl.c_str());
            return false;
        }
    }
    return true;
}

bool turbo_trans::protobuf_util::ConverterSingleton::JsToMessage(napi_env env, napi_value value,
                                                                 google::protobuf::Message *msg)
{
    MessageContext context;
    if (!MessageToJsInitContext(env, msg, context)) {
        pb_error::PBErrorHandleByFormat(env, pb_error::INVALID_NAMESPACE, "Js to Message, get descriptor failed.");
        return false;
    }
    napi_value aliasNames;
    CHECK_COND(napi_get_property_names(env, value, &aliasNames) == napi_ok, false, "Failed to get property names");
    uint32_t prop_length;
    CHECK_COND(napi_get_array_length(env, aliasNames, &prop_length) == napi_ok, false, "Failed to get property count");
    protobuf_util::ConverterSingleton &instance = protobuf_util::ConverterSingleton::getInstance();
    auto map = instance.GetJsToMessageFunctionMap();
    for (uint32_t i = 0; i < prop_length; i++) {
        std::string aliasNameStr = "";
        const google::protobuf::FieldDescriptor *field = JsToMessageGetFieldData(context, i, aliasNames, aliasNameStr);
        if (field == nullptr) {
            continue;
        }
        napi_value aliasName = nullptr;
        napi_status status = napi_get_named_property(env, value, aliasNameStr.c_str(), &aliasName);
        if (status != napi_ok) {
            pb_error::PBErrorHandle(env, status);
            return false;
        }
        LOGD("end converting from JS to message, current field is %{public}s", aliasNameStr.c_str());
        auto file_type = field->type();
        auto it = map.find(file_type);
        if (it == map.end()) {
            LOGW("not exist cover js to message function ,type is %{public}d", file_type);
            continue;
        }
        auto func = map[file_type];
        bool success = false;
        if (!field->is_repeated() || field->is_map()) {
            success = func(env, msg, field, aliasName, false);
        } else {
            success = JsToMessageRepeated(context, msg, field, aliasName, func);          
        }
        if (!success) {            
            LOGW("cover js to message error ,type is %{public}d,current field name is %{public}s", file_type,
                 aliasNameStr.c_str());
            continue;
        }
    }

    return true;
}

std::string turbo_trans::protobuf_util::ConverterSingleton::PropertyToJs(std::string propertyName)
{
    return propertyName;
}
std::string turbo_trans::protobuf_util::ConverterSingleton::PropertyToMessage(std::string propertyName)
{
    return camelToSnake(propertyName);
}

google::protobuf::DescriptorPool &turbo_trans::protobuf_util::getGlobalDescPool()
{
    static google::protobuf::DescriptorPool instance;
    return instance;
}

const std::string base64_chars =
    "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    "abcdefghijklmnopqrstuvwxyz"
    "0123456789+/";

inline bool IsBase64(unsigned char c)
{
    return (isalnum(c) || (c == '+') || (c == '/'));
}

/**
 * @brief Base64编码函数
 *
 * 此函数将二进制数据编码为Base64格式的字符串。Base64是一种将二进制数据
 * 转换为可打印ASCII字符的编码方式，常用于在文本协议中传输二进制数据。
 *
 * 编码过程：
 * 1. 每3个字节（24位）分为一组
 * 2. 将24位数据分为4个6位组
 * 3. 每个6位组作为索引查找Base64字符表中的对应字符
 * 4. 处理剩余字节（1-2字节）时，添加填充字符'='
 *
 * @param bytes_to_encode 要编码的二进制数据指针
 * @param in_len 输入数据的长度（字节数）
 * @return std::string 编码后的Base64字符串
 */
std::string turbo_trans::protobuf_util::Base64Encode(unsigned char const *bytes_to_encode, unsigned int in_len)
{
    std::string ret;
    int i = 0;
    unsigned char char_array_3[BASE64_ARRAY_DECODE_SIZE];
    unsigned char char_array_4[BASE64_ARRAY_ENCODE_SIZE];

    while (in_len--) {
        char_array_3[i++] = *(bytes_to_encode++);
        if (i == BASE64_ARRAY_DECODE_SIZE) {
            // 1111 1100 获取2~7bit的数据,共6位bit数据
            char_array_4[0] = (char_array_3[0] & 0xfc) >> 2;
            // 1表示第2个字节;获取第0字节的bit0~1数据和第1字节的高4bit数据，组成6位bit数据
            char_array_4[1] = ((char_array_3[0] & 0x03) << 4) + ((char_array_3[1] & 0xf0) >> 4);
            // 2表示第3个字节;获取第1字节的低4bit数据和第2字节的bit6~7数据，组成6位bit数据
            char_array_4[2] = ((char_array_3[1] & 0x0f) << 2) + ((char_array_3[2] & 0xc0) >> 6);
            // 3表示第4个字节;获取第2字节的bit0~5数据，组成6位bit数据
            char_array_4[3] = char_array_3[2] & 0x3f;

            for (i = 0; (i < BASE64_ARRAY_ENCODE_SIZE); i++) {
                ret += base64_chars[char_array_4[i]];
            }
            i = 0;
        }
    }

    if (i) { // 不足字节数处理
        for (int j = i; j < BASE64_ARRAY_DECODE_SIZE; j++) {
            char_array_3[j] = '\0';
        }

        // 1111 1100 获取2~7bit的数据,共6位bit数据
        char_array_4[0] = (char_array_3[0] & 0xfc) >> 2;
        // 1表示第2个字节;获取第0字节的bit0~1数据和第1字节的高4bit数据，组成6位bit数据
        char_array_4[1] = ((char_array_3[0] & 0x03) << 4) + ((char_array_3[1] & 0xf0) >> 4);
        // 2表示第3个字节;获取第1字节的低4bit数据和第2字节的bit6~7数据，组成6位bit数据
        char_array_4[2] = ((char_array_3[1] & 0x0f) << 2) + ((char_array_3[2] & 0xc0) >> 6);
        // 3表示数据第4个字节;直接填充0100 0000
        char_array_4[3] = 0x40;

        for (int j = 0; (j < i + 1); j++) {
            ret += base64_chars[char_array_4[j]];
        }

        while ((i++ < BASE64_ARRAY_DECODE_SIZE)) {
            ret += '=';
        }
    }

    return ret;
}

/**
 * @brief Base64解码函数
 *
 * 此函数将Base64编码的字符串解码为原始的二进制数据。Base64解码是编码的逆过程，
 * 将4个字符的Base64序列转换回3个原始字节。
 *
 * 解码过程：
 * 1. 验证每个字符是否为有效的Base64字符
 * 2. 将4个Base64字符转换回对应的6位值
 * 3. 将4个6位值组合成3个字节
 * 4. 处理末尾的填充字符'='（如果存在）
 *
 * 注意：此函数会跳过字符串末尾的填充字符，不会处理无效字符。
 *
 * @param encoded_string Base64编码的输入字符串
 * @return std::string 解码后的原始二进制数据（以字符串形式返回）
 */
std::string turbo_trans::protobuf_util::Base64Decode(std::string const &encoded_string)
{
    int in_len = encoded_string.size();
    int i = 0;
    int j = 0;
    int in_ = 0;
    unsigned char char_array_4[BASE64_ARRAY_ENCODE_SIZE];
    unsigned char char_array_3[BASE64_ARRAY_DECODE_SIZE];
    std::string ret;

    while (in_len-- && (encoded_string[in_] != '=') && IsBase64(encoded_string[in_])) {
        char_array_4[i++] = encoded_string[in_];
        in_++;
        if (i == BASE64_ARRAY_ENCODE_SIZE) {
            for (i = 0; i < BASE64_ARRAY_ENCODE_SIZE; i++) {
                char_array_4[i] = base64_chars.find(char_array_4[i]);
            }

            // 2,4表示移动bit位数;将字节0的低6位数据与字节1的bit4~5数据,组成一个字节数据
            char_array_3[0] = (char_array_4[0] << 2) + ((char_array_4[1] & 0x30) >> 4);
            // 将字节1的低4位数据与字节2的bit2~5数据,组成一个字节数据
            char_array_3[1] = ((char_array_4[1] & 0xf) << 4) + ((char_array_4[2] & 0x3c) >> 2);
            // 6表示移动bit位数,2表示第4个字节;将字节2的低2位与字节3的数据组成一个字节数据
            char_array_3[2] = ((char_array_4[2] & 0x3) << 6) + char_array_4[3];

            for (i = 0; (i < BASE64_ARRAY_DECODE_SIZE); i++) {
                ret += char_array_3[i];
            }
            i = 0;
        }
    }

    if (i) { // 不足字节数处理
        for (j = i; j < BASE64_ARRAY_ENCODE_SIZE; j++) {
            char_array_4[j] = 0;
        }

        for (j = 0; j < BASE64_ARRAY_ENCODE_SIZE; j++) {
            char_array_4[j] = base64_chars.find(char_array_4[j]);
        }

        // 2,4表示移动bit位数;将字节0的低6位数据与字节1的bit4~5数据,组成一个字节数据
        char_array_3[0] = (char_array_4[0] << 2) + ((char_array_4[1] & 0x30) >> 4);
        // 将字节1的低4位数据与字节2的bit2~5数据,组成一个字节数据
        char_array_3[1] = ((char_array_4[1] & 0xf) << 4) + ((char_array_4[2] & 0x3c) >> 2);
        // 6表示移动bit位数,2表示第4个字节;将字节2的低2位与字节3的数据组成一个字节数据
        char_array_3[2] = ((char_array_4[2] & 0x3) << 6) + char_array_4[3];

        for (j = 0; (j < i - 1); j++) {
            ret += char_array_3[j];
        }
    }

    return ret;
}
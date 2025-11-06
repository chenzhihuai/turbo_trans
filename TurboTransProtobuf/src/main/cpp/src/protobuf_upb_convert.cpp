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
#include <unordered_map>
#include <functional>
#include "napi_util.h"
#include "protobuf_upb_convert.h"
#include "pb_option.h"

// -----------------------------------------------------------------------------------------------------------------
// upb -> js
// -----------------------------------------------------------------------------------------------------------------

using JsToFieldHandler = std::function<bool(napi_env env, napi_value fieldVal, upb_Message* msg,
    const upb_MiniTableField* field, upb_Arena* arena)>;

static bool HandleStringField(napi_env env, napi_value fieldVal, upb_Message* msg, const upb_MiniTableField* field,
                              upb_Arena* arena)
{
    size_t value_size = 0;
    CHECK_NAPI_STATUS(napi_get_value_string_utf8(env, fieldVal, nullptr, 0, &value_size),
                      "Failed to get string length");

    char* value_data = static_cast<char*>(upb_Arena_Malloc(arena, value_size + 1));
    if (!value_data) return false;

    CHECK_NAPI_STATUS(napi_get_value_string_utf8(env, fieldVal, value_data, value_size + 1, &value_size),
                      "Failed to get string data");

    upb_StringView value_view = {value_data, value_size};
    upb_Message_SetString(msg, field, value_view, arena);
    return true;
}

static bool HandleInt32Field(napi_env env, napi_value fieldVal, upb_Message* msg, const upb_MiniTableField* field,
                             upb_Arena* arena)
{
    int32_t value;
    if (napi_get_value_int32(env, fieldVal, &value) != napi_ok) return false;
    upb_Message_SetInt32(msg, field, value, arena);
    return true;
}

static bool HandleInt64Field(napi_env env, napi_value fieldVal, upb_Message* msg, const upb_MiniTableField* field,
                             upb_Arena* arena)
{
    int64_t value;
    if (napi_get_value_int64(env, fieldVal, &value) != napi_ok) return false;
    upb_Message_SetInt64(msg, field, value, arena);
    return true;
}

static bool HandleUInt32Field(napi_env env, napi_value fieldVal, upb_Message* msg, const upb_MiniTableField* field,
                              upb_Arena* arena)
{
    uint32_t value;
    if (napi_get_value_uint32(env, fieldVal, &value) != napi_ok) return false;
    upb_Message_SetUInt32(msg, field, value, arena);
    return true;
}

static bool HandleUInt64Field(napi_env env, napi_value fieldVal, upb_Message* msg, const upb_MiniTableField* field,
                              upb_Arena* arena)
{
    int64_t value;
    if (napi_get_value_int64(env, fieldVal, &value) != napi_ok) return false;
    upb_Message_SetUInt64(msg, field, value, arena);
    return true;
}

static bool HandleBoolField(napi_env env, napi_value fieldVal, upb_Message* msg, const upb_MiniTableField* field,
                            upb_Arena* arena)
{
    bool value;
    if (napi_get_value_bool(env, fieldVal, &value) != napi_ok) return false;
    upb_Message_SetBool(msg, field, value, arena);
    return true;
}

static bool HandleEnumField(napi_env env, napi_value fieldVal, upb_Message* msg, const upb_MiniTableField* field,
                            upb_Arena* arena)
{
    int32_t value;
    if (napi_get_value_int32(env, fieldVal, &value) != napi_ok) return false;
    upb_Message_SetInt32(msg, field, value, arena);
    return true;
}

static bool HandleBytesField(napi_env env, napi_value fieldVal, upb_Message* msg, const upb_MiniTableField* field,
                             upb_Arena* arena)
{
    size_t length;
    void* data;
    size_t byte_offset;
    turbo_trans::napi_util::GetUint8Array(env, fieldVal, &length, &data, nullptr, &byte_offset);
    upb_StringView value_view = {reinterpret_cast<const char*>(data), length};
    upb_Message_SetString(msg, field, value_view, arena);
    return true;
}

static bool HandleFloatField(napi_env env, napi_value fieldVal, upb_Message* msg, const upb_MiniTableField* field,
                             upb_Arena* arena)
{
    double temp;
    if (napi_get_value_double(env, fieldVal, &temp) != napi_ok) return false;
    upb_Message_SetFloat(msg, field, static_cast<float>(temp), arena);
    return true;
}

static bool HandleDoubleField(napi_env env, napi_value fieldVal, upb_Message* msg, const upb_MiniTableField* field,
                              upb_Arena* arena)
{
    double value;
    if (napi_get_value_double(env, fieldVal, &value) != napi_ok) return false;
    upb_Message_SetDouble(msg, field, value, arena);
    return true;
}

static std::unordered_map<upb_FieldType, JsToFieldHandler> InitJsToScalarFieldHandlerMap()
{
    return {
        {kUpb_FieldType_String, HandleStringField},
        {kUpb_FieldType_Int32, HandleInt32Field},
        {kUpb_FieldType_SInt32, HandleInt32Field},
        {kUpb_FieldType_Fixed32, HandleInt32Field},
        {kUpb_FieldType_Int64, HandleInt64Field},
        {kUpb_FieldType_SInt64, HandleInt64Field},
        {kUpb_FieldType_Fixed64, HandleInt64Field},
        {kUpb_FieldType_UInt32, HandleUInt32Field},
        {kUpb_FieldType_UInt64, HandleUInt64Field},
        {kUpb_FieldType_Bool, HandleBoolField},
        {kUpb_FieldType_Enum, HandleEnumField},
        {kUpb_FieldType_Bytes, HandleBytesField},
        {kUpb_FieldType_Float, HandleFloatField},
        {kUpb_FieldType_Double, HandleDoubleField},
    };
}

/**
 * js object -> upb message
 * @param env
 * @param fieldVal
 * @param msg
 * @param field
 * @param fieldDef
 * @param arena
 * @return
 */
bool JSObjectToUpbMessageField(napi_env env, napi_value fieldVal, upb_Message* msg, const upb_MiniTableField* field,
                               const upb_FieldDef* fieldDef, upb_Arena* arena)
{
    const upb_MessageDef* nestedMsgDef = upb_FieldDef_MessageSubDef(fieldDef);
    upb_Message* nestedMsg = upb_Message_New(upb_MessageDef_MiniTable(nestedMsgDef), arena);
    if (!nestedMsg) {
        return false;
    }

    if (!protobuf_upb_convert::JSObjectToUpbMessage(env, fieldVal, nestedMsg, nestedMsgDef, arena)) {
        return false;
    }

    upb_Message_SetMessage(msg, field, nestedMsg);
    return true;
}

static upb_CType GetUpbCTypeFromUpbFieldType(upb_FieldType fieldType)
{
    switch (fieldType) {
        case kUpb_FieldType_String:
        case kUpb_FieldType_Bytes:
            return kUpb_CType_String;
        case kUpb_FieldType_Int32:
        case kUpb_FieldType_SInt32:
        case kUpb_FieldType_Fixed32:
            return kUpb_CType_Int32;
        case kUpb_FieldType_Int64:
        case kUpb_FieldType_SInt64:
        case kUpb_FieldType_Fixed64:
            return kUpb_CType_Int64;
        case kUpb_FieldType_UInt32:
            return kUpb_CType_UInt32;
        case kUpb_FieldType_UInt64:
            return kUpb_CType_UInt64;
        case kUpb_FieldType_Bool:
            return kUpb_CType_Bool;
        case kUpb_FieldType_Enum:
            return kUpb_CType_Int32;
        case kUpb_FieldType_Float:
            return kUpb_CType_Float;
        case kUpb_FieldType_Double:
            return kUpb_CType_Double;
        case kUpb_FieldType_Message:
            return kUpb_CType_Message;
        default:
            return kUpb_CType_String;
    }
}

/**
 * js array -> upb repeated
 * @param env
 * @param fieldVal
 * @param msg
 * @param field
 * @param fieldDef
 * @param arena
 * @return
 */
static bool JSArrayToUpbRepeatedField(napi_env env, napi_value fieldVal, upb_Message* msg,
                                      const upb_MiniTableField* field, const upb_FieldDef* fieldDef, upb_Arena* arena)
{
    bool isArray = false;
    napi_is_array(env, fieldVal, &isArray);
    if (!isArray) {
        return false;
    }

    uint32_t length = 0;
    napi_get_array_length(env, fieldVal, &length);

    upb_FieldType fieldType = upb_MiniTableField_Type(field);
    
    upb_MessageValue field_value = upb_Message_GetField(msg, field, upb_MessageValue{});
    upb_Array* arr = nullptr;
    if (!field_value.array_val) {
        upb_CType cType = GetUpbCTypeFromUpbFieldType(fieldType);
        arr = upb_Array_New(arena, cType);
        if (!arr) {
            return false;
        }
        
        upb_MessageValue new_value = {.array_val = arr};
        upb_Message_SetBaseField(msg, field, &new_value);  // 设置数组字段
    } else {
        arr = const_cast<upb_Array*>(field_value.array_val);
    }
    
    for (uint32_t i = 0; i < length; i++) {
        napi_value element;
        napi_get_element(env, fieldVal, i, &element);

        upb_MessageValue val{};
        
        switch (fieldType) {
            case kUpb_FieldType_Int32:
            case kUpb_FieldType_SInt32:
            case kUpb_FieldType_Fixed32: {
                int32_t v = 0;
                if (napi_get_value_int32(env, element, &v) != napi_ok) return false;
                val.int32_val = v;
                break;
            }
            case kUpb_FieldType_Int64:
            case kUpb_FieldType_SInt64:
            case kUpb_FieldType_Fixed64: {
                int64_t v = 0;
                if (napi_get_value_int64(env, element, &v) != napi_ok) return false;
                val.int64_val = v;
                break;
            }
            case kUpb_FieldType_UInt32: {
                uint32_t v = 0;
                if (napi_get_value_uint32(env, element, &v) != napi_ok) return false;
                val.uint32_val = v;
                break;
            }
            case kUpb_FieldType_UInt64: {
                int64_t v = 0;
                if (napi_get_value_int64(env, element, &v) != napi_ok) return false;
                val.uint64_val = static_cast<uint64_t>(v);
                break;
            }
            case kUpb_FieldType_Bool: {
                bool v = false;
                if (napi_get_value_bool(env, element, &v) != napi_ok) return false;
                val.bool_val = v;
                break;
            }
            case kUpb_FieldType_Float: {
                double temp = 0;
                if (napi_get_value_double(env, element, &temp) != napi_ok) return false;
                val.float_val = static_cast<float>(temp);
                break;
            }
            case kUpb_FieldType_Double: {
                double v = 0;
                if (napi_get_value_double(env, element, &v) != napi_ok) return false;
                val.double_val = v;
                break;
            }
            case kUpb_FieldType_Enum: {
                int32_t v = 0;
                if (napi_get_value_int32(env, element, &v) != napi_ok) return false;
                val.int32_val = v;
                break;
            }
            case kUpb_FieldType_String:
            case kUpb_FieldType_Bytes: {
                size_t len = 0;
                napi_get_value_string_utf8(env, element, nullptr, 0, &len);
                char* buf = static_cast<char*>(upb_Arena_Malloc(arena, len + 1));
                napi_get_value_string_utf8(env, element, buf, len + 1, &len);
                val.str_val = upb_StringView{buf, len};
                break;
            }
            case kUpb_FieldType_Message: {
                const upb_MessageDef* subDef = upb_FieldDef_MessageSubDef(fieldDef);
                upb_Message* subMsg = upb_Message_New(upb_MessageDef_MiniTable(subDef), arena);
                if (!protobuf_upb_convert::JSObjectToUpbMessage(env, element, subMsg, subDef, arena)) {
                    return false;
                }
                val.msg_val = subMsg;
                break;
            }
            default:
                return false;
        }
        
        if (!upb_Array_Append(arr, val, arena)) {
            return false;  
        }
    }
    return true;
}

/**
 * js map -> upb map
 * @param env
 * @param fieldVal
 * @param msg
 * @param field
 * @param fieldDef
 * @param arena
 * @return
 */
static bool JSMapToUpbMapField(napi_env env, napi_value fieldVal, upb_Message* msg, const upb_MiniTableField* field,
                        const upb_FieldDef* fieldDef, upb_Arena* arena)
{
    // TODO map 类型处理
    return true;
}


/**
 * js basic field -> upb basic field
 * @param env
 * @param fieldVal
 * @param msg
 * @param field
 * @param fieldDef
 * @param arena
 * @return
 */
static bool JSObjectToUpbScalarField(napi_env env, napi_value fieldVal, upb_Message* msg,
                                     const upb_MiniTableField* field, const upb_FieldDef* fieldDef, upb_Arena* arena)
{
    // required 检查使用 FieldDef
    if (upb_FieldDef_Label(fieldDef) == kUpb_Label_Required) {
        napi_valuetype valType;
        napi_typeof(env, fieldVal, &valType);
        if (valType == napi_undefined || valType == napi_null) {
            LOGE("Required field [%s] missing", upb_FieldDef_Name(fieldDef));
            return false;
        }
    }
    
    static auto handlerMap = InitJsToScalarFieldHandlerMap();
    auto it = handlerMap.find(upb_MiniTableField_Type(field));
    if (it == handlerMap.end()) {
        LOGE("Unsupported field type: %d", upb_MiniTableField_Type(field));
        return false;
    }
    return it->second(env, fieldVal, msg, field, arena);
}

static bool JSObjectToUpbFieldByLabel(napi_env env, napi_value fieldVal, upb_Message* msg,
                                      const upb_MiniTableField* field,const upb_FieldDef* fieldDef, upb_Arena* arena)
{
    if (upb_FieldDef_IsMap(fieldDef)) {
        // map
        return JSMapToUpbMapField(env, fieldVal, msg, field, fieldDef, arena);
    } else if (upb_FieldDef_IsRepeated(fieldDef)) {
        // repeated
        return JSArrayToUpbRepeatedField(env, fieldVal, msg, field, fieldDef, arena);
    } else if (upb_FieldDef_Type(fieldDef) == kUpb_FieldType_Message) {
        // message
        return JSObjectToUpbMessageField(env, fieldVal, msg, field, fieldDef, arena);
    } else {
        // singular / optional / required
        return JSObjectToUpbScalarField(env, fieldVal, msg, field, fieldDef, arena);
    }
}

/**
 * JS Object → upb Message
 * @param env
 * @param objVal
 * @param msg
 * @param msgDef
 * @param arena
 * @return
 */
bool protobuf_upb_convert::JSObjectToUpbMessage(napi_env env, napi_value objVal, upb_Message* msg,
                                                const upb_MessageDef* msgDef, upb_Arena* arena)
{
    const upb_MiniTable* miniTable = upb_MessageDef_MiniTable(msgDef);
    size_t field_count = upb_MiniTable_FieldCount(miniTable);
    for (size_t i = 0; i < field_count; ++i) {
        const upb_MiniTableField* field = upb_MiniTable_GetFieldByIndex(miniTable, i);
        uint32_t fieldIndex = upb_MiniTableField_Number(field);
        const upb_FieldDef* fieldDef = upb_MessageDef_FindFieldByNumber(msgDef, fieldIndex);
        std::string field_name = upb_FieldDef_Name(fieldDef);
        
        std::string typeUrl = upb_MessageDef_FullName(msgDef);
        std::string alias = "";
        if (!PBOption::GetAliasByName(typeUrl, std::string(field_name), alias)) {
            continue;
        }

        napi_value fieldVal;
        if (napi_get_named_property(env, objVal, alias.c_str(), &fieldVal) != napi_ok) {
            continue;
        }
        
        if (!JSObjectToUpbFieldByLabel(env, fieldVal, msg, field, fieldDef, arena)) {
            LOGE("Convert JSObject to upb message failed, field name is %{public}s", field_name.c_str());
            return false;
        }
    }
    return true;
}

// -----------------------------------------------------------------------------------------------------------------
// js -> upb
// -----------------------------------------------------------------------------------------------------------------
using FieldToJsHandler = std::function<napi_value(napi_env env, const upb_Message* msg,
    const upb_MiniTableField* field)>;

/**
 * 通用的字段转换函数，将Protobuf字段值转换为JavaScript值。
 * @param env
 * @param val
 * @param type
 * @return
 */
static napi_value HandleFieldToJs(napi_env env, upb_MessageValue val, upb_FieldType type)
{
    napi_value jsVal;
    switch (type) {
        case kUpb_FieldType_Int32: 
            napi_create_int32(env, val.int32_val, &jsVal);
            break;
        case kUpb_FieldType_Float: 
            napi_create_double(env, static_cast<double>(val.float_val), &jsVal);
            break;
        case kUpb_FieldType_String: {
            upb_StringView str = val.str_val;
            napi_create_string_utf8(env, str.data, str.size, &jsVal);
            break;
        }
        case kUpb_FieldType_Bool: 
            napi_get_boolean(env, val.bool_val, &jsVal);
            break;
        case kUpb_FieldType_Int64: 
            if (val.int64_val >= protobuf_upb_convert::numberMinValue && 
                val.int64_val <= protobuf_upb_convert::numberMaxValue) {
                napi_create_int64(env, val.int64_val, &jsVal);
            } else {
                napi_create_bigint_uint64(env, val.int64_val, &jsVal);
            }
            break;
        case kUpb_FieldType_UInt32: 
            napi_create_uint32(env, val.uint32_val, &jsVal);
            break;
        case kUpb_FieldType_UInt64: 
            if (val.uint64_val <= protobuf_upb_convert::numberMaxValue) {
                napi_create_int64(env, static_cast<int64_t>(val.uint64_val), &jsVal);
            } else {
                napi_create_bigint_uint64(env, val.uint64_val, &jsVal);
            }
            break;
        case kUpb_FieldType_Enum: 
            napi_create_int32(env, val.int32_val, &jsVal);
            break;
        case kUpb_FieldType_Bytes: {
            upb_StringView str = val.str_val;
            napi_value array_buffer;
            void* data = nullptr;
            napi_create_arraybuffer(env, str.size, &data, &array_buffer);
            memcpy(data, str.data, str.size);
            napi_value uint8_array;
            napi_create_typedarray(env, napi_uint8_array, str.size, array_buffer, 0, &uint8_array);
            jsVal = uint8_array;
            break;
        }
        case kUpb_FieldType_Double: 
            napi_create_double(env, val.double_val, &jsVal);
            break;
        default: 
            napi_get_undefined(env, &jsVal);
            break;
    }
    return jsVal;
}

static napi_value HandleStringFieldToJs(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    const upb_StringView val = upb_Message_GetString(msg, field, {nullptr, 0});
    return HandleFieldToJs(env, upb_MessageValue{.str_val = val}, kUpb_FieldType_String);
}

static napi_value HandleInt32FieldToJs(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    int32_t val = upb_Message_GetInt32(msg, field, 0);
    return HandleFieldToJs(env, upb_MessageValue{.int32_val = val}, kUpb_FieldType_Int32);
}

static napi_value HandleInt64FieldToJs(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    int64_t val = upb_Message_GetInt64(msg, field, 0);
    return HandleFieldToJs(env, upb_MessageValue{.int64_val = val}, kUpb_FieldType_Int64);
}

static napi_value HandleUInt32FieldToJs(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    uint32_t val = upb_Message_GetUInt32(msg, field, 0);
    return HandleFieldToJs(env, upb_MessageValue{.uint32_val = val}, kUpb_FieldType_UInt32);
}

static napi_value HandleUInt64FieldToJs(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    uint64_t val = upb_Message_GetUInt64(msg, field, 0);
    return HandleFieldToJs(env, upb_MessageValue{.uint64_val = val}, kUpb_FieldType_UInt64);
}

static napi_value HandleBoolFieldToJs(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    bool val = upb_Message_GetBool(msg, field, false);
    return HandleFieldToJs(env, upb_MessageValue{.bool_val = val}, kUpb_FieldType_Bool);
}

static napi_value HandleEnumFieldToJs(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    int32_t val = upb_Message_GetInt32(msg, field, 0);
    return HandleFieldToJs(env, upb_MessageValue{.int32_val = val}, kUpb_FieldType_Enum);
}

static napi_value HandleBytesFieldToJs(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    const upb_StringView val = upb_Message_GetString(msg, field, {nullptr, 0});
    return HandleFieldToJs(env, upb_MessageValue{.str_val = val}, kUpb_FieldType_Bytes);
}

static napi_value HandleFloatFieldToJs(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    float val = upb_Message_GetFloat(msg, field, 0.0f);
    return HandleFieldToJs(env, upb_MessageValue{.float_val = val}, kUpb_FieldType_Float);
}

static napi_value HandleDoubleFieldToJs(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    double val = upb_Message_GetDouble(msg, field, 0.0);
    return HandleFieldToJs(env, upb_MessageValue{.double_val = val}, kUpb_FieldType_Double);
}

/**
 * 基础类型 → JS
 */
static std::unordered_map<upb_FieldType, FieldToJsHandler> InitScalarFieldToJsHandlerMap()
{
    return {
        {kUpb_FieldType_String, HandleStringFieldToJs},
        {kUpb_FieldType_Int32, HandleInt32FieldToJs},
        {kUpb_FieldType_SInt32, HandleInt32FieldToJs},
        {kUpb_FieldType_Fixed32, HandleInt32FieldToJs},
        {kUpb_FieldType_Int64, HandleInt64FieldToJs},
        {kUpb_FieldType_SInt64, HandleInt64FieldToJs},
        {kUpb_FieldType_Fixed64, HandleInt64FieldToJs},
        {kUpb_FieldType_UInt32, HandleUInt32FieldToJs},
        {kUpb_FieldType_UInt64, HandleUInt64FieldToJs},
        {kUpb_FieldType_Bool, HandleBoolFieldToJs},
        {kUpb_FieldType_Enum, HandleEnumFieldToJs},
        {kUpb_FieldType_Bytes, HandleBytesFieldToJs},
        {kUpb_FieldType_Float, HandleFloatFieldToJs},
        {kUpb_FieldType_Double, HandleDoubleFieldToJs},
    };
}

static napi_value UpbMessageFieldToJSObject(napi_env env, const upb_Message* msg, const upb_MiniTableField* field,
                                            const upb_FieldDef* fieldDef, upb_Arena* arena)
{
    const upb_Message* nested = upb_Message_GetMessage(msg, field);
    if (!nested) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }
    const upb_MessageDef* subDef = upb_FieldDef_MessageSubDef(fieldDef);
    return protobuf_upb_convert::UpbMessageToJSObject(env, nested, subDef, arena);
}

static napi_value HandleRepeatedFieldElement(napi_env env, const upb_MiniTableField* field, upb_MessageValue val)
{
    upb_FieldType elemType = upb_MiniTableField_Type(field);
    return HandleFieldToJs(env, val, elemType);  // 调用通用函数进行转换
}

/**
 * upb repeated field -> js array
 * @param env
 * @param msg
 * @param field
 * @param fieldDef
 * @param arena
 * @return
 */
static napi_value UpbRepeatedFieldToJSArray(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    const upb_Array* arr = upb_Message_GetArray(msg, field);
    if (!arr) {
        napi_value empty;
        napi_create_array(env, &empty);
        return empty;
    }

    size_t len = upb_Array_Size(arr);
    napi_value jsArray;
    napi_create_array_with_length(env, len, &jsArray);

    for (size_t i = 0; i < len; ++i) {
        upb_MessageValue val = upb_Array_Get(arr, i);
        napi_value jsElem = HandleRepeatedFieldElement(env, field, val);
        napi_set_element(env, jsArray, i, jsElem);
    }

    return jsArray;
}


/**
 * upb map -> js
 * @param env
 * @param msg
 * @param field
 * @param fieldDef
 * @param arena
 * @return
 */
static napi_value UpbMapFieldToJSMap(napi_env env, const upb_Message* msg, const upb_MiniTableField* field,
                                     const upb_FieldDef* fieldDef, upb_Arena* arena)
{
    // TODO map 类型
}


static napi_value UpbFieldToJSObject(napi_env env, const upb_Message* msg, const upb_MiniTableField* field,
                                     const upb_FieldDef* fieldDef, upb_Arena* arena)
{
    static auto handlerMap = InitScalarFieldToJsHandlerMap();
    upb_FieldType fieldType = upb_MiniTableField_Type(field);
    
    if (upb_FieldDef_IsMap(fieldDef)) {
        return UpbMapFieldToJSMap(env, msg, field, fieldDef, arena);
    }

    if (upb_FieldDef_IsRepeated(fieldDef)) {
        return UpbRepeatedFieldToJSArray(env, msg, field);
    }
    
    if (fieldType == kUpb_FieldType_Message) {
        return UpbMessageFieldToJSObject(env, msg, field, fieldDef, arena);
    }
    
    if (handlerMap.find(fieldType) != handlerMap.end()) {
        return handlerMap[fieldType](env, msg, field);
    }
    
    napi_value undefined;
    napi_get_undefined(env, &undefined);
    return undefined;
}

/**
 * upb Message → JS Object
 * @param env
 * @param msg
 * @param msgDef
 * @param arena
 * @return
 */
napi_value protobuf_upb_convert::UpbMessageToJSObject(napi_env env, const upb_Message* msg,
                                                      const upb_MessageDef* msgDef, upb_Arena* arena)
{
    napi_value result;
    napi_create_object(env, &result);

    const upb_MiniTable* miniTable = upb_MessageDef_MiniTable(msgDef);
    size_t field_count = upb_MiniTable_FieldCount(miniTable);

    for (size_t i = 0; i < field_count; ++i) {
        const upb_MiniTableField* field = upb_MiniTable_GetFieldByIndex(miniTable, i);
        uint32_t field_number = upb_MiniTableField_Number(field);
        const upb_FieldDef* fieldDef = upb_MessageDef_FindFieldByNumber(msgDef, field_number);
        std::string field_name = upb_FieldDef_Name(fieldDef);
        
        std::string typeUrl = upb_MessageDef_FullName(msgDef);
        std::string alias = "";
        if (!PBOption::GetAliasByName(typeUrl, std::string(field_name), alias)) {
            continue;
        }

        napi_value jsKey;
        napi_create_string_utf8(env, alias.c_str(), NAPI_AUTO_LENGTH, &jsKey);

        napi_value jsVal = UpbFieldToJSObject(env, msg, field, fieldDef, arena);
        napi_set_property(env, result, jsKey, jsVal);
    }

    return result;
}
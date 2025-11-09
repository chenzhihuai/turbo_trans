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
#include "pb_error.h"
#include "pb_option.h"
#include "securec.h"
#include "protobuf_upb_convert.h"

using namespace protobuf_upb_convert;

static napi_value UpbFieldToJSObject(napi_env env, const FieldContext& context);

// -----------------------------------------------------------------------------------------------------------------
// js -> upb
// -----------------------------------------------------------------------------------------------------------------
static napi_status GetNapiStringValue(napi_env env, napi_value napiValue, upb_Arena* arena, upb_StringView* res)
{
    size_t size = 0;
    napi_status status = napi_get_value_string_utf8(env, napiValue, nullptr, 0, &size);
    char* data = static_cast<char*>(upb_Arena_Malloc(arena, size + 1));
    status = napi_get_value_string_utf8(env, napiValue, data, size + 1, &size);
    res->data = data;
    res->size = size;
    return status;
}

static napi_status GetNapiInt32Value(napi_env env, napi_value napiValue, int32_t* res)
{
    return napi_get_value_int32(env, napiValue, res);
}

static napi_status GetNapiUInt32Value(napi_env env, napi_value napiValue, uint32_t* res)
{
    return napi_get_value_uint32(env, napiValue, res);
}

static napi_status GetNapiInt64Value(napi_env env, napi_value fieldVal, const upb_FieldDef* fieldDef,
                                     int64_t* outValue)
{
    napi_valuetype type;
    napi_status status = napi_typeof(env, fieldVal, &type);
    if (type == napi_number) {
        status = napi_get_value_int64(env, fieldVal, outValue);
        return status;
    } else if (type == napi_bigint) {
        // BigInt，可能超出 int64 范围
        bool lossless = false;
        status = napi_get_value_bigint_int64(env, fieldVal, outValue, &lossless);
        if (!lossless) {
            pb_error::UpbFieldErrorHandle(env, pb_error::BIGINT_OUT_OF_RANGE, upb_FieldDef_Name(fieldDef));
            LOG_E(pb_error::BIGINT_OUT_OF_RANGE, upb_FieldDef_Name(fieldDef));
            return napi_number_expected;
        }
        return status;
    }
    return status;
}

static napi_status GetNapiUInt64Value(napi_env env, napi_value fieldVal, const upb_FieldDef* fieldDef,
                                      uint64_t* outValue)
{
    napi_valuetype type;
    napi_status status = napi_typeof(env, fieldVal, &type);
    if (type == napi_number) {
        status = napi_get_value_int64(env, fieldVal, reinterpret_cast<int64_t*>(outValue));
        return status;
    } else if (type == napi_bigint) {
        // BigInt，可能超出 int64 范围
        bool lossless = false;
        status = napi_get_value_bigint_uint64(env, fieldVal, outValue, &lossless);
        if (!lossless) {
            pb_error::UpbFieldErrorHandle(env, pb_error::BIGINT_OUT_OF_RANGE, upb_FieldDef_Name(fieldDef));
            LOG_E(pb_error::BIGINT_OUT_OF_RANGE, upb_FieldDef_Name(fieldDef));
            return napi_number_expected;
        }
        return status;
    }
    return status;
}

static napi_status GetNapiBooleanValue(napi_env env, napi_value napiValue, bool* res)
{
    return napi_get_value_bool(env, napiValue, res);
}

static napi_status GetNapiUint8ArrayValue(napi_env env, napi_value napiValue, upb_StringView* res)
{
    size_t length;
    void* data;
    size_t byteOffset;
    napi_status status = turbo_trans::napi_util::GetUint8Array(env, napiValue, &length, &data, nullptr, &byteOffset);
    res->data = reinterpret_cast<const char*>(data);
    res->size = length;
    return status;
}

static napi_status GetNapiDoubleValue(napi_env env, napi_value napiValue, double* res)
{
    return napi_get_value_double(env, napiValue, res);
}

using JsToFieldHandler = std::function<bool(napi_env env, napi_value fieldVal, const FieldContext& context)>;

static bool HandleStringField(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    upb_StringView valueView;
    if (GetNapiStringValue(env, fieldVal, context.arena, &valueView) != napi_ok) {
        return false;
    }
    upb_Message_SetString(context.msg, context.field, valueView, context.arena);
    return true;
}

static bool HandleInt32Field(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    int32_t value;
    if (GetNapiInt32Value(env, fieldVal, &value) != napi_ok) {
        return false;
    }
    upb_Message_SetInt32(context.msg, context.field, value, context.arena);
    return true;
}

static bool HandleUInt32Field(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    uint32_t value;
    if (GetNapiUInt32Value(env, fieldVal, &value) != napi_ok) {
        return false;
    }
    upb_Message_SetUInt32(context.msg, context.field, value, context.arena);
    return true;
}

static bool HandleInt64Field(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    int64_t value = 0;
    if (GetNapiInt64Value(env, fieldVal, context.fieldDef, &value) != napi_ok) {
        return false;
    }
    upb_Message_SetInt64(context.msg, context.field, value, context.arena);
    return true;
}

static bool HandleUInt64Field(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    uint64_t value = 0;
    if (GetNapiUInt64Value(env, fieldVal, context.fieldDef, &value) != napi_ok) {
        return false;
    }
    upb_Message_SetUInt64(context.msg, context.field, value, context.arena);
    return true;
}

static bool HandleBoolField(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    bool value;
    if (GetNapiBooleanValue(env, fieldVal, &value) != napi_ok) {
        return false;
    }
    upb_Message_SetBool(context.msg, context.field, value, context.arena);
    return true;
}

static bool HandleEnumField(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    int32_t value;
    if (GetNapiInt32Value(env, fieldVal, &value) != napi_ok) {
        return false;
    }
    upb_Message_SetInt32(context.msg, context.field, value, context.arena);
    return true;
}

static bool HandleBytesField(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    upb_StringView valueView;
    if (GetNapiUint8ArrayValue(env, fieldVal, &valueView) != napi_ok) {
        return false;
    }
    upb_Message_SetString(context.msg, context.field, valueView, context.arena);
    return true;
}

static bool HandleFloatField(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    double temp;
    if (GetNapiDoubleValue(env, fieldVal, &temp) != napi_ok) {
        return false;
    }
    upb_Message_SetFloat(context.msg, context.field, static_cast<float>(temp), context.arena);
    return true;
}

static bool HandleDoubleField(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    double value;
    if (GetNapiDoubleValue(env, fieldVal, &value) != napi_ok) {
        return false;
    }
    upb_Message_SetDouble(context.msg, context.field, value, context.arena);
    return true;
}

static std::unordered_map<upb_FieldType, JsToFieldHandler> InitJsToScalarFieldHandlerMap()
{
    return {
        {kUpb_FieldType_String, HandleStringField},
        {kUpb_FieldType_Int32, HandleInt32Field},
        {kUpb_FieldType_SInt32, HandleInt32Field},
        {kUpb_FieldType_SFixed32, HandleInt32Field},
        {kUpb_FieldType_UInt32, HandleUInt32Field},
        {kUpb_FieldType_Fixed32, HandleUInt32Field},
        {kUpb_FieldType_Int64, HandleInt64Field},
        {kUpb_FieldType_SInt64, HandleInt64Field},
        {kUpb_FieldType_SFixed64, HandleInt64Field},
        {kUpb_FieldType_Fixed64, HandleUInt64Field},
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
bool JSObjectToUpbMessageField(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    const upb_MessageDef* nestedMsgDef = upb_FieldDef_MessageSubDef(context.fieldDef);
    upb_Message* nestedMsg = upb_Message_New(upb_MessageDef_MiniTable(nestedMsgDef), context.arena);
    if (!nestedMsg) {
        return false;
    }

    if (!protobuf_upb_convert::JSObjectToUpbMessage(env, fieldVal, nestedMsg, nestedMsgDef, context.arena)) {
        return false;
    }

    upb_Message_SetMessage(context.msg, context.field, nestedMsg);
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

static bool JSArrayToUpbRepeatedFieldElement(napi_env env, napi_value element, upb_FieldType fieldType,
                                             upb_MessageValue &val, const FieldContext& context)
{
    switch (fieldType) {
        case kUpb_FieldType_Int32:
        case kUpb_FieldType_SInt32:
        case kUpb_FieldType_SFixed32:
            return GetNapiInt32Value(env, element, &val.int32_val) == napi_ok;
        case kUpb_FieldType_Fixed32:
        case kUpb_FieldType_UInt32:
            return GetNapiUInt32Value(env, element, &val.uint32_val) == napi_ok;
        case kUpb_FieldType_Int64:
        case kUpb_FieldType_SInt64:
        case kUpb_FieldType_SFixed64:
            return GetNapiInt64Value(env, element, context.fieldDef, &val.int64_val) == napi_ok;
        case kUpb_FieldType_Fixed64:
        case kUpb_FieldType_UInt64:
            return GetNapiUInt64Value(env, element, context.fieldDef, &val.uint64_val) == napi_ok;
        case kUpb_FieldType_Bool:
            return GetNapiBooleanValue(env, element, &val.bool_val) == napi_ok;
        case kUpb_FieldType_Float: {
            double temp = 0;
            if (GetNapiDoubleValue(env, element, &temp) != napi_ok) {
                return false;
            }
            val.float_val = static_cast<float>(temp);
            break;
        }
        case kUpb_FieldType_Double:
            return GetNapiDoubleValue(env, element, &val.double_val) == napi_ok;
        case kUpb_FieldType_Enum:
            return GetNapiInt32Value(env, element, &val.int32_val) == napi_ok;
        case kUpb_FieldType_String:
            return GetNapiStringValue(env, element, context.arena, &val.str_val) == napi_ok;
        case kUpb_FieldType_Bytes:
            return GetNapiUint8ArrayValue(env, element, &val.str_val) == napi_ok;
        case kUpb_FieldType_Message: {
            const upb_MessageDef* subDef = upb_FieldDef_MessageSubDef(context.fieldDef);
            upb_Message* subMsg = upb_Message_New(upb_MessageDef_MiniTable(subDef), context.arena);
            if (!protobuf_upb_convert::JSObjectToUpbMessage(env, element, subMsg, subDef, context.arena)) {
                return false;
            }
            val.msg_val = subMsg;
            break;
        }
        default:
            return false;
    }
    return true;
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
static bool JSArrayToUpbRepeatedField(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    bool isArray = false;
    napi_is_array(env, fieldVal, &isArray);
    if (!isArray) {
        return false;
    }

    uint32_t length = 0;
    napi_get_array_length(env, fieldVal, &length);

    upb_FieldType fieldType = upb_MiniTableField_Type(context.field);
    
    upb_MessageValue fieldValue = {.array_val = nullptr};
    upb_Array* arr = nullptr;
    
    fieldValue = upb_Message_GetField(context.msg, context.field, fieldValue);
    if (!fieldValue.array_val) {
        upb_CType cType = GetUpbCTypeFromUpbFieldType(fieldType);
        arr = upb_Array_New(context.arena, cType);
        if (!arr) {
            return false;
        }
        
        upb_MessageValue new_value = {.array_val = arr};
        upb_Message_SetBaseField(context.msg, context.field, &new_value);  // 设置数组字段
    } else {
        arr = const_cast<upb_Array*>(fieldValue.array_val);
    }
    
    for (uint32_t i = 0; i < length; i++) {
        napi_value element;
        napi_get_element(env, fieldVal, i, &element);
        upb_MessageValue val{};
        if (!JSArrayToUpbRepeatedFieldElement(env, element, fieldType, val, {nullptr, nullptr, context.fieldDef,
                                              context.arena})) {
            return false;
        }
        if (!upb_Array_Append(arr, val, context.arena)) {
            return false;
        }
    }
    return true;
}

/**
 * js map -> upb map
 * @param env
 * @param fieldVal
 * @param context
 * @return
 */
static bool JSMapToUpbMapField(napi_env env, napi_value fieldVal, const FieldContext& context)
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
static bool JSObjectToUpbScalarField(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    // required 检查使用 FieldDef
    if (upb_FieldDef_Label(context.fieldDef) == kUpb_Label_Required) {
        napi_valuetype valType;
        napi_typeof(env, fieldVal, &valType);
        if (valType == napi_undefined || valType == napi_null) {
            LOGE("Required field [%s] missing", upb_FieldDef_Name(context.fieldDef));
            return false;
        }
    }
    
    static auto handlerMap = InitJsToScalarFieldHandlerMap();
    auto it = handlerMap.find(upb_MiniTableField_Type(context.field));
    if (it == handlerMap.end()) {
        LOGE("Unsupported field type: %d", upb_MiniTableField_Type(context.field));
        return false;
    }
    return it->second(env, fieldVal, {context.msg, context.field, context.fieldDef, context.arena});
}

static bool JSObjectToUpbFieldByLabel(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    napi_valuetype valType;
    napi_typeof(env, fieldVal, &valType);
    if (valType == napi_undefined || valType == napi_null) {
        const upb_OneofDef* oneOf = upb_FieldDef_ContainingOneof(context.fieldDef);
        if (oneOf) {
            return true;
        }
        if (upb_FieldDef_Label(context.fieldDef) != kUpb_Label_Required) {
            return true;
        }
        pb_error::UpbFieldErrorHandle(env, pb_error::REQUIRED_FIELD_MISSING, upb_FieldDef_Name(context.fieldDef));
        LOG_E(pb_error::REQUIRED_FIELD_MISSING, upb_FieldDef_Name(context.fieldDef));
        return false;
    }
    
    if (upb_FieldDef_IsMap(context.fieldDef)) {
        // map
        return JSMapToUpbMapField(env, fieldVal, {context.msg, context.field, context.fieldDef, context.arena});
    } else if (upb_FieldDef_IsRepeated(context.fieldDef)) {
        // repeated
        return JSArrayToUpbRepeatedField(env, fieldVal, {context.msg, context.field, context.fieldDef, context.arena});
    } else if (upb_FieldDef_Type(context.fieldDef) == kUpb_FieldType_Message) {
        // message
        return JSObjectToUpbMessageField(env, fieldVal, {context.msg, context.field, context.fieldDef, context.arena});
    } else {
        // singular / optional / required
        return JSObjectToUpbScalarField(env, fieldVal, {context.msg, context.field, context.fieldDef, context.arena});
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
        
        if (!JSObjectToUpbFieldByLabel(env, fieldVal, {msg, field, fieldDef, arena})) {
            LOGE("Convert JSObject to upb message failed, field name is %{public}s", field_name.c_str());
            return false;
        }
    }
    return true;
}

// -----------------------------------------------------------------------------------------------------------------
// upb -> js
// -----------------------------------------------------------------------------------------------------------------
static bool IsSendableObject(const FieldContext& context)
{
    const upb_MessageDef* msgDef = upb_FieldDef_ContainingType(context.fieldDef);
    std::string typeUrl = upb_MessageDef_FullName(msgDef);
    if (PBOption::GetSendableFlag(typeUrl)) {
        return true;
    }
    return false;
}

using FieldToJsHandler = std::function<napi_value(napi_env env, const upb_Message* msg,
    const upb_MiniTableField* field)>;

static void CreateUint8ArrayFromBytes(napi_env env, upb_StringView val, napi_value* jsVal)
{
    napi_value arrayBuffer;
    void* data = nullptr;
    napi_create_arraybuffer(env, val.size, &data, &arrayBuffer);
    if (memcpy_s(data, val.size, val.data, val.size) != EOK) {
        free(data);
        return ;
    }
    napi_create_typedarray(env, napi_uint8_array, val.size, arrayBuffer, 0, jsVal);
}

/**
 * 通用的字段转换函数，将Protobuf字段值转换为JavaScript值。
 * @param env
 * @param val
 * @param type
 * @return
 */
static napi_value HandleFieldToJs(napi_env env, upb_MessageValue val, upb_FieldType type)
{
    napi_value jsVal = nullptr;
    switch (type) {
        case kUpb_FieldType_Int32:
            napi_create_int32(env, val.int32_val, &jsVal);
            break;
        case kUpb_FieldType_Float:
            napi_create_double(env, static_cast<double>(val.float_val), &jsVal);
            break;
        case kUpb_FieldType_String:
            napi_create_string_utf8(env, val.str_val.data, val.str_val.size, &jsVal);
            break;
        case kUpb_FieldType_Bool:
            napi_get_boolean(env, val.bool_val, &jsVal);
            break;
        case kUpb_FieldType_Int64:
            if (val.int64_val >= numberMinValue && val.int64_val <= numberMaxValue) {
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
            CreateUint8ArrayFromBytes(env, val.str_val, &jsVal);
            break;
        }
        case kUpb_FieldType_Double:
            napi_create_double(env, val.double_val, &jsVal);
            break;
        default:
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
        {kUpb_FieldType_SFixed32, HandleInt32FieldToJs},
        {kUpb_FieldType_Fixed32, HandleUInt32FieldToJs},
        {kUpb_FieldType_UInt32, HandleUInt32FieldToJs},
        {kUpb_FieldType_Int64, HandleInt64FieldToJs},
        {kUpb_FieldType_SInt64, HandleInt64FieldToJs},
        {kUpb_FieldType_SFixed64, HandleInt64FieldToJs},
        {kUpb_FieldType_Fixed64, HandleUInt64FieldToJs},
        {kUpb_FieldType_UInt64, HandleUInt64FieldToJs},
        {kUpb_FieldType_Bool, HandleBoolFieldToJs},
        {kUpb_FieldType_Enum, HandleEnumFieldToJs},
        {kUpb_FieldType_Bytes, HandleBytesFieldToJs},
        {kUpb_FieldType_Float, HandleFloatFieldToJs},
        {kUpb_FieldType_Double, HandleDoubleFieldToJs},
    };
}

static napi_value UpbMessageFieldToJSObject(napi_env env, const FieldContext& context)
{
    const upb_Message* nested = upb_Message_GetMessage(context.msg, context.field);
    if (!nested) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }
    const upb_MessageDef* subDef = upb_FieldDef_MessageSubDef(context.fieldDef);
    return protobuf_upb_convert::UpbMessageToJSObject(env, nested, subDef, context.arena);
}

static napi_value HandleRepeatedFieldElement(napi_env env, const upb_MiniTableField* field,
                                             const upb_FieldDef* fieldDef, upb_MessageValue val, upb_Arena* arena)
{
    upb_FieldType elemType = upb_MiniTableField_Type(field);
    if (elemType == kUpb_FieldType_Message) {
        const upb_MessageDef* subDef = upb_FieldDef_MessageSubDef(fieldDef);
        return protobuf_upb_convert::UpbMessageToJSObject(env, val.msg_val, subDef, arena);
    }
    return HandleFieldToJs(env, val, elemType);  
}

/**
 * upb repeated field -> js array
 * @param env
 * @param context
 * @return
 */
static napi_value UpbRepeatedFieldToJSArray(napi_env env, const FieldContext& context)
{
    bool isSendableFlag = IsSendableObject(context);
    const upb_Array* arr = upb_Message_GetArray(context.msg, context.field);
    if (!arr) {
        napi_value empty;
        if (isSendableFlag) {
            napi_create_sendable_array(env, &empty);
        } else {
            napi_create_array(env, &empty);
        }
        return empty;
    }

    size_t len = upb_Array_Size(arr);
    napi_value jsArray;
    if (isSendableFlag) {
        napi_create_sendable_array_with_length(env, len, &jsArray);
    } else {
        napi_create_array_with_length(env, len, &jsArray);
    }

    for (size_t i = 0; i < len; ++i) {
        upb_MessageValue val = upb_Array_Get(arr, i);
        napi_value jsElem = HandleRepeatedFieldElement(env, context.field, context.fieldDef, val, context.arena);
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
static napi_value UpbMapFieldToJSMap(napi_env env, const FieldContext& context)
{
    // TODO map 类型
    return nullptr;
}

static napi_value HandleSendableBytesFieldToJs(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    const upb_StringView val = upb_Message_GetString(msg, field, {nullptr, 0});    
    napi_value arrayBuffer = nullptr;
    void* data = nullptr;
    napi_status status = napi_create_sendable_arraybuffer(env, val.size, &data, &arrayBuffer); // data: no free
    if ((status != napi_ok) || (data == nullptr)) {
        return nullptr;
    }
    if (memcpy_s(data, val.size, val.data, val.size) != EOK) {
        return nullptr;
    }
    napi_value jsVal = nullptr;
    status = napi_create_sendable_typedarray(env, napi_uint8_array, val.size, arrayBuffer, 0, &jsVal);
    if (status != napi_ok) {
        return nullptr;
    }
    return jsVal;
}

static napi_value UpbFieldToJSObject(napi_env env, const FieldContext& context)
{
    static auto handlerMap = InitScalarFieldToJsHandlerMap();
    upb_FieldType fieldType = upb_MiniTableField_Type(context.field);
    
    if (upb_FieldDef_IsMap(context.fieldDef)) {
        return UpbMapFieldToJSMap(env, {context.msg, context.field, context.fieldDef, context.arena});
    }

    if (upb_FieldDef_IsRepeated(context.fieldDef)) {
        return UpbRepeatedFieldToJSArray(env, {context.msg, context.field, context.fieldDef, context.arena});
    }
    
    if (fieldType == kUpb_FieldType_Message) {
        return UpbMessageFieldToJSObject(env, {context.msg, context.field, context.fieldDef, context.arena});
    }
    
    if (handlerMap.find(fieldType) != handlerMap.end()) {
        if ((fieldType == kUpb_FieldType_Bytes) && IsSendableObject(context)) {
            return HandleSendableBytesFieldToJs(env, context.msg, context.field);
        } else {
            return handlerMap[fieldType](env, context.msg, context.field);
        }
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
                                                      const upb_MessageDef* msg_def, upb_Arena* arena)
{
    std::string type_url = upb_MessageDef_FullName(msg_def);
    napi_value result = PBOption::CreateObject(env, type_url);
    if (result == nullptr) {
        return nullptr;
    }

    const upb_MiniTable* miniTable = upb_MessageDef_MiniTable(msg_def);
    size_t field_count = upb_MiniTable_FieldCount(miniTable);

    for (size_t i = 0; i < field_count; ++i) {
        const upb_MiniTableField* field = upb_MiniTable_GetFieldByIndex(miniTable, i);
        uint32_t field_number = upb_MiniTableField_Number(field);
        const upb_FieldDef* field_def = upb_MessageDef_FindFieldByNumber(msg_def, field_number);
        std::string field_name = upb_FieldDef_Name(field_def);

        std::string alias = "";
        if (!PBOption::GetAliasByName(type_url, field_name, alias)) {
            LOGD("can not find %{public}s ,skip",field_name.c_str());
            continue;
        }

        napi_value js_key;
        napi_create_string_utf8(env, field_name.c_str(), NAPI_AUTO_LENGTH, &js_key);

        napi_value js_val = UpbFieldToJSObject(env, {const_cast<upb_Message*>(msg), field, field_def, arena, result, alias});
        napi_set_property(env, result, js_key, js_val);
    }

    return result;
}
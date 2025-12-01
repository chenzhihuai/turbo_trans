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

#include "protobuf_upb_convert.h"

#include <functional>
#include <string>
#include <unordered_map>

#include "napi_util.h"
#include "pb_error.h"
#include "pb_option.h"
#include "securec.h"

static const int32_t MAP_KEY_VALUE_PARA_LEN = 2;
using namespace protobuf_upb_convert;

static napi_value UpbFieldToJSObject(napi_env env, const FieldContext& context);
static bool JSObjectToUpbScalarField(napi_env env, napi_value fieldVal, const FieldContext& context);

struct MapFieldDefContext {
    upb_FieldType fieldType;
    upb_CType cType;
    const upb_FieldDef* fieldDef;
    const upb_MiniTable* miniTable;
    const upb_MiniTableField* miniTableField;
};

struct MapIteratorInfo {
    napi_value iterator;
    napi_value getFun;
    napi_value nextFun;
    napi_value nextResult;
};

struct MapNapiDataInfo {
    napi_value napiKey;
    napi_value napiValue;
};

// -----------------------------------------------------------------------------------------------------------------
// js -> upb
// -----------------------------------------------------------------------------------------------------------------
static napi_status GetNapiStringValue(napi_env env, napi_value napiValue, upb_Arena* arena, upb_StringView* res)
{
    size_t size = 0;
    napi_status status = napi_get_value_string_utf8(env, napiValue, nullptr, 0, &size);
    char* data = static_cast<char*>(upb_Arena_Malloc(arena, size + 1));
    status = napi_get_value_string_utf8(env, napiValue, data, size + 1, &size);
    if (status != napi_ok) {
        pb_error::PBErrorHandle(env, status);
        return status;
    }
    res->data = data;
    res->size = size;
    return status;
}

static napi_status GetNapiInt32Value(napi_env env, napi_value napiValue, const upb_FieldDef* fieldDef, int32_t* res)
{
    int64_t value = 0;
    napi_status status = napi_get_value_int64(env, napiValue, &value);
    if (value < INT_MIN || value > INT_MAX) {
        pb_error::PBErrorHandleByFormat(env, pb_error::NUMBER_OUT_OF_RANGE, upb_FieldDef_Name(fieldDef));
        return napi_number_expected;
    }
    *res = static_cast<int32_t>(value);
    return status;
}

static napi_status GetNapiUInt32Value(napi_env env, napi_value napiValue, const upb_FieldDef* fieldDef, uint32_t* res)
{
    int64_t value = 0;
    napi_status status = napi_get_value_int64(env, napiValue, &value);
    if (value < 0 || value > UINT_MAX) {
        pb_error::PBErrorHandleByFormat(env, pb_error::NUMBER_OUT_OF_RANGE, upb_FieldDef_Name(fieldDef));
        return napi_number_expected;
    }
    *res = static_cast<uint32_t>(value);
    return status;
}

static napi_status GetNapiInt64Value(napi_env env, napi_value fieldVal, const upb_FieldDef* fieldDef, int64_t* outValue)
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
            pb_error::PBErrorHandleByFormat(env, pb_error::BIGINT_OUT_OF_RANGE, upb_FieldDef_Name(fieldDef));
            return napi_bigint_expected;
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
            pb_error::PBErrorHandleByFormat(env, pb_error::BIGINT_OUT_OF_RANGE, upb_FieldDef_Name(fieldDef));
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
    void* data = nullptr;
    size_t byteOffset = 0;
    napi_typedarray_type arrayType;
    napi_status status = napi_get_typedarray_info(env, napiValue, &arrayType, &length, &data, nullptr, &byteOffset);
    if (status != napi_ok) {
        pb_error::PBErrorHandle(env, status, "napi get typedarray error.");
        return status;
    }
    if (arrayType != napi_uint8_array) {
        pb_error::PBErrorHandle(env, napi_string_expected, "Type is not uint8array type.");
        return status;
    }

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
    if (GetNapiInt32Value(env, fieldVal, context.fieldDef, &value) != napi_ok) {
        return false;
    }
    upb_Message_SetInt32(context.msg, context.field, value, context.arena);
    return true;
}

static bool HandleUInt32Field(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    uint32_t value;
    if (GetNapiUInt32Value(env, fieldVal, context.fieldDef, &value) != napi_ok) {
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
    if (GetNapiInt32Value(env, fieldVal, context.fieldDef, &value) != napi_ok) {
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
        {kUpb_FieldType_String, HandleStringField},  {kUpb_FieldType_Int32, HandleInt32Field},
        {kUpb_FieldType_SInt32, HandleInt32Field},   {kUpb_FieldType_SFixed32, HandleInt32Field},
        {kUpb_FieldType_UInt32, HandleUInt32Field},  {kUpb_FieldType_Fixed32, HandleUInt32Field},
        {kUpb_FieldType_Int64, HandleInt64Field},    {kUpb_FieldType_SInt64, HandleInt64Field},
        {kUpb_FieldType_SFixed64, HandleInt64Field}, {kUpb_FieldType_Fixed64, HandleUInt64Field},
        {kUpb_FieldType_UInt64, HandleUInt64Field},  {kUpb_FieldType_Bool, HandleBoolField},
        {kUpb_FieldType_Enum, HandleEnumField},      {kUpb_FieldType_Bytes, HandleBytesField},
        {kUpb_FieldType_Float, HandleFloatField},    {kUpb_FieldType_Double, HandleDoubleField},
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
        case kUpb_FieldType_SFixed32:
            return kUpb_CType_Int32;
        case kUpb_FieldType_UInt32:
        case kUpb_FieldType_Fixed32:
            return kUpb_CType_UInt32;
        case kUpb_FieldType_Int64:
        case kUpb_FieldType_SInt64:
        case kUpb_FieldType_SFixed64:
            return kUpb_CType_Int64;
        case kUpb_FieldType_UInt64:
        case kUpb_FieldType_Fixed64:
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

static bool SingleJsToUpbField(napi_env env, napi_value element, upb_FieldType fieldType, upb_MessageValue& val,
                               const FieldContext& context)
{
    switch (fieldType) {
        case kUpb_FieldType_Int32:
        case kUpb_FieldType_SInt32:
        case kUpb_FieldType_SFixed32:
            return GetNapiInt32Value(env, element, context.fieldDef, &val.int32_val) == napi_ok;
        case kUpb_FieldType_Fixed32:
        case kUpb_FieldType_UInt32:
            return GetNapiUInt32Value(env, element, context.fieldDef, &val.uint32_val) == napi_ok;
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
            return GetNapiInt32Value(env, element, context.fieldDef, &val.int32_val) == napi_ok;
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
        if (!SingleJsToUpbField(env, element, fieldType, val, {nullptr, nullptr, context.fieldDef, context.arena})) {
            return false;
        }
        if (!upb_Array_Append(arr, val, context.arena)) {
            return false;
        }
    }
    return true;
}

bool GetFieldDefInfoByMsgDef(const upb_MessageDef* msgDef, const size_t index, MapFieldDefContext& fieldInfo)
{
    fieldInfo.miniTable = upb_MessageDef_MiniTable(msgDef);
    if (fieldInfo.miniTable == nullptr) {
        return false;
    }
    size_t field_count = upb_MiniTable_FieldCount(fieldInfo.miniTable);
    if (index >= field_count) {
        return false;
    }
    fieldInfo.miniTableField = upb_MiniTable_GetFieldByIndex(fieldInfo.miniTable, index);
    if (fieldInfo.miniTableField == nullptr) {
        return false;
    }
    uint32_t field_number = upb_MiniTableField_Number(fieldInfo.miniTableField);
    fieldInfo.fieldDef = upb_MessageDef_FindFieldByNumber(msgDef, field_number);
    if (fieldInfo.fieldDef == nullptr) {
        return false;
    }
    fieldInfo.fieldType = upb_MiniTableField_Type(fieldInfo.miniTableField);
    fieldInfo.cType = GetUpbCTypeFromUpbFieldType(fieldInfo.fieldType);

    return true;
}

static bool NextDone(napi_env env, napi_value nextResult)
{
    napi_value done = nullptr;
    napi_get_named_property(env, nextResult, "done", &done);
    bool isDone = false;
    napi_get_value_bool(env, done, &isDone);
    return isDone;
}

static bool GetMapIteratorInfo(napi_env env, napi_value fieldVal, MapIteratorInfo& itInfo)
{
    napi_value keyFun = nullptr;
    napi_value iterableIterator = nullptr;
    napi_status status = napi_get_named_property(env, fieldVal, "keys", &keyFun);
    if (status != napi_ok) {
        return false;
    }
    status = napi_call_function(env, fieldVal, keyFun, 0, nullptr, &iterableIterator);
    if (status != napi_ok) {
        return false;
    }

    napi_value getFun = nullptr;
    status = napi_get_named_property(env, fieldVal, "get", &getFun);
    if (status != napi_ok) {
        return false;
    }

    napi_value nextFun = nullptr;
    napi_value nextResult = nullptr;
    status = napi_get_named_property(env, iterableIterator, "next", &nextFun);
    if (status != napi_ok) {
        return false;
    }
    status = napi_call_function(env, iterableIterator, nextFun, 0, nullptr, &nextResult);
    if (status != napi_ok) {
        return false;
    }

    itInfo.iterator = iterableIterator;
    itInfo.getFun = getFun;
    itInfo.nextFun = nextFun;
    itInfo.nextResult = nextResult;

    return true;
}

static bool GetMapKeyAndValueNapiData(const napi_env env, const napi_value fieldVal, const MapIteratorInfo& itInfo,
                                      MapNapiDataInfo& napiData)
{
    if (napi_get_named_property(env, itInfo.nextResult, "value", &napiData.napiKey) != napi_ok) {
        LOGE("Map js to message, get key data failed.");
        return false;
    }

    // get value by key
    if (napi_call_function(env, fieldVal, itInfo.getFun, 1, &napiData.napiKey, &napiData.napiValue) != napi_ok) {
        LOGE("Map js to message, get value data failed.");
        return false;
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
    const upb_MessageDef* msgDef = upb_FieldDef_MessageSubDef(context.fieldDef);
    MapFieldDefContext keyFieldInfo;
    MapFieldDefContext vluFieldInfo;
    memset_s(static_cast<void*>(&keyFieldInfo), sizeof(MapFieldDefContext), 0, sizeof(MapFieldDefContext));
    memset_s(static_cast<void*>(&vluFieldInfo), sizeof(MapFieldDefContext), 0, sizeof(MapFieldDefContext));
    if (!GetFieldDefInfoByMsgDef(msgDef, 0, keyFieldInfo) ||  // key field info
        !GetFieldDefInfoByMsgDef(msgDef, 1, vluFieldInfo)) {  // value field info
        LOGE("Map js to message, get key or value field information failed.");
        return false;
    }
    MapIteratorInfo itInfo;
    memset_s(static_cast<void*>(&itInfo), sizeof(MapIteratorInfo), 0, sizeof(MapIteratorInfo));
    if (!GetMapIteratorInfo(env, fieldVal, itInfo)) {
        LOGE("Map js to message, get map iterator information failed.");
        return false;
    }
    upb_Map* mapData = upb_Map_New(context.arena, keyFieldInfo.cType, vluFieldInfo.cType);
    if (mapData == nullptr) {
        LOGE("Map js to message, create upb map failed.");
        return false;
    }
    upb_MessageValue new_value = {.map_val = mapData};
    upb_Message_SetBaseField(context.msg, context.field, &new_value);
    while (!NextDone(env, itInfo.nextResult)) {
        MapNapiDataInfo napiData = {nullptr, nullptr};
        if (!GetMapKeyAndValueNapiData(env, fieldVal, itInfo, napiData)) {
            return false;
        }
        upb_MessageValue keyMsgValue;
        upb_MessageValue vluMsgValue;
        memset_s(static_cast<void*>(&keyMsgValue), sizeof(upb_MessageValue), 0, sizeof(upb_MessageValue));
        memset_s(static_cast<void*>(&vluMsgValue), sizeof(upb_MessageValue), 0, sizeof(upb_MessageValue));
        bool keyStatus = SingleJsToUpbField(env, napiData.napiKey, keyFieldInfo.fieldType, keyMsgValue,
                                            {nullptr, nullptr, keyFieldInfo.fieldDef, context.arena, nullptr, ""});
        bool vluStatus = SingleJsToUpbField(env, napiData.napiValue, vluFieldInfo.fieldType, vluMsgValue,
                                            {nullptr, nullptr, vluFieldInfo.fieldDef, context.arena, nullptr, ""});
        if (keyStatus && vluStatus) {
            upb_Map_Set(mapData, keyMsgValue, vluMsgValue, context.arena);
        } else {
            LOGW("Map js to message, create map key or value data failed.");
        }
        if (napi_call_function(env, itInfo.iterator, itInfo.nextFun, 0, nullptr, &itInfo.nextResult) != napi_ok) {
            LOGE("Map js to message, set map data failed.");
            return false;
        }
    }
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
    return it->second(env, fieldVal, context);
}

static bool JSObjectToUpbFieldByLabel(napi_env env, napi_value fieldVal, const FieldContext& context)
{
    napi_valuetype valType = napi_undefined;
    napi_typeof(env, fieldVal, &valType);
    if (valType == napi_undefined || valType == napi_null) {
        const upb_OneofDef* oneOf = upb_FieldDef_ContainingOneof(context.fieldDef);
        if (oneOf) {
            return true;
        }
        if (upb_FieldDef_Label(context.fieldDef) != kUpb_Label_Required) {
            return true;
        }
        pb_error::PBErrorHandleByFormat(env, pb_error::REQUIRED_FIELD_MISSING, upb_FieldDef_Name(context.fieldDef));
        return false;
    }

    if (upb_FieldDef_IsMap(context.fieldDef)) {
        // map
        return JSMapToUpbMapField(env, fieldVal, context);
    } else if (upb_FieldDef_IsRepeated(context.fieldDef)) {
        // repeated
        return JSArrayToUpbRepeatedField(env, fieldVal, context);
    } else if (upb_FieldDef_Type(context.fieldDef) == kUpb_FieldType_Message) {
        // message
        return JSObjectToUpbMessageField(env, fieldVal, context);
    } else {
        // singular / optional / required
        return JSObjectToUpbScalarField(env, fieldVal, context);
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

using FieldToJsHandler = std::function<napi_value(napi_env env, const FieldContext& context)>;

static void CreateUint8ArrayFromBytes(napi_env env, upb_StringView val, napi_value* jsVal)
{
    napi_value arrayBuffer;
    void* data = nullptr;
    napi_create_arraybuffer(env, val.size, &data, &arrayBuffer);
    if (memcpy_s(data, val.size, val.data, val.size) != EOK) {
        return;
    }
    napi_create_typedarray(env, napi_uint8_array, val.size, arrayBuffer, 0, jsVal);
}

static void CreateSendableUint8ArrayFromBytes(napi_env env, upb_StringView val, napi_value* jsVal)
{
    napi_value arrayBuffer;
    void* data = nullptr;
    napi_create_sendable_arraybuffer(env, val.size, &data, &arrayBuffer);
    if (memcpy_s(data, val.size, val.data, val.size) != EOK) {
        return;
    }
    napi_create_sendable_typedarray(env, napi_uint8_array, val.size, arrayBuffer, 0, jsVal);
}

/**
 * S64的字段转换函数，将Protobuf字段值转换为napi_value值。
 * @param env
 * @param val
 * @return
 */
static napi_value HandleFieldToJsS64(napi_env env, upb_MessageValue& val)
{
    napi_value jsVal = nullptr;
    if (val.int64_val >= numberMinValue && val.int64_val <= numberMaxValue) {
        napi_create_int64(env, val.int64_val, &jsVal);
    } else {
        napi_create_bigint_int64(env, val.int64_val, &jsVal);
    }
    return jsVal;
}

/**
 * U64的字段转换函数，将Protobuf字段值转换为napi_value值。
 * @param env
 * @param val
 * @return
 */
static napi_value HandleFieldToJsU64(napi_env env, upb_MessageValue& val)
{
    napi_value jsVal = nullptr;
    if (val.uint64_val <= protobuf_upb_convert::numberMaxValue) {
        napi_create_int64(env, static_cast<int64_t>(val.uint64_val), &jsVal);
    } else {
        napi_create_bigint_uint64(env, val.uint64_val, &jsVal);
    }
    return jsVal;
}

/**
 * 通用的字段转换函数，将Protobuf字段值转换为napi_value值。
 * @param env
 * @param val
 * @param type
 * @return
 */
static napi_value HandleFieldToJs(napi_env env, upb_MessageValue val, upb_FieldType type)
{
    napi_value jsVal = nullptr;
    switch (type) {
        case kUpb_FieldType_SFixed32:
        case kUpb_FieldType_SInt32:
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
        case kUpb_FieldType_SFixed64:
        case kUpb_FieldType_SInt64:
        case kUpb_FieldType_Int64:
            jsVal = HandleFieldToJsS64(env, val);
            break;
        case kUpb_FieldType_Fixed32:
        case kUpb_FieldType_UInt32:
            napi_create_uint32(env, val.uint32_val, &jsVal);
            break;
        case kUpb_FieldType_Fixed64:
        case kUpb_FieldType_UInt64:
            jsVal = HandleFieldToJsU64(env, val);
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

static bool CheckUpbMessageHasField(upb_Message* msg, const upb_FieldDef* fieldDef)
{
    if (!upb_FieldDef_HasPresence(fieldDef)) {
        return true;
    }
    return upb_Message_HasFieldByDef(msg, fieldDef);
}

static napi_value HandleStringFieldToJs(napi_env env, const FieldContext& context)
{
    if (!CheckUpbMessageHasField(context.msg, context.fieldDef)) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }

    const upb_StringView val = upb_Message_GetString(context.msg, context.field, {nullptr, 0});
    return HandleFieldToJs(env, upb_MessageValue{.str_val = val}, kUpb_FieldType_String);
}

static napi_value HandleInt32FieldToJs(napi_env env, const FieldContext& context)
{
    if (!CheckUpbMessageHasField(context.msg, context.fieldDef)) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }

    int32_t val = upb_Message_GetInt32(context.msg, context.field, 0);
    return HandleFieldToJs(env, upb_MessageValue{.int32_val = val}, kUpb_FieldType_Int32);
}

static napi_value HandleInt64FieldToJs(napi_env env, const FieldContext& context)
{
    if (!CheckUpbMessageHasField(context.msg, context.fieldDef)) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }

    int64_t val = upb_Message_GetInt64(context.msg, context.field, 0);
    return HandleFieldToJs(env, upb_MessageValue{.int64_val = val}, kUpb_FieldType_Int64);
}

static napi_value HandleUInt32FieldToJs(napi_env env, const FieldContext& context)
{
    if (!CheckUpbMessageHasField(context.msg, context.fieldDef)) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }

    uint32_t val = upb_Message_GetUInt32(context.msg, context.field, 0);
    return HandleFieldToJs(env, upb_MessageValue{.uint32_val = val}, kUpb_FieldType_UInt32);
}

static napi_value HandleUInt64FieldToJs(napi_env env, const FieldContext& context)
{
    if (!CheckUpbMessageHasField(context.msg, context.fieldDef)) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }

    uint64_t val = upb_Message_GetUInt64(context.msg, context.field, 0);
    return HandleFieldToJs(env, upb_MessageValue{.uint64_val = val}, kUpb_FieldType_UInt64);
}

static napi_value HandleBoolFieldToJs(napi_env env, const FieldContext& context)
{
    if (!CheckUpbMessageHasField(context.msg, context.fieldDef)) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }

    bool val = upb_Message_GetBool(context.msg, context.field, false);
    return HandleFieldToJs(env, upb_MessageValue{.bool_val = val}, kUpb_FieldType_Bool);
}

static napi_value HandleEnumFieldToJs(napi_env env, const FieldContext& context)
{
    if (!CheckUpbMessageHasField(context.msg, context.fieldDef)) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }

    int32_t val = upb_Message_GetInt32(context.msg, context.field, 0);
    return HandleFieldToJs(env, upb_MessageValue{.int32_val = val}, kUpb_FieldType_Enum);
}

static napi_value HandleBytesFieldToJs(napi_env env, const FieldContext& context)
{
    if (!CheckUpbMessageHasField(context.msg, context.fieldDef)) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }

    const upb_StringView val = upb_Message_GetString(context.msg, context.field, {nullptr, 0});
    return HandleFieldToJs(env, upb_MessageValue{.str_val = val}, kUpb_FieldType_Bytes);
}

static napi_value HandleFloatFieldToJs(napi_env env, const FieldContext& context)
{
    if (!CheckUpbMessageHasField(context.msg, context.fieldDef)) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }

    float val = upb_Message_GetFloat(context.msg, context.field, 0.0f);
    return HandleFieldToJs(env, upb_MessageValue{.float_val = val}, kUpb_FieldType_Float);
}

static napi_value HandleDoubleFieldToJs(napi_env env, const FieldContext& context)
{
    if (!CheckUpbMessageHasField(context.msg, context.fieldDef)) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }

    double val = upb_Message_GetDouble(context.msg, context.field, 0.0);
    return HandleFieldToJs(env, upb_MessageValue{.double_val = val}, kUpb_FieldType_Double);
}

/**
 * 基础类型 → JS
 */
static std::unordered_map<upb_FieldType, FieldToJsHandler> InitScalarFieldToJsHandlerMap()
{
    return {
        {kUpb_FieldType_String, HandleStringFieldToJs},  {kUpb_FieldType_Int32, HandleInt32FieldToJs},
        {kUpb_FieldType_SInt32, HandleInt32FieldToJs},   {kUpb_FieldType_SFixed32, HandleInt32FieldToJs},
        {kUpb_FieldType_Fixed32, HandleUInt32FieldToJs}, {kUpb_FieldType_UInt32, HandleUInt32FieldToJs},
        {kUpb_FieldType_Int64, HandleInt64FieldToJs},    {kUpb_FieldType_SInt64, HandleInt64FieldToJs},
        {kUpb_FieldType_SFixed64, HandleInt64FieldToJs}, {kUpb_FieldType_Fixed64, HandleUInt64FieldToJs},
        {kUpb_FieldType_UInt64, HandleUInt64FieldToJs},  {kUpb_FieldType_Bool, HandleBoolFieldToJs},
        {kUpb_FieldType_Enum, HandleEnumFieldToJs},      {kUpb_FieldType_Bytes, HandleBytesFieldToJs},
        {kUpb_FieldType_Float, HandleFloatFieldToJs},    {kUpb_FieldType_Double, HandleDoubleFieldToJs},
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

static napi_value HandleRepeatedFieldElement(napi_env env, upb_MessageValue val, const FieldContext& context)
{
    if (!CheckUpbMessageHasField(context.msg, context.fieldDef)) {
        napi_value undefined;
        napi_get_undefined(env, &undefined);
        return undefined;
    }

    upb_FieldType elemType = upb_MiniTableField_Type(context.field);
    if (elemType == kUpb_FieldType_Message) {
        const upb_MessageDef* subDef = upb_FieldDef_MessageSubDef(context.fieldDef);
        return protobuf_upb_convert::UpbMessageToJSObject(env, val.msg_val, subDef, context.arena);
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
        napi_value jsElem = nullptr;
        upb_FieldType elemType = upb_MiniTableField_Type(context.field);
        if ((elemType == kUpb_FieldType_Bytes) && isSendableFlag) {
            CreateSendableUint8ArrayFromBytes(env, val.str_val, &jsElem);
        } else {
            jsElem = HandleRepeatedFieldElement(env, val, context);
        }
        napi_set_element(env, jsArray, i, jsElem);
    }

    return jsArray;
}

static napi_value HandleMapFieldElement(napi_env env, upb_MessageValue val,
                                        const FieldContext& context, bool isSendableFlag)
{
    upb_FieldType elemType = upb_MiniTableField_Type(context.field);
    if (elemType == kUpb_FieldType_Message) {
        const upb_MessageDef* subDef = upb_FieldDef_MessageSubDef(context.fieldDef);
        return protobuf_upb_convert::UpbMessageToJSObject(env, val.msg_val, subDef, context.arena);
    }
    if ((elemType == kUpb_FieldType_Bytes) && isSendableFlag) {
        napi_value jsElem = nullptr;
        CreateSendableUint8ArrayFromBytes(env, val.str_val, &jsElem);
        return jsElem;
    } else {
        return HandleFieldToJs(env, val, elemType);
    }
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
    napi_value napiMapInfo = nullptr;
    if (napi_get_named_property(env, context.obj, context.filedAlias.c_str(), &napiMapInfo) != napi_ok) {
        LOGE("Map message to js, get map info failed.");
        return nullptr;
    }
    napi_value napiSetFun = nullptr;
    if (napi_get_named_property(env, napiMapInfo, "set", &napiSetFun) != napi_ok) {
        LOGE("Map message to js, get set function info failed.");
        return nullptr;
    }
    const upb_MessageDef* msgDef = upb_FieldDef_MessageSubDef(context.fieldDef);
    MapFieldDefContext keyFieldInfo;
    MapFieldDefContext vluFieldInfo;
    memset_s(static_cast<void*>(&keyFieldInfo), sizeof(MapFieldDefContext), 0, sizeof(MapFieldDefContext));
    memset_s(static_cast<void*>(&vluFieldInfo), sizeof(MapFieldDefContext), 0, sizeof(MapFieldDefContext));
    if (!GetFieldDefInfoByMsgDef(msgDef, 0, keyFieldInfo) || !GetFieldDefInfoByMsgDef(msgDef, 1, vluFieldInfo)) {
        LOGE("Map message to js, get key or value field define info failed.");
        return nullptr;
    }
    const upb_Map* mapData = upb_Message_GetMap(context.msg, context.field);
    if (mapData == nullptr) {
        LOGE("Map message to js, get upb map failed.");
        return nullptr;
    }
    bool isSendableFlag = false;
    napi_is_sendable(env, context.obj, &isSendableFlag);
    
    size_t iter = kUpb_Map_Begin;
    while (upb_MapIterator_Next(mapData, &iter)) {
        upb_MessageValue key = upb_MapIterator_Key(mapData, iter);
        upb_MessageValue val = upb_MapIterator_Value(mapData, iter);
        FieldContext keyContext = {
            context.msg, keyFieldInfo.miniTableField, keyFieldInfo.fieldDef, context.arena, nullptr, ""};
        napi_value napiKey = HandleMapFieldElement(env, key, keyContext, isSendableFlag);
        if (napiKey == nullptr) {  // no permit
            LOGE("Map message to js, get key data failed.");
            return nullptr;
        }
        FieldContext valueContext = {
            context.msg, vluFieldInfo.miniTableField, vluFieldInfo.fieldDef, context.arena, nullptr, ""};
        napi_value napiValue = HandleMapFieldElement(env, val, valueContext, isSendableFlag);
        napi_value argv[MAP_KEY_VALUE_PARA_LEN] = {napiKey, napiValue};
        if (napi_call_function(env, napiMapInfo, napiSetFun, MAP_KEY_VALUE_PARA_LEN, argv, nullptr) != napi_ok) {
            LOGE("Map message to js, set map data failed.");
            return nullptr;
        }
    }
    return napiMapInfo;
}

static napi_value HandleSendableBytesFieldToJs(napi_env env, const upb_Message* msg, const upb_MiniTableField* field)
{
    const upb_StringView val = upb_Message_GetString(msg, field, {nullptr, 0});
    napi_value arrayBuffer = nullptr;
    void* data = nullptr;
    napi_status status = napi_create_sendable_arraybuffer(env, val.size, &data, &arrayBuffer);  // data: no free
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
        return UpbMapFieldToJSMap(env, context);
    }

    if (upb_FieldDef_IsRepeated(context.fieldDef)) {
        return UpbRepeatedFieldToJSArray(env, context);
    }

    if (fieldType == kUpb_FieldType_Message) {
        return UpbMessageFieldToJSObject(env, context);
    }

    if (handlerMap.find(fieldType) != handlerMap.end()) {
        if ((fieldType == kUpb_FieldType_Bytes) && IsSendableObject(context)) {
            return HandleSendableBytesFieldToJs(env, context.msg, context.field);
        } else {
            return handlerMap[fieldType](env, context);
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
        LOGE("message to js object, create object failed, type_url:%{public}s", type_url.c_str());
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
            LOGI("can not find %{public}s ,skip", field_name.c_str());
            continue;
        }

        napi_value js_key;
        napi_create_string_utf8(env, alias.c_str(), NAPI_AUTO_LENGTH, &js_key);

        napi_value js_val =
            UpbFieldToJSObject(env, {const_cast<upb_Message*>(msg), field, field_def, arena, result, alias});
        napi_set_property(env, result, js_key, js_val);
    }

    return result;
}
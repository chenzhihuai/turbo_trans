//
// Created on 2025/8/11.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".

#include "json_node.h"
#include "hilog/log.h"
#include <cstddef>

#define YYJSON_READ_INC_VALUE 102400 // 100KB

static napi_ref g_ref = nullptr;

JsonNode::JsonNode() {
    doc_ = nullptr;
    root_ = nullptr;
    array_buffer_data_ = nullptr;
    array_buffer_length_ = 0;
}
JsonNode::~JsonNode() {}

void JsonNode::Destructor(napi_env env, void *nativeObject, [[maybe_unused]] void *finalize_hint) {
    OH_LOG_DEBUG(LOG_APP, "JsonNode, Destructor called");

    JsonNode *obj = reinterpret_cast<JsonNode *>(nativeObject);
    if (obj->array_buffer_data_ != nullptr) {
        delete[] obj->array_buffer_data_;
        obj->array_buffer_data_ = nullptr;
        obj->array_buffer_length_ = 0;
    }
    if (obj->doc_ != nullptr) {
        yyjson_doc_free(obj->doc_);
        obj->doc_ = nullptr;
    }
    delete obj;
    obj = nullptr;
}

void JsonNode::InitObjJsonValue(napi_env env, napi_value *args, JsonNode *obj) {
    size_t byte_length = 0;
    napi_valuetype type = napi_undefined;
    if (napi_typeof(env, args[0], &type) != napi_ok) {
        napi_throw_error(env, nullptr, "napi_typeof failed");
        return;
    }

    if (type == napi_string) {
        OH_LOG_DEBUG(LOG_APP, "type == napi_string");
        napi_get_value_string_utf8(env, args[0], nullptr, 0, &byte_length);
        obj->array_buffer_data_ = new char[byte_length + YYJSON_PADDING_SIZE]();
        if (obj->array_buffer_data_ == nullptr) {
            napi_throw_error(env, nullptr, "new failed");
            return;
        }
        napi_get_value_string_utf8(env, args[0], obj->array_buffer_data_, byte_length + YYJSON_PADDING_SIZE,
                                   &byte_length);
    } else {
        bool isArrayBuffer = false;
        napi_is_arraybuffer(env, args[0], &isArrayBuffer);
        if (!isArrayBuffer) {
            OH_LOG_WARN(LOG_APP, "isArrayBuffer is false");
            napi_throw_error(env, nullptr, "Argument must be an ArrayBuffer");
            return;
        }
        OH_LOG_DEBUG(LOG_APP, "type == arrayBuffer");

        void *data = nullptr;
        napi_status status = napi_get_arraybuffer_info(env, args[0], &data, &byte_length);
        if (status != napi_ok) {
            OH_LOG_WARN(LOG_APP, "napi_get_arraybuffer_info failed.");
            napi_throw_error(env, nullptr, "napi_get_arraybuffer_info failed");
            return;
        }
        obj->array_buffer_data_ = new char[byte_length + YYJSON_PADDING_SIZE]();
        if (obj->array_buffer_data_ == nullptr) {
            napi_throw_error(env, nullptr, "new failed");
            return;
        }
        memcpy(obj->array_buffer_data_, data, byte_length);
    }
    obj->array_buffer_length_ = byte_length;
}

napi_value JsonNode::New(napi_env env, napi_callback_info info) {
    OH_LOG_DEBUG(LOG_APP, "JsonNode, New called");

    size_t argc = 1;
    napi_value args[1];
    napi_value jsThis;

    JsonNode *obj = new JsonNode();
    napi_get_cb_info(env, info, &argc, args, &jsThis, nullptr);
    if (argc >= 1) {
        InitObjJsonValue(env, args, obj);
    }

    // 通过napi_wrap_sendable将ArkTS对象jsThis与C++对象obj绑定
    napi_status status = napi_wrap_sendable(env, jsThis, reinterpret_cast<void *>(obj), JsonNode::Destructor, nullptr);
    if (status != napi_ok) {
        OH_LOG_WARN(LOG_APP,
                    "Failed to bind native object to js object"
                    ", return code: %{public}d",
                    status);
        delete obj;
        return jsThis;
    }

    OH_LOG_DEBUG(LOG_APP, "JsonNode, return jsThis");

    return jsThis;
}

napi_value JsonNode::DecodeFromArrayBuffer(napi_env env, napi_callback_info info) {
    OH_LOG_DEBUG(LOG_APP, "DecodeFromArrayBuffer start.");

    napi_value jsThis;
    napi_get_cb_info(env, info, nullptr, nullptr, &jsThis, nullptr);

    JsonNode *obj;
    napi_unwrap_sendable(env, jsThis, reinterpret_cast<void **>(&obj));
    if ((obj->array_buffer_data_ == nullptr) || (obj->array_buffer_length_ == 0)) {
        OH_LOG_WARN(LOG_APP, "obj->array_buffer_data_ == nullptr || (obj->array_buffer_length_ == 0");
        napi_throw_error(env, nullptr, "array buffer data is null");
        return nullptr;
    }
    yyjson_read_flag flg = YYJSON_READ_INSITU;
    yyjson_incr_state *state = yyjson_incr_new(obj->array_buffer_data_, obj->array_buffer_length_, flg, nullptr);

    yyjson_doc *doc = nullptr;
    yyjson_read_err err;
    size_t read_so_far = 0;
    int count = 0;
    do {
        read_so_far += YYJSON_READ_INC_VALUE;
        if (read_so_far > obj->array_buffer_length_) {
            read_so_far = obj->array_buffer_length_;
        }
        doc = yyjson_incr_read(state, read_so_far, &err);
        count++;
        if (err.code != YYJSON_READ_ERROR_MORE) {
            break;
        }
    } while (read_so_far < obj->array_buffer_length_);

    yyjson_incr_free(state);

    OH_LOG_DEBUG(LOG_APP, "byteLength:%{public}zu, read_so_far:%{public}zu, count:%{public}d",
                 obj->array_buffer_length_, read_so_far, count);

    napi_value result = nullptr;
    if (doc != nullptr) {
        obj->root_ = yyjson_doc_get_root(doc);
        OH_LOG_DEBUG(LOG_APP, "DecodeFromArrayBuffer, yyjson_doc_get_root end.");
    } else {
        OH_LOG_WARN(LOG_APP, "DecodeFromArrayBuffer, yyjson_incr_read failed.");
        napi_throw_error(env, nullptr, "yyjson_incr_read is null");
    }
    obj->doc_ = doc;

    OH_LOG_DEBUG(LOG_APP, "DecodeFromArrayBuffer end.");
    return nullptr;
}

napi_value JsonNode::GetDataObject(napi_env env, napi_callback_info info, JsonDataType dataType) {
    napi_value jsThis;
    size_t argc = 1;
    napi_value args[1];
    napi_get_cb_info(env, info, &argc, args, &jsThis, nullptr);
    if (argc < 1) {
        OH_LOG_WARN(LOG_APP, "GetDataObject, para is null.");
        return nullptr;
    }

    size_t path_len = 0;
    napi_status status = napi_get_value_string_utf8(env, args[0], nullptr, 0, &path_len);
    if (status != napi_ok) {
        OH_LOG_WARN(LOG_APP, "GetDataObject, get pointer data len failed(%{public}d).", status);
        return nullptr;
    }

    OH_LOG_DEBUG(LOG_APP, "GetDataObject path_len：%{public}zu", path_len);
    char *data = new char[path_len + 1]();
    if (data == nullptr) {
        OH_LOG_WARN(LOG_APP, "GetDataObject, data is null.");
        return nullptr;
    }
    do {
        status = napi_get_value_string_utf8(env, args[0], data, path_len + 1, &path_len);
        if (status != napi_ok) {
            OH_LOG_WARN(LOG_APP, "GetDataObject, get pointer data failed(%{public}d).", status);
            break;
        }
        OH_LOG_DEBUG(LOG_APP, "GetDataObject data：%{public}s", data);

        JsonNode *obj = nullptr;
        status = napi_unwrap_sendable(env, jsThis, (void **)&obj);
        if ((status != napi_ok) || (obj == nullptr) || (obj->root_ == nullptr)) {
            OH_LOG_WARN(LOG_APP, "GetDataObject, napi_unwrap failed(%{public}d)", status);
            break;
        }
        yyjson_val *res = nullptr;
        if (dataType == JSON_DATA_TYPE_POINTER_OBJECT) {
            res = yyjson_ptr_get(obj->root_, data);
            if (res == nullptr) {
                OH_LOG_WARN(LOG_APP, "GetDataObject, yyjson_ptr_get failed.");
                break;
            }
        } else if (dataType == JSON_DATA_TYPE_BASIC_OBJECT) {
            res = yyjson_obj_get(obj->root_, data);
            if (!yyjson_is_obj(res)) {
                OH_LOG_WARN(LOG_APP, "GetDataObject, yyjson_is_obj is false.");
                break;
            }
        } else if (dataType == JSON_DATA_TYPE_ARR_OBJECT) {
            res = yyjson_obj_get(obj->root_, data);
            if (!yyjson_is_arr(res)) {
                OH_LOG_WARN(LOG_APP, "GetDataObject, yyjson_is_arr is false.");
                break;
            }
        } else {
            OH_LOG_INFO(LOG_APP, "GetDataObject, datatype(%{public}d) unknown.", dataType);
            break;
        }

        napi_value cons;
        status = napi_get_reference_value(env, g_ref, &cons);
        if (status != napi_ok) {
            OH_LOG_WARN(LOG_APP, "GetDataObject, napi_get_reference_value failed(%{public}d).", status);
            break;
        }
        napi_value instance = nullptr;
        status = napi_new_instance(env, cons, 0, nullptr, &instance);
        if (status != napi_ok) {
            OH_LOG_WARN(LOG_APP, "GetDataObject, napi_new_instance failed(%{public}d).", status);
            break;
        }
        JsonNode *newObj = nullptr;
        status = napi_unwrap_sendable(env, instance, (void **)&newObj);
        if (status != napi_ok) {
            OH_LOG_WARN(LOG_APP, "GetDataObject, newObj napi_unwrap failed(%{public}d).", status);
            break;
        }
        newObj->root_ = res;

        delete[] data;
        data = nullptr;

        OH_LOG_DEBUG(LOG_APP, "GetDataObject end");

        return instance;
    } while (0);

    delete[] data;
    data = nullptr;

    return nullptr;
}

napi_value JsonNode::At(napi_env env, napi_callback_info info) {
    OH_LOG_DEBUG(LOG_APP, "At start.");

    napi_value instance = GetDataObject(env, info, JSON_DATA_TYPE_POINTER_OBJECT);

    return instance;
}

napi_value JsonNode::Keys(napi_env env, napi_callback_info info) {
    OH_LOG_DEBUG(LOG_APP, "Keys start");
    napi_value jsThis;

    napi_get_cb_info(env, info, nullptr, nullptr, &jsThis, nullptr);

    napi_value arrKeys = nullptr;
    napi_create_array(env, &arrKeys);
    JsonNode *obj = nullptr;
    napi_unwrap_sendable(env, jsThis, (void **)&obj);
    if ((obj == nullptr) || (obj->root_ == nullptr)) {
        OH_LOG_WARN(LOG_APP, "Keys, napi_unwrap_sendable fail");
        return arrKeys;
    }

    if (yyjson_is_obj(obj->root_)) {
        yyjson_obj_iter iter = yyjson_obj_iter_with(obj->root_);
        int i = 0;
        yyjson_val *key = yyjson_obj_iter_next(&iter);
        while (key != nullptr) {
            napi_value jsStr;
            napi_create_string_utf8(env, yyjson_get_str(key), NAPI_AUTO_LENGTH, &jsStr);
            napi_set_element(env, arrKeys, i, jsStr);
            i++;
            key = yyjson_obj_iter_next(&iter);
        }
    } else {
        OH_LOG_WARN(LOG_APP, "Keys, yyjson is not object ");
    }

    return arrKeys;
}

napi_value JsonNode::GetObject(napi_env env, napi_callback_info info) {
    OH_LOG_DEBUG(LOG_APP, "GetObject start.");

    napi_value instance = GetDataObject(env, info, JSON_DATA_TYPE_BASIC_OBJECT);

    return instance;
}

napi_value JsonNode::GetArray(napi_env env, napi_callback_info info) {
    OH_LOG_DEBUG(LOG_APP, "GetObject start.");

    napi_value instance = GetDataObject(env, info, JSON_DATA_TYPE_ARR_OBJECT);

    return instance;
}

napi_value JsonNode::GetData(napi_env env, napi_callback_info info, JsonDataType dataType) {
    napi_value jsThis;
    size_t argc = 1;
    napi_value args[1];

    napi_get_cb_info(env, info, &argc, args, &jsThis, nullptr);
    if (argc < 1) {
        OH_LOG_WARN(LOG_APP, "GetData, para is null.");
        return nullptr;
    }
    JsonNode *obj = nullptr;
    napi_unwrap_sendable(env, jsThis, (void **)&obj);
    if ((obj == nullptr) || (obj->root_ == nullptr)) {
        OH_LOG_INFO(LOG_APP, "GetData, napi_unwrap fail");
        return nullptr;
    }
    size_t key_len = 0;
    napi_status status = napi_get_value_string_utf8(env, args[0], nullptr, 0, &key_len);
    if (status != napi_ok) {
        OH_LOG_WARN(LOG_APP, "GetData, get pointer data len failed(%{public}d).", status);
        return nullptr;
    }

    OH_LOG_DEBUG(LOG_APP, "GetData key_len：%{public}zu", key_len);
    char *keyData = new char[key_len + 1]();
    if (keyData == nullptr) {
        OH_LOG_WARN(LOG_APP, "GetData, data is null.");
        return nullptr;
    }

    napi_value result = nullptr;
    do {
        status = napi_get_value_string_utf8(env, args[0], keyData, key_len + 1, &key_len);
        if (status != napi_ok) {
            OH_LOG_WARN(LOG_APP, "GetData, get pointer data failed(%{public}d).", status);
            break;
        }
        OH_LOG_DEBUG(LOG_APP, "GetData keyData：%{public}s", keyData);

        yyjson_val *objValue = yyjson_obj_get(obj->root_, keyData);
        if (dataType == JSON_DATA_TYPE_STRING) {
            if (yyjson_is_str(objValue)) {
                const char *str = yyjson_get_str(objValue);
                napi_create_string_utf8(env, str, strlen(str), &result);
            } else {
                OH_LOG_INFO(LOG_APP, "GetData, obj is not string.");
            }
        } else if (dataType == JSON_DATA_TYPE_NUMBER) {
            if (yyjson_is_int(objValue)) {
                napi_create_int32(env, yyjson_get_int(objValue), &result);
            } else if (yyjson_is_num(objValue)) {
                napi_create_double(env, yyjson_get_num(objValue), &result);
            } else {
                OH_LOG_INFO(LOG_APP, "GetData, obj is not number(%{public}d).", yyjson_get_type(objValue));
            }
        } else if (dataType == JSON_DATA_TYPE_BIGINT) {
            if (yyjson_is_uint(objValue)) {
                napi_create_bigint_uint64(env, yyjson_get_uint(objValue), &result);
            } else if (yyjson_is_sint(objValue)) {
                napi_create_bigint_int64(env, yyjson_get_sint(objValue), &result);
            } else {
                OH_LOG_INFO(LOG_APP, "GetData, obj is not bigint(%{public}d).", yyjson_get_type(objValue));
            };
        } else if (dataType == JSON_DATA_TYPE_BOOLEAN) {
            if (yyjson_is_bool(objValue)) {
                napi_get_boolean(env, yyjson_get_bool(objValue), &result);
            } else {
                OH_LOG_INFO(LOG_APP, "GetData, obj is not bool(%{public}d).", yyjson_get_type(objValue));
            }
        } else {
            OH_LOG_INFO(LOG_APP, "datatype(%{public}d) unknown.", dataType);
        }
    } while (0);

    delete[] keyData;
    keyData = nullptr;

    return result;
}

napi_value JsonNode::GetString(napi_env env, napi_callback_info info) {
    OH_LOG_INFO(LOG_APP, "GetString start");

    napi_value result = GetData(env, info, JSON_DATA_TYPE_STRING);

    return result;
}

napi_value JsonNode::GetNumber(napi_env env, napi_callback_info info) {
    OH_LOG_INFO(LOG_APP, "GetNumber start");

    napi_value result = GetData(env, info, JSON_DATA_TYPE_NUMBER);

    return result;
}

napi_value JsonNode::GetBigInt(napi_env env, napi_callback_info info) {
    OH_LOG_INFO(LOG_APP, "GetBigInt start");

    napi_value result = GetData(env, info, JSON_DATA_TYPE_BIGINT);

    return result;
}

napi_value JsonNode::GetBoolean(napi_env env, napi_callback_info info) {
    OH_LOG_INFO(LOG_APP, "GetBigInt start");

    napi_value result = GetData(env, info, JSON_DATA_TYPE_BOOLEAN);

    return result;
}

napi_value JsonNode::GetArrayValue(napi_env env, napi_callback_info info) {
    OH_LOG_INFO(LOG_APP, "GetArrayValue start");

    napi_value jsThis;
    size_t argc = 1;
    napi_value args[1];

    napi_get_cb_info(env, info, &argc, args, &jsThis, nullptr);
    if (argc < 1) {
        OH_LOG_WARN(LOG_APP, "GetArrayValue, para is null.");
        return nullptr;
    }
    JsonNode *obj = nullptr;
    napi_unwrap_sendable(env, jsThis, (void **)&obj);
    if ((obj == nullptr) || (obj->root_ == nullptr)) {
        OH_LOG_WARN(LOG_APP, "GetArrayValue, napi_unwrap fail");
        return nullptr;
    }

    uint32_t index = 0;
    if (napi_get_value_uint32(env, args[0], &index) != napi_ok) {
        OH_LOG_WARN(LOG_APP, "GetArrayValue, para is not int32.");
        return nullptr;
    }
    OH_LOG_DEBUG(LOG_APP, "GetArrayValue index：%{public}u", index);

    size_t arrSize = yyjson_arr_size(obj->root_);
    if (index >= arrSize) {
        OH_LOG_WARN(LOG_APP, "GetArrayValue, index >= arrSize(%{public}u)", arrSize);
        return nullptr;
    }

    napi_value result = nullptr;
    yyjson_val *objValue = yyjson_arr_get(obj->root_, index);
    if (yyjson_is_str(objValue)) {
        const char *str = yyjson_get_str(objValue);
        napi_create_string_utf8(env, str, strlen(str), &result);
    } else if (yyjson_is_uint(objValue)) {
        napi_create_bigint_uint64(env, yyjson_get_uint(objValue), &result);
    } else if (yyjson_is_sint(objValue)) {
        napi_create_bigint_int64(env, yyjson_get_sint(objValue), &result);
    } else if (yyjson_is_int(objValue)) {
        napi_create_int32(env, yyjson_get_int(objValue), &result);
    } else if (yyjson_is_num(objValue)) {
        napi_create_double(env, yyjson_get_num(objValue), &result);
    } else if (yyjson_is_bool(objValue)) {
        napi_get_boolean(env, yyjson_get_bool(objValue), &result);
    } else if (yyjson_is_arr(objValue) || yyjson_is_obj(objValue)) {
        napi_value cons;
        napi_status status = napi_get_reference_value(env, g_ref, &cons);
        if (status != napi_ok) {
            OH_LOG_WARN(LOG_APP, "GetArrayValue, napi_get_reference_value failed(%{public}d).", status);
            return nullptr;
        }
        status = napi_new_instance(env, cons, 0, nullptr, &result);
        if (status != napi_ok) {
            OH_LOG_WARN(LOG_APP, "GetArrayValue, napi_new_instance failed(%{public}d).", status);
            return nullptr;
        }
        JsonNode *newObj = nullptr;
        status = napi_unwrap_sendable(env, result, (void **)&newObj);
        if (status != napi_ok) {
            OH_LOG_WARN(LOG_APP, "GetArrayValue, newObj napi_unwrap failed(%{public}d).", status);
            return nullptr;
        }
        newObj->root_ = objValue;

        OH_LOG_DEBUG(LOG_APP, "GetArrayValue end");
    } else {
        OH_LOG_INFO(LOG_APP, "GetArrayValue, obj is not bigint(%{public}d).", yyjson_get_type(objValue));
    }

    return result;
}

napi_value JsonNode::Init(napi_env env, napi_value exports) {
    napi_property_descriptor properties[] = {
        {"decodeFromArrayBuffer", nullptr, DecodeFromArrayBuffer, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"at", nullptr, At, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"keys", nullptr, Keys, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"getObject", nullptr, GetObject, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"getArray", nullptr, GetArray, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"getArrayValue", nullptr, GetArrayValue, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"getString", nullptr, GetString, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"getNumber", nullptr, GetNumber, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"getBigInt", nullptr, GetBigInt, nullptr, nullptr, nullptr, napi_default, nullptr},
        {"getBoolean", nullptr, GetBoolean, nullptr, nullptr, nullptr, napi_default, nullptr}};

    napi_value cons;
    napi_define_sendable_class(env, "JsonNode", NAPI_AUTO_LENGTH, New, nullptr,
                               sizeof(properties) / sizeof(properties[0]), properties, nullptr, &cons);
    napi_create_reference(env, cons, 1, &g_ref);
    napi_set_named_property(env, exports, "JsonNode", cons);

    return exports;
}
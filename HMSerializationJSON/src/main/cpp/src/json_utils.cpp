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

#include "json_utils.h"
#include "json_error.h"
#include "../yyjson/src/yyjson.h"
#include "json_implement.h"
#include <cstdint>
#include <memory>
#include "yyjson_util.h"

static const uint32_t NOFLAG = 0;

using namespace json_error;

struct AsyncData {
    napi_deferred deferred;
    char *data;
    size_t byteLength;
    uint32_t flag;
    yyjson_doc* doc;
    bool success;
    std::string error_msg;
};

napi_value ParseJson(napi_env env, napi_value arg0, uint32_t flag) {
    size_t strLen;
    HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, arg0, nullptr, 0, &strLen));
    
    std::unique_ptr<char[]> jsonStr(new char[strLen + YYJSON_PADDING_SIZE]);
    memset(jsonStr.get(), 0, strLen + YYJSON_PADDING_SIZE);
    HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, arg0, jsonStr.get(), strLen + YYJSON_PADDING_SIZE, &strLen));
    
    return json_implement::ParseJson(env, jsonStr.get(), strLen, flag);
}

napi_value json_utils::Parse(napi_env env, napi_callback_info info) {
    size_t argc = 1;
    napi_value args[1] = {nullptr};
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < 1) {
        HANDLE_NAPI_ERROR(env, napi_param_number_error);
    }
    
    return ParseJson(env, args[0], NOFLAG);
}

napi_value json_utils::ParseWithOptions(napi_env env, napi_callback_info info) {
    size_t argc = 2;
    napi_value args[2] = {nullptr};
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < 2) {
        HANDLE_NAPI_ERROR(env, napi_param_number_error);
    }
    
    uint32_t flag;
    HANDLE_NAPI_ERROR(env, napi_get_value_uint32(env, args[1], &flag));
    
    return ParseJson(env, args[0], flag);
}

napi_value json_utils::Stringify(napi_env env, napi_callback_info info) {
    size_t argc = 1;
    napi_value args[1];
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < 1) {
        HANDLE_NAPI_ERROR(env, napi_param_number_error);
    }
    
    return json_implement::Stringify(env, args[0], NOFLAG);
}

napi_value json_utils::StringifyWithOptions(napi_env env, napi_callback_info info) {
    size_t argc = 2;
    napi_value args[2];
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < 2) {
        HANDLE_NAPI_ERROR(env, napi_param_number_error);
    }
    
    uint32_t flag;
    HANDLE_NAPI_ERROR(env, napi_get_value_uint32(env, args[1], &flag));
    
    return json_implement::Stringify(env, args[0], flag);
}


napi_value ParseInc(napi_env env, napi_value arg0, uint32_t flag) {
    bool isArrayBuffer = false;
    HANDLE_NAPI_ERROR(env, napi_is_arraybuffer(env, arg0, &isArrayBuffer));
    if (!isArrayBuffer) {
        HANDLE_NAPI_ERROR(env, napi_param_type_error);
    }
    
    void *data = nullptr;
    size_t byteLength = 0;
    HANDLE_NAPI_ERROR(env, napi_get_arraybuffer_info(env, arg0, &data, &byteLength));
    
    return json_implement::ParseInc(env, (char*)data, byteLength, flag);
}

napi_value json_utils::ParseInc(napi_env env, napi_callback_info info) {
    size_t argc = 1;
    napi_value args[1];
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < 1) {
        HANDLE_NAPI_ERROR(env, napi_param_number_error);
    }
    
    return ParseInc(env, args[0], NOFLAG);
}

napi_value json_utils::ParseIncWithOptions(napi_env env, napi_callback_info info) {
    size_t argc = 2;
    napi_value args[2];
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < 2) {
        HANDLE_NAPI_ERROR(env, napi_param_number_error);
    }
    
    uint32_t flag;
    HANDLE_NAPI_ERROR(env, napi_get_value_uint32(env, args[1], &flag));
    
    return ParseInc(env, args[0], flag);
}

void parseIncAsync(napi_env env, void* data) {
    AsyncData* async_data = static_cast<AsyncData*>(data);
    yyjson_read_flag flg = async_data->flag | YYJSON_READ_NOFLAG |
                            YYJSON_READ_ALLOW_TRAILING_COMMAS | // 允许对象、数组的最后一个元素后有尾随逗号
                            YYJSON_READ_ALLOW_INF_AND_NAN | // 允许识别 1e999, NaN, inf, -Infinity
                            YYJSON_READ_BIGNUM_AS_RAW;  // 允许将超过 double 取值范围的数值表示为 raw string
    yyjson_util::unique_yyjson_incr_state state(yyjson_incr_new(async_data->data, 
        async_data->byteLength, flg, nullptr));

    if (state.get() == nullptr) {
        async_data->error_msg = YYJSONErrorMessages.find(YYJSON_CREATE_STATE_FAILED)->second;
        return;
    }

    yyjson_read_err err;
    size_t readSoFar = 0;
    size_t blockSize = yyjson_util::getBlockSize(async_data->byteLength);
    yyjson_doc* doc = nullptr;
    do {
        readSoFar += blockSize;
        if (readSoFar > async_data->byteLength) {
            readSoFar = async_data->byteLength;
        }
        doc = yyjson_incr_read(state.get(), readSoFar, &err);
        if (err.code == YYJSON_READ_SUCCESS) {
            break;
        }
        if (err.code != YYJSON_READ_ERROR_MORE) {
            async_data->error_msg = getErrorMsgByYYJSONReadErr(async_data->data, async_data->byteLength, err);
            return;
        }
    } while (readSoFar < async_data->byteLength);

    if (doc == nullptr) {
        async_data->error_msg = getErrorMsgByYYJSONReadErr(async_data->data, async_data->byteLength, err);
        return;
    }

    async_data->doc = doc;
    async_data->success = true;
}


void parseIncAsyncCompleted(napi_env env, napi_status status, void* data) {
    AsyncData* async_data = static_cast<AsyncData*>(data);
    if (async_data->success && async_data->doc != nullptr) {
        yyjson_val* root = yyjson_doc_get_root(async_data->doc);
        napi_value result = yyjson_util::yyjson_to_napi(env, root);
        napi_resolve_deferred(env, async_data->deferred, result);
    } else {
        napi_value error_msg;
        napi_create_string_utf8(env, async_data->error_msg.c_str(), async_data->error_msg.length(), &error_msg);
        napi_value error;
        napi_create_error(env, nullptr, error_msg, &error);
        napi_reject_deferred(env, async_data->deferred, error);
    }
    yyjson_doc_free(async_data->doc);
    delete async_data;
}


napi_value ParseIncAsync(napi_env env, napi_value arg0, uint32_t flag) {
    bool isArrayBuffer = false;
    HANDLE_NAPI_ERROR(env, napi_is_arraybuffer(env, arg0, &isArrayBuffer));
    if (!isArrayBuffer) {
        HANDLE_NAPI_ERROR(env, napi_param_type_error);
    }
    
    void *data = nullptr;
    size_t byteLength = 0;
    HANDLE_NAPI_ERROR(env, napi_get_arraybuffer_info(env, arg0, &data, &byteLength));
    
    napi_deferred deferred;
    napi_value promise;
    HANDLE_NAPI_ERROR(env, napi_create_promise(env, &deferred, &promise));
    
    napi_value resource_name;
    HANDLE_NAPI_ERROR(env, napi_create_string_utf8(env, "ParseIncAsync", NAPI_AUTO_LENGTH, &resource_name));
    AsyncData* async_data = new AsyncData{deferred, static_cast<char*>(data), byteLength, flag, nullptr, false, ""};
    napi_async_work work;
    HANDLE_NAPI_ERROR(env, napi_create_async_work(env, nullptr, resource_name, parseIncAsync, parseIncAsyncCompleted,
                                                  async_data, &work));
    HANDLE_NAPI_ERROR(env, napi_queue_async_work(env, work));
    return promise;
}


napi_value json_utils::ParseIncAsync(napi_env env, napi_callback_info info) {
    size_t argc = 1;
    napi_value args[1];
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    if (argc < 1) {
        HANDLE_NAPI_ERROR(env, napi_param_number_error);
    }
    
    return ParseIncAsync(env, args[0], NOFLAG);
}


napi_value json_utils::ParseIncAsyncWithOptions(napi_env env, napi_callback_info info) {
    size_t argc = 2;
    napi_value args[2];
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    if (argc < 2) {
        HANDLE_NAPI_ERROR(env, napi_param_number_error);
    }
    
    uint32_t flag;
    HANDLE_NAPI_ERROR(env, napi_get_value_uint32(env, args[1], &flag));
    
    return ParseIncAsync(env, args[0], flag);
}
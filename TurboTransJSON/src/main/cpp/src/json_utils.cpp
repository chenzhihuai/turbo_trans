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

#include <cstdint>
#include <memory>
#include "json_error.h"
#include "yyjson.h"
#include "json_implement.h"
#include "yyjson_util.h"
#include "securec.h"
#include "json_utils.h"

constexpr size_t PARAMETER_ONE = 1;
constexpr size_t PARAMETER_TWO = 2;
constexpr size_t NO_FLAG = 0;

using namespace json_error;

struct AsyncData {
    napi_deferred deferred;
    char *data;
    size_t byteLength;
    uint32_t flag;
    yyjson_doc* doc;
    bool success;
    std::string errorMsg;
};

napi_value ParseJson(napi_env env, napi_value arg0, uint32_t flag)
{
    size_t strLen;
    HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, arg0, nullptr, 0, &strLen));
    
    std::unique_ptr<char[]> jsonStr = std::make_unique<char[]>(strLen + YYJSON_PADDING_SIZE);
    HANDLE_NAPI_ERROR(env, napi_get_value_string_utf8(env, arg0, jsonStr.get(), strLen + YYJSON_PADDING_SIZE, &strLen));
    
    return json_implement::ParseJson(env, jsonStr.get(), strLen, flag);
}

napi_value json_utils::Parse(napi_env env, napi_callback_info info)
{
    size_t argc = PARAMETER_ONE;
    napi_value args[PARAMETER_ONE] = {nullptr};
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < PARAMETER_ONE) {
        HANDLE_NAPI_ERROR(env, NAPI_PARAM_NUMBER_ERROR);
    }
    
    return ParseJson(env, args[0], NO_FLAG);
}

napi_value json_utils::ParseWithOptions(napi_env env, napi_callback_info info)
{
    size_t argc = PARAMETER_TWO;
    napi_value args[PARAMETER_TWO] = {nullptr};
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < PARAMETER_TWO) {
        HANDLE_NAPI_ERROR(env, NAPI_PARAM_NUMBER_ERROR);
    }
    
    uint32_t flag;
    HANDLE_NAPI_ERROR(env, napi_get_value_uint32(env, args[1], &flag));
    
    return ParseJson(env, args[0], flag);
}

napi_value json_utils::Stringify(napi_env env, napi_callback_info info)
{
    size_t argc = PARAMETER_ONE;
    napi_value args[PARAMETER_ONE];
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < PARAMETER_ONE) {
        HANDLE_NAPI_ERROR(env, NAPI_PARAM_NUMBER_ERROR);
    }
    
    return json_implement::Stringify(env, args[0], NO_FLAG);
}

napi_value json_utils::StringifyToBuffer(napi_env env, napi_callback_info info)
{
    size_t argc = PARAMETER_ONE;
    napi_value args[PARAMETER_ONE];
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < PARAMETER_ONE) {
        HANDLE_NAPI_ERROR(env, NAPI_PARAM_NUMBER_ERROR);
    }
    
    return json_implement::StringifyToBuffer(env, args[0], NO_FLAG);
}

napi_value json_utils::StringifyWithOptions(napi_env env, napi_callback_info info)
{
    size_t argc = PARAMETER_TWO;
    napi_value args[PARAMETER_TWO];
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < PARAMETER_TWO) {
        HANDLE_NAPI_ERROR(env, NAPI_PARAM_NUMBER_ERROR);
    }
    
    uint32_t flag;
    HANDLE_NAPI_ERROR(env, napi_get_value_uint32(env, args[1], &flag));
    
    return json_implement::Stringify(env, args[0], flag);
}

napi_value json_utils::StringifyToBufferWithOptions(napi_env env, napi_callback_info info)
{
    size_t argc = PARAMETER_TWO;
    napi_value args[PARAMETER_TWO];
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < PARAMETER_TWO) {
        HANDLE_NAPI_ERROR(env, NAPI_PARAM_NUMBER_ERROR);
    }
    
    uint32_t flag;
    HANDLE_NAPI_ERROR(env, napi_get_value_uint32(env, args[1], &flag));
    
    return json_implement::StringifyToBuffer(env, args[0], flag);
}

napi_value ParseInc(napi_env env, napi_value arg0, uint32_t flag)
{
    bool isArrayBuffer = false;
    HANDLE_NAPI_ERROR(env, napi_is_arraybuffer(env, arg0, &isArrayBuffer));
    if (!isArrayBuffer) {
        HANDLE_NAPI_ERROR(env, NAPI_PARAM_TYPE_ERROR);
    }
    
    void *data = nullptr;
    size_t byteLength = 0;
    HANDLE_NAPI_ERROR(env, napi_get_arraybuffer_info(env, arg0, &data, &byteLength));
    
    return json_implement::ParseInc(env, (char*)data, byteLength, flag);
}

napi_value json_utils::ParseInc(napi_env env, napi_callback_info info)
{
    size_t argc = PARAMETER_ONE;
    napi_value args[PARAMETER_ONE];
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < PARAMETER_ONE) {
        HANDLE_NAPI_ERROR(env, NAPI_PARAM_NUMBER_ERROR);
    }
    
    return ParseInc(env, args[0], NO_FLAG);
}

napi_value json_utils::ParseIncWithOptions(napi_env env, napi_callback_info info)
{
    size_t argc = PARAMETER_TWO;
    napi_value args[PARAMETER_TWO];
    
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    if (argc < PARAMETER_TWO) {
        HANDLE_NAPI_ERROR(env, NAPI_PARAM_NUMBER_ERROR);
    }
    
    uint32_t flag;
    HANDLE_NAPI_ERROR(env, napi_get_value_uint32(env, args[1], &flag));
    
    return ParseInc(env, args[0], flag);
}

void parseIncAsync(napi_env env, void* data)
{
    AsyncData* asyncData = static_cast<AsyncData*>(data);
    yyjson_read_flag flg = asyncData->flag | YYJSON_READ_NOFLAG |
                            // Allow a trailing comma after the last element of an object or array.
                            YYJSON_READ_ALLOW_TRAILING_COMMAS |
                            // Allow recognition of 1e999, NaN, inf, and -Infinity.
                            YYJSON_READ_ALLOW_INF_AND_NAN |
                            // Allow numbers that exceed the double range to be represented as raw strings.
                            YYJSON_READ_BIGNUM_AS_RAW;
    yyjson_util::unique_yyjson_incr_state state(yyjson_incr_new(asyncData->data,
        asyncData->byteLength, flg, nullptr));

    if (state.get() == nullptr) {
        asyncData->errorMsg = YYJSONErrorMessages.find(YYJSON_CREATE_STATE_FAILED)->second;
        return;
    }

    yyjson_read_err err;
    size_t readSoFar = 0;
    size_t blockSize = yyjson_util::GetBlockSize(asyncData->byteLength);
    yyjson_doc* doc = nullptr;
    do {
        readSoFar += blockSize;
        if (readSoFar > asyncData->byteLength) {
            readSoFar = asyncData->byteLength;
        }
        doc = yyjson_incr_read(state.get(), readSoFar, &err);
        if (err.code == YYJSON_READ_SUCCESS) {
            break;
        }
        if (err.code != YYJSON_READ_ERROR_MORE) {
            asyncData->errorMsg = GetErrorMsgByYYJSONReadErr(asyncData->data, asyncData->byteLength, err);
            return;
        }
    } while (readSoFar < asyncData->byteLength);

    if (doc == nullptr) {
        asyncData->errorMsg = GetErrorMsgByYYJSONReadErr(asyncData->data, asyncData->byteLength, err);
        return;
    }

    asyncData->doc = doc;
    asyncData->success = true;
}


void parseIncAsyncCompleted(napi_env env, napi_status status, void* data)
{
    AsyncData* asyncData = static_cast<AsyncData*>(data);
    if (asyncData->success && asyncData->doc != nullptr) {
        yyjson_val* root = yyjson_doc_get_root(asyncData->doc);
        napi_value result = yyjson_util::YYJSONToNapi(env, root, DEFAULT);
        napi_resolve_deferred(env, asyncData->deferred, result);
    } else {
        napi_value error_msg;
        napi_create_string_utf8(env, asyncData->errorMsg.c_str(), asyncData->errorMsg.length(), &error_msg);
        napi_value error;
        napi_create_error(env, nullptr, error_msg, &error);
        napi_reject_deferred(env, asyncData->deferred, error);
    }
    yyjson_doc_free(asyncData->doc);
    delete asyncData;
}


napi_value ParseIncAsync(napi_env env, napi_value arg0, uint32_t flag)
{
    bool isArrayBuffer = false;
    HANDLE_NAPI_ERROR(env, napi_is_arraybuffer(env, arg0, &isArrayBuffer));
    if (!isArrayBuffer) {
        HANDLE_NAPI_ERROR(env, NAPI_PARAM_TYPE_ERROR);
    }
    
    void *data = nullptr;
    size_t byteLength = 0;
    HANDLE_NAPI_ERROR(env, napi_get_arraybuffer_info(env, arg0, &data, &byteLength));
    
    napi_deferred deferred;
    napi_value promise;
    HANDLE_NAPI_ERROR(env, napi_create_promise(env, &deferred, &promise));
    
    napi_value resource_name;
    HANDLE_NAPI_ERROR(env, napi_create_string_utf8(env, "ParseIncAsync", NAPI_AUTO_LENGTH, &resource_name));
    AsyncData* asyncData = new AsyncData{deferred, static_cast<char*>(data), byteLength, flag, nullptr, false, ""};
    napi_async_work work;
    HANDLE_NAPI_ERROR(env, napi_create_async_work(env, nullptr, resource_name, parseIncAsync,
                                                            parseIncAsyncCompleted, asyncData, &work));
    HANDLE_NAPI_ERROR(env, napi_queue_async_work(env, work));
    return promise;
}


napi_value json_utils::ParseIncAsync(napi_env env, napi_callback_info info)
{
    size_t argc = PARAMETER_ONE;
    napi_value args[PARAMETER_ONE];
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    if (argc < PARAMETER_ONE) {
        HANDLE_NAPI_ERROR(env, NAPI_PARAM_NUMBER_ERROR);
    }
    
    return ParseIncAsync(env, args[0], NO_FLAG);
}


napi_value json_utils::ParseIncAsyncWithOptions(napi_env env, napi_callback_info info)
{
    size_t argc = PARAMETER_TWO;
    napi_value args[PARAMETER_TWO];
    HANDLE_NAPI_ERROR(env, napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    if (argc < PARAMETER_TWO) {
        HANDLE_NAPI_ERROR(env, NAPI_PARAM_NUMBER_ERROR);
    }
    
    uint32_t flag;
    HANDLE_NAPI_ERROR(env, napi_get_value_uint32(env, args[1], &flag));
    
    return ParseIncAsync(env, args[0], flag);
}
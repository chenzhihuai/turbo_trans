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

#include "json_implement.h"
#include "../yyjson/src/yyjson.h"
#include "json_error.h"
#include "yyjson_util.h"

using namespace json_error;
using namespace yyjson_util;

napi_value json_implement::ParseJson(napi_env env, const char *jsonStr, size_t len) {
    unique_yyjson_doc doc(yyjson_read(jsonStr, len, YYJSON_READ_INSITU));
    if (doc.get() == nullptr) {
        handleYYJSONError(env, YYJSON_CREATE_DOC_FAILED);
    }
    yyjson_val *root = yyjson_doc_get_root(doc.get());
    return yyjson_to_napi(env, root);
}

napi_value json_implement::ParseInc(napi_env env, char *data, size_t byteLength) {
    unique_yyjson_incr_state state(yyjson_incr_new(data, byteLength, YYJSON_READ_INSITU, NULL));
    if (state.get() == nullptr) {
        handleYYJSONError(env, YYJSON_CREATE_DOC_FAILED);
    }
    
    unique_yyjson_doc doc;
    yyjson_read_err err;
    size_t readSoFar = 0;
    
    // 测试 10MB、100MB、200MB 文件在不同 BLOCK_SIZE 大小下的时间，大概在 10 ~ 20 次循环附近最低
    //          100kb   500kb   1mb     10mb    100mb   200mb
    // 10MB     0.211   0.204   0.215   0.219
    // 100MB    1.629   1.635   1.604   1.595   1.605
    // 200MB    2.817   2.873   2.826   2.788   2.826   2.802
    const size_t ROUND_TIME = 20;
    size_t blockSize;
    if (byteLength <= ROUND_TIME) {
        blockSize = byteLength;
    } else {
        blockSize = byteLength / (ROUND_TIME - 1);
    }
    
    do {
        readSoFar += blockSize;
        if (readSoFar > byteLength) {
            readSoFar = byteLength;
        }
        doc.reset(yyjson_incr_read(state.get(), readSoFar, &err));
        if (err.code != YYJSON_READ_SUCCESS) {
            handleYYJSONError(env, err.code);
        }
    } while (readSoFar < byteLength);
    
    if (doc.get() == nullptr) {
        handleYYJSONError(env, YYJSON_CREATE_DOC_FAILED);
    }
    
    yyjson_val *root = yyjson_doc_get_root(doc.get());
    return yyjson_to_napi(env, root);
}

napi_value json_implement::Stringify(napi_env env, napi_value value) {
    unique_yyjson_mut_doc doc(yyjson_mut_doc_new(nullptr));
    
    yyjson_mut_val *root = napi_to_yyjson(env, doc.get(), value);
    yyjson_mut_doc_set_root(doc.get(), root);
    
    std::unique_ptr<char, FreeDeleter> json(yyjson_mut_write(doc.get(), YYJSON_WRITE_NOFLAG, nullptr));
    if (json.get() == nullptr) {
        handleYYJSONError(env, YYJSON_DOC_TO_JSON_ERROR);
    }
    
    napi_value result;
    handleNapiError(env, napi_create_string_utf8(env, json.get(), NAPI_AUTO_LENGTH, &result));
    return result;
}
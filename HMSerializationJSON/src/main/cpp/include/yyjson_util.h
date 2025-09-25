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

#ifndef HMSERIALIZATION_YYJSON_UTIL_H
#define HMSERIALIZATION_YYJSON_UTIL_H

#include <memory>
#include "../yyjson/src/yyjson.h"
#include "napi/native_api.h"

#if defined(__GNUC__) || defined(__clang__)
#define likely(x)   __builtin_expect(!!(x), 1)
#define unlikely(x) __builtin_expect(!!(x), 0)
#else
#define likely(x)   (x)
#define unlikely(x) (x)
#endif

namespace yyjson_util {
struct yyjson_doc_deleter {
    void operator()(yyjson_doc *doc) const
    {
        if (doc) {
            yyjson_doc_free(doc);
        }
    }
};

struct yyjson_incr_state_deleter {
    void operator()(yyjson_incr_state *state) const
    {
        if (state) {
            yyjson_incr_free(state);
        }
    }
};

struct yyjson_mut_doc_deleter {
    void operator()(yyjson_mut_doc *mdoc) const
    {
        if (mdoc) {
            yyjson_mut_doc_free(mdoc);
        }
    }
};

struct FreeDeleter {
    void operator()(char* p) const noexcept
    {
        free(p);
    }
};

struct CharPtrDeleter {
    void operator()(char* p) const
    {
        delete[] p;
    }
};

using unique_yyjson_doc = std::unique_ptr<yyjson_doc, yyjson_doc_deleter>;

using unique_yyjson_incr_state = std::unique_ptr<yyjson_incr_state, yyjson_incr_state_deleter>;

using unique_yyjson_mut_doc = std::unique_ptr<yyjson_mut_doc, yyjson_mut_doc_deleter>;

using unique_char_ptr = std::unique_ptr<char[], CharPtrDeleter>;

// 长生命周期的 bool 类型 napi_value
inline napi_value g_napiTrue;
inline napi_value g_napiFalse;

/**
 * 将yyjson值转换为Node-API值
 * @param env
 * @param val
 * @return
 */
napi_value yyjson_to_napi(napi_env env, yyjson_val *val);

/**
 * 将Node-API值转换为yyjson可变值
 * @param env
 * @param doc
 * @param value
 * @return
 */
yyjson_mut_val* napi_to_yyjson(napi_env env, yyjson_mut_doc* doc, napi_value value);

/**
 * 获取流式解析块大小
 * @param byteLength
 * @return
 */
size_t getBlockSize(size_t byteLength);
}

#endif //HMSERIALIZATION_YYJSON_UTIL_H

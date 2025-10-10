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

#ifndef HMSERIALIZATION_JSON_UTILS_H
#define HMSERIALIZATION_JSON_UTILS_H

#include "napi/native_api.h"

namespace json_utils {
/**
 * 将JSON字符串反序列化为ESObject对象
 * @param env
 * @param info
 * @return
 */
napi_value Parse(napi_env env, napi_callback_info info);

/**
 * 将ArrayBuffer中的JSON数据增量解析为ESObject对象
 * @param enc
 * @param info
 * @return
 */
napi_value ParseInc(napi_env enc, napi_callback_info info);

/**
 * 异步操作：将ArrayBuffer中的JSON数据增量解析为ESObject对象
 * @param enc
 * @param info
 * @return
 */
napi_value ParseIncAsync(napi_env enc, napi_callback_info info);

/**
 * 将ESObject对象序列化为JSON字符串
 * @param env
 * @param info
 * @return
 */
napi_value Stringify(napi_env env, napi_callback_info info);

/**
 * 将ESObject对象序列化为ArrayBuffer
 * @param env
 * @param info
 * @return
 */
napi_value StringifyToBuffer(napi_env env, napi_callback_info info);

/**
 * 将JSON字符串反序列化为ESObject对象，携带FLAG信息
 * @param env
 * @param info
 * @return
 */
napi_value ParseWithOptions(napi_env env, napi_callback_info info);

/**
 * 将ArrayBuffer中的JSON数据增量解析为ESObject对象，携带FLAG信息
 * @param enc
 * @param info
 * @return
 */
napi_value ParseIncWithOptions(napi_env enc, napi_callback_info info);

/**
 * 异步操作：将ArrayBuffer中的JSON数据增量解析为ESObject对象，携带FLAG信息
 * @param enc
 * @param info
 * @return
 */
napi_value ParseIncAsyncWithOptions(napi_env enc, napi_callback_info info);

/**
 * 将ESObject对象序列化为JSON字符串，携带FLAG信息
 * @param env
 * @param info
 * @return
 */
napi_value StringifyWithOptions(napi_env env, napi_callback_info info);

/**
 * 将ESObject对象序列化为ArrayBuffer，携带FLAG信息
 * @param env
 * @param info
 * @return
 */
napi_value StringifyToBufferWithOptions(napi_env env, napi_callback_info info);
}

#endif // HMSERIALIZATION_JSON_UTILS_H

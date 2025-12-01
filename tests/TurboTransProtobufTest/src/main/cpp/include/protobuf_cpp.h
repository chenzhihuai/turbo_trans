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

#ifndef TURBO_TRANS_PROTOBUF_H
#define TURBO_TRANS_PROTOBUF_H
#include "addressbook.pb.h"
#include "google/protobuf/message.h"
#include "napi/native_api.h"
namespace turbo_trans {
namespace protobuf_cpp {
const uint64_t FIXED_SEED = 42;

#define NUM_0 0
#define NUM_1 1
#define NUM_2 2
#define NUM_3 3
#define NUM_4 4
#define NUM_5 5
#define NUM_6 6
#define NUM_7 7
#define NUM_8 8
#define NUM_9 9
#define NUM_10 10
#define NUM_50 50
#define NUM_100 100
#define NUM_200 200
#define NUM_300 300
#define NUM_400 400
#define NUM_500 500
#define NUM_600 600
#define NUM_700 700
#define NUM_800 800
#define NUM_900 900
#define NUM_1000 1000
#define NUM_1024 1024

const std::string CHAR_POOL = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
const std::string LOWERCASE_POOL = "abcdefghijklmnopqrstuvwxyz";
const std::string UPPERCASE_POOL = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";

napi_value EncodeUtil(napi_env env, google::protobuf::Message *original);

napi_value DecodeUtil(napi_env env, napi_callback_info info, google::protobuf::Message *original);

napi_value GetRepeatedTestPb3EncodeRes(napi_env env, napi_callback_info info);
napi_value GetRepeatedTestPb3DecodeRes(napi_env env, napi_callback_info info);
napi_value GetSimpleTestPb3EncodeRes(napi_env env, napi_callback_info info);
napi_value GetSimpleTestPb3DecodeRes(napi_env env, napi_callback_info info);
napi_value GetEnumTestPb2EncodeRes(napi_env env, napi_callback_info info);
napi_value GetEnumTestPb2DecodeRes(napi_env env, napi_callback_info info);
napi_value GetEnumTestPb3DecodeRes(napi_env env, napi_callback_info info);
napi_value GetEnumTestPb3EncodeRes(napi_env env, napi_callback_info info);
napi_value GetMapTestPb3DecodeRes(napi_env env, napi_callback_info info);
napi_value GetMapTestPb3EncodeRes(napi_env env, napi_callback_info info);
napi_value GetOneofTestPb3EncodeRes(napi_env env, napi_callback_info info);
napi_value GetOneofTestPb3DecodeRes(napi_env env, napi_callback_info info);
napi_value GetSimpleTestPb2DecodeRes(napi_env env, napi_callback_info info);
napi_value GetSimpleTestPb2EncodeRes(napi_env env, napi_callback_info info);
napi_value GetAllTypesByCount(napi_env env, napi_callback_info info);
napi_value GenerateAllTypesBySize(napi_env env, napi_callback_info info);
napi_value GetAnyDecodeRes(napi_env env, napi_callback_info info);
napi_value GetAnyEncodeRes(napi_env env, napi_callback_info info);
napi_value GetAllTypesBySize(napi_env env, napi_callback_info info);
napi_value GetAddressBookByCount(napi_env env, napi_callback_info info);
napi_value GetAddressBookDecodeStr(napi_env env, napi_callback_info info);

}  // namespace protobuf_cpp

}  // namespace turbo_trans

#endif  // TURBO_TRANS_PROTOBUF_H

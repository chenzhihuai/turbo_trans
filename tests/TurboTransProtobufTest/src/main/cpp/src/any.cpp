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
#include "google/protobuf/any.pb.h"
#include "google/protobuf/util/json_util.h"
#include "napi/native_api.h"
#include "protobuf_cpp.h"

tutorial::AddressBook GenerateRandomAddressBook(uint32_t seed, int person_count, int history_call_count_per_person,
                                                int phone_count_per_person);
napi_value turbo_trans::protobuf_cpp::GetAnyEncodeRes(napi_env env, napi_callback_info info)
{
    google::protobuf::Any any_original;
    tutorial::AddressBook book = GenerateRandomAddressBook(1, 10, 10, 10);
    any_original.PackFrom(book);
    return turbo_trans::protobuf_cpp::EncodeUtil(env, &any_original);
}

napi_value turbo_trans::protobuf_cpp::GetAnyDecodeRes(napi_env env, napi_callback_info info)
{
    google::protobuf::Any any_original;
    size_t argc = 1;
    napi_value args[1] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    napi_valuetype type;
    napi_typeof(env, args[0], &type);
    if (type != napi_object) {
        napi_throw_error(env, nullptr, "param must be an object");
    }
    void *data_ptr = nullptr;
    size_t data_length = 0;
    napi_get_arraybuffer_info(env, args[0], &data_ptr, &data_length);

    napi_value res;
    if (!any_original.ParseFromArray(data_ptr, data_length)) {
        std::string error = any_original.InitializationErrorString();
        if (!error.empty()) {
            napi_create_string_utf8(env, error.c_str(), NAPI_AUTO_LENGTH, &res);
            return res;
        }
    }
    if (any_original.Is<tutorial::AddressBook>()) {
        tutorial::AddressBook book;
        any_original.UnpackTo(&book);
        google::protobuf::util::JsonPrintOptions options;
        options.add_whitespace = true;
        options.preserve_proto_field_names = true;
        options.always_print_enums_as_ints = true;

        std::string json_str;
        google::protobuf::util::MessageToJsonString(book, &json_str, options);

        napi_create_string_utf8(env, json_str.c_str(), NAPI_AUTO_LENGTH, &res);
        return res;
    }
    return nullptr;
}

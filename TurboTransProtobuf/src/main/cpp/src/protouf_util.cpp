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

#include "google/protobuf/descriptor.pb.h"
#include "protobuf_util.h"
#include "napi_util.h"
#include "logger.h"
#include <cstdint>
bool JsToMessageInt32(const napi_env env, google::protobuf::Message *msg,
                      const google::protobuf::FieldDescriptor *field, napi_value value, bool is_repeated = false) {
  int32_t val;
  CHECK_COND(NapiUtil::GetInt32(env, value, val) == napi_ok, false, "js to message error,get int32 error");
  auto *reflection = msg->GetReflection();
  if (is_repeated) {
    reflection->AddInt32(msg, field, val);
  } else {
    reflection->SetInt32(msg, field, val);
  }
  return true;
}

bool JsToMessageInt64(const napi_env env, google::protobuf::Message *msg,
                      const google::protobuf::FieldDescriptor *field, napi_value value, bool is_repeated = false) {
  int64_t val;
  CHECK_COND(NapiUtil::GetInt64(env, value, val) == napi_ok, false, "js to message error,get int64 error");
  auto *reflection = msg->GetReflection();
  if (is_repeated) {
    reflection->AddInt64(msg, field, val);
  } else {
    reflection->SetInt64(msg, field, val);
  }
  return true;
}

bool JsToMessageDouble(const napi_env env, google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value value, bool is_repeated = false) {
  double val;
  CHECK_COND(NapiUtil::GetDouble(env, value, val) == napi_ok, false, "js to message error,get double error");
  auto *reflection = msg->GetReflection();
  if (is_repeated) {
    reflection->AddDouble(msg, field, val);
  } else {
    reflection->SetDouble(msg, field, val);
  }
  return true;
}

bool JsToMessageString(const napi_env env, google::protobuf::Message *msg,
                       const google::protobuf::FieldDescriptor *field, napi_value value, bool is_repeated = false) {
  std::string val;
  CHECK_COND(NapiUtil::GetStringUtf8(env, value, val) == napi_ok, false, "js to message error,get double error");
  auto *reflection = msg->GetReflection();
  if (is_repeated) {
    reflection->AddString(msg, field, val);
  } else {
    reflection->SetString(msg, field, val);
  }
  return true;
}

protobuf_util::Converter &protobuf_util::Converter::getInstance() {
  static Converter instance;
  static bool isInitialized = []() {
    auto jsToMessageFunctionMap = instance.getJsToMessageFunctionMap();
    jsToMessageFunctionMap[google::protobuf::FieldDescriptor::TYPE_DOUBLE] = JsToMessageDouble;
    jsToMessageFunctionMap[google::protobuf::FieldDescriptor::TYPE_INT32] = JsToMessageInt32;
    jsToMessageFunctionMap[google::protobuf::FieldDescriptor::TYPE_INT64] = JsToMessageInt64;
    jsToMessageFunctionMap[google::protobuf::FieldDescriptor::TYPE_STRING] = JsToMessageString;
    return true;
  }();
  if (isInitialized) {
    LOGI("init success");
  }
  return instance;
}

bool protobuf_util::Converter::MessageToJs(napi_env env, google::protobuf::Message *msg, napi_value value) {
  return true;
}

bool ConvertSingleMessage(napi_env env, napi_value prop_value, const google::protobuf::Reflection *reflection,
                          const google::protobuf::FieldDescriptor *field, google::protobuf::Message *msg) {
  google::protobuf::Message *_msg = reflection->MutableMessage(msg, field);
  protobuf_util::Converter &instance = protobuf_util::Converter::getInstance();
  return instance.JsToMessage(env, prop_value, _msg);
}

bool protobuf_util::Converter::JsToMessage(napi_env env, napi_value value, google::protobuf::Message *msg) {
  CHECK_COND(NapiUtil::CheckObject(env, value), false, "value is not object");
  const google::protobuf::Descriptor *desc = msg->GetDescriptor();
  const google::protobuf::Reflection *reflection = msg->GetReflection();
  if (!desc || !reflection) {
    LOGE("Protobuf message has no descriptor");
    napi_throw_error(env, nullptr, "Protobuf message has no descriptor");
    return false;
  }
  napi_value prop_names;
  CHECK_COND(napi_get_property_names(env, value, &prop_names) == napi_ok, false, "Failed to get property names");
  uint32_t prop_length;
  CHECK_COND(napi_get_array_length(env, prop_names, &prop_length) == napi_ok, false, "Failed to get property count");
  for (uint32_t i = 0; i < prop_length; i++) {
    napi_value prop_name;
    CHECK_COND(napi_get_element(env, prop_names, i, &prop_name) == napi_ok, false,
               "Failed to get element ,index is %{public}d", i);
    std::string prop_name_str;
    CHECK_COND(NapiUtil::GetStringUtf8(env, prop_name, prop_name_str) == napi_ok, false,
               "Failed to get property name ,index is %{public}d", i);

    std::string prop_name_cover_str = PropertyToMessage(prop_name_str);
    const google::protobuf::FieldDescriptor *filed = desc->FindFieldByName(prop_name_cover_str);
    if (!filed) {
      LOGD("not exist filed,property name is %{public}s ,cover result is %{public}s", prop_name_str.c_str(),
           prop_name_cover_str.c_str());
      continue;
    }
    napi_value prop_value;
    CHECK_COND(napi_get_property(env, prop_names, prop_name, &prop_value) == napi_ok, false,
               "Failed to get property value ,property name is %{public}s", i);
    protobuf_util::Converter &instance = protobuf_util::Converter::getInstance();
    auto map = instance.getJsToMessageFunctionMap();
    auto file_type = filed->type();
    auto it = map.find(file_type);
    if (it == map.end()) {
      LOGW("not exist cover js to message function ,type is %{public}d", file_type);
      continue;
    }
    auto func = map[file_type];
    bool success;
    if (!filed->is_repeated()) {
      success = func(env, msg, filed, prop_value, false);
    } else {
      uint32_t array_length;
      CHECK_COND((napi_get_array_length(env, prop_value, &array_length) == napi_ok), false,
                 "error get arr length ,error name is %{public}s", prop_name_str.c_str());
      for (uint32_t i = 0; i < array_length; i++) {
        napi_value element;
        CHECK_COND((napi_get_element(env, prop_value, i, &element) == napi_ok), false,
                   "error get element error name is %{public}s ,index is %{public}s", prop_name_str.c_str(), i);
        success = func(env, msg, filed, element, true);
        if (!success) {
          LOGE("error get element error name is %{public}s ,index is %{public}s", prop_name_str.c_str(), i);
        }
      }
    }
    if (!success) {
      LOGE("t cover js to message error ,type is %{public}d", file_type);
      continue;
    }
  }

  return true;
}
std::string protobuf_util::Converter::PropertyToJs(std::string propertyName) { return propertyName; }
std::string protobuf_util::Converter::PropertyToMessage(std::string propertyName) { return propertyName; }


google::protobuf::DescriptorPool &protobuf_util::getGlobalDescPool() {
  static google::protobuf::DescriptorPool instance;
  return instance;
}

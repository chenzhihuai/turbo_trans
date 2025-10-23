//
// Created on 2025/10/23.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".
#include "protobuf_cpp.h"
#include "protobuf/repeated_test_pb3.pb.h"
#include "napi/native_api.h"

napi_value turbo_trans::protobuf_cpp::MessageToJs(napi_env env, google::protobuf::Message *msg) {
    
 size_t serialized_size = msg->ByteSizeLong();
  void *arr_buf_ptr = nullptr;
  napi_value arraybuffer = nullptr;
  napi_create_arraybuffer(env, serialized_size, &arr_buf_ptr, &arraybuffer);
 
  bool serialize_status = msg->SerializeToArray(static_cast<char*>(arr_buf_ptr),serialized_size);
  if (!serialize_status) {
    return nullptr;
  }
  if (arr_buf_ptr != nullptr) {
    return arraybuffer;
  } else {
    return nullptr;
  }
}
napi_value turbo_trans::protobuf_cpp::DecodeUtil(napi_env env, napi_callback_info info, google::protobuf::Message *original) {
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
  if (!original->ParseFromArray(data_ptr, data_length)) {
    std::string error = original->InitializationErrorString();
    if (!error.empty()) {
      napi_create_string_utf8(env, error.c_str(), NAPI_AUTO_LENGTH, &res);
      return res;
    }
  }
  napi_create_string_utf8(env, original->DebugString().c_str(), NAPI_AUTO_LENGTH, &res);
  return res;
}
napi_value turbo_trans::protobuf_cpp::GetRepeatedTestPb3EncodeRes(napi_env env, napi_callback_info info) {
  repeated_test_pb3 original;

  // 添加repeated string
  original.add_repeated_string("first string");
  original.add_repeated_string("second string");
  original.add_repeated_string("第三个字符串");

  // 添加repeated bytes（二进制数据示例）
  std::string bytes1 = "binary data 1";
  original.add_repeated_bytes(bytes1.data(), bytes1.size());
  std::vector<char> bytes2 = {'\x01', '\x02', '\x03', '\x04'};
  original.add_repeated_bytes(bytes2.data(), bytes2.size());

  // 添加repeated enum
  original.add_repeated_enum(REPEATED_TEST_PB3_ACTIVE);
  original.add_repeated_enum(REPEATED_TEST_PB3_INACTIVE);
  original.add_repeated_enum(REPEATED_TEST_PB3_UNKNOWN);

  // 添加repeated message
  auto *msg1 = original.add_repeated_message();
  msg1->set_content("message content 1");
  auto *msg2 = original.add_repeated_message();
  msg2->set_content("消息内容 2");

  return turbo_trans::protobuf_cpp::MessageToJs(env, &original);
}

napi_value turbo_trans::protobuf_cpp::GetRepeatedTestPb3DecodeRes(napi_env env, napi_callback_info info) {
repeated_test_pb3 original;
 return turbo_trans::protobuf_cpp::DecodeUtil(env,info,&original);
}

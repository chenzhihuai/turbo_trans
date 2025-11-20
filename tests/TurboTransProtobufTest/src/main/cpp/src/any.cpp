//
// Created on 2025/11/18.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".

#include "google/protobuf/any.pb.h"
#include "protobuf_cpp.h"
#include "napi/native_api.h"

napi_value turbo_trans::protobuf_cpp::GetAnyEncodeRes(napi_env env, napi_callback_info info){
    google::protobuf::Any original;
    original.set_type_url("123"); // person ==>typeurl
    original.set_value("43");// person ==>encode
    return turbo_trans::protobuf_cpp::EncodeUtil(env, &original);
}

napi_value turbo_trans::protobuf_cpp::GetAnyDecodeRes(napi_env env, napi_callback_info info) {
    google::protobuf::Any original;
    return turbo_trans::protobuf_cpp::DecodeUtil(env, info, &original);
}
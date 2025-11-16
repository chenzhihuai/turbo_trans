//
// Created on 2025/10/23.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".

#ifndef TURBO_TRANS_PROTOBUF_H
#define TURBO_TRANS_PROTOBUF_H
#include "google/protobuf/message.h"
#include "napi/native_api.h"
namespace turbo_trans {
namespace protobuf_cpp {

const uint64_t FIXED_SEED = 42;

/**
 * RepeatedTestPb3 Encode
 * @param env
 * @param info
 * @return
 */
napi_value GetRepeatedTestPb3EncodeRes(napi_env env, napi_callback_info info);
/**
 * RepeatedTestPb3 Decode
 * @param env
 * @param info
 * @return
 */
napi_value GetRepeatedTestPb3DecodeRes(napi_env env, napi_callback_info info);
/**
 * all types ,性能测试用例
 * @param env
 * @param info
 * @return
 */
napi_value GetAllTypesBySize(napi_env env, napi_callback_info info);

napi_value EncodeUtil(napi_env env, google::protobuf::Message *msg);

napi_value GetSimpleTestPb2EncodeRes(napi_env env, napi_callback_info info);

napi_value GetSimpleTestPb2DecodeRes(napi_env env, napi_callback_info info);

napi_value MessageToJs(napi_env env, google::protobuf::Message *original);

napi_value DecodeUtil(napi_env env, napi_callback_info info, google::protobuf::Message *original);

} // namespace protobuf_cpp

} // namespace turbo_trans

#endif // TURBO_TRANS_PROTOBUF_H

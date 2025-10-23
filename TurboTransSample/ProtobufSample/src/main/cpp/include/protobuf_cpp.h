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
/**
 * 包含所有普通类型的序列化
 * @param env
 * @param info
 * 入参:无
 * 出参: 序列化结果，二进制，arraybuffer返回
 * @return
 */
napi_value GetCommonTypeEncodeRes(napi_env env, napi_callback_info info);
/**
 * 包含所有普通类型的数组序列化
 * @param env
 * @param info
 * 入参:无
 * 出参: 序列化结果，二进制，arraybuffer返回
 * 入参:二进制，arraybuffer类型
 * 出参:bool，是否可以正确反序列化
 * @return
 */
napi_value GetRepeatedCommonTypeEncodeRes(napi_env env, napi_callback_info info);
/**
 * 枚举
 * @param env
 * @param info
 * @return
 */
napi_value GetEnumEncodeRes(napi_env env, napi_callback_info info);
napi_value GetRepeatedEnumEncodeRes(napi_env env, napi_callback_info info);
/**
 * map
 * @param env
 * @param info
 * @return
 */
napi_value GetMapEncodeRes(napi_env env, napi_callback_info info);
napi_value GetRepeatedMapEncodeRes(napi_env env, napi_callback_info info);
/**
 * any
 * @param env
 * @param info
 * @return
 */
napi_value GetAnyEncodeRes(napi_env env, napi_callback_info info);
napi_value GetRepeatedAnyEncodeRes(napi_env env, napi_callback_info info);
/**
 * oneof
 * @param env
 * @param info
 * @return
 */
napi_value GetOneOfEncodeRes(napi_env env, napi_callback_info info);
napi_value GetRepeatedOneOfEncodeRes(napi_env env, napi_callback_info info);


napi_value GetRepeatedTestPb3EncodeRes(napi_env env, napi_callback_info info);
napi_value GetRepeatedTestPb3DecodeRes(napi_env env, napi_callback_info info);


/**
 * 包含所有普通类型的序列化
 * @param env
 * @param info
 * 入参:二进制，arraybuffer类型
 * 出参:bool，是否可以正确反序列化
 * @return
 */
napi_value GetCommonTypeDecodeRes(napi_env env, napi_callback_info info);
/**
 * 包含所有普通类型的数组反序列化
 * @param env
 * @param info
 * 入参:二进制，arraybuffer类型
 * 出参:bool，是否可以正确反序列化
 * @return
 */
napi_value GetRepeatedCommonTypeDecodeRes(napi_env env, napi_callback_info info);
/**
 *
 * @param env
 * @param info
 * @return
 */
napi_value GetEnumDecodeRes(napi_env env, napi_callback_info info);
napi_value GetRepeatedEnumDecodeRes(napi_env env, napi_callback_info info);
napi_value GetMapDecodeRes(napi_env env, napi_callback_info info);
napi_value GetRepeatedMapDecodeRes(napi_env env, napi_callback_info info);
napi_value GetAnyDecodeRes(napi_env env, napi_callback_info info);
napi_value GetRepeatedAnyDecodeRes(napi_env env, napi_callback_info info);
napi_value GetOneOfDecodeRes(napi_env env, napi_callback_info info);
napi_value GetRepeatedOneOfDecodeRes(napi_env env, napi_callback_info info);

napi_value MessageToJs(napi_env env, google::protobuf::Message *original);

napi_value DecodeUtil(napi_env env, napi_callback_info info, google::protobuf::Message *original);

} // namespace protobuf_cpp

} // namespace turbo_trans

#endif // TURBO_TRANS_PROTOBUF_H

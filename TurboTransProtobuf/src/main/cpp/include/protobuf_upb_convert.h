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

#ifndef TURBO_TRANS_PROTOBUF_UPB_CONVERT_H
#define TURBO_TRANS_PROTOBUF_UPB_CONVERT_H

#include <string>

#include "napi/native_api.h"
#include "upb/base/status.h"
#include "upb/reflection/def_pool.h"
#include "upb/reflection/def.h"
#include "upb/reflection/message.h"
#include "upb/message/message.h"
#include "upb/message/compare.h"
#include "upb/message/map.h"
#include "upb/message/accessors.h"
#include "upb/port/def.inc"

namespace protobuf_upb_convert {
constexpr int64_t numberMinValue = -9007199254740992LL;  // -2^53
constexpr int64_t numberMaxValue = 9007199254740992LL;   // 2^53

struct FieldContext {
    upb_Message* msg;
    const upb_MiniTableField* field;
    const upb_FieldDef* fieldDef;
    upb_Arena* arena;
    napi_value obj;
    std::string filedAlias;
};

/**
 * Converts a object to a Protobuf message.
 * @param env
 * @param objVal
 * @param msg
 * @param msgDef
 * @param arena
 * @return
 */
bool JSObjectToUpbMessage(napi_env env, napi_value objVal, upb_Message* msg, const upb_MessageDef* msgDef,
                          upb_Arena* arena);

/**
 * Converts a Protobuf message to a object.
 * @param env
 * @param msg
 * @param msgDef
 * @param arena
 * @return
 */
napi_value UpbMessageToJSObject(napi_env env, const upb_Message* msg, const upb_MessageDef* msgDef, upb_Arena* arena);
}  // namespace protobuf_upb_convert

#endif  // TURBO_TRANS_PROTOBUF_UPB_CONVERT_H

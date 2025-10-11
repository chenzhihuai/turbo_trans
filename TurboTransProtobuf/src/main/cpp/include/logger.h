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

#ifndef TURBO_TRANS_LOGGER_H
#define TURBO_TRANS_LOGGER_H

#include "hilog/log.h"
#include <cstdint>

void ProtobufLog(LogLevel loglevel, const char *tag, const char *filename, int32_t line, const char *format, ...) ;


#define PROTOBUF_TAG "TURBO_TRANS_PROTOBUF_TAG"
#define LOGE(fmt, arg...) ProtobufLog(LOG_ERROR, PROTOBUF_TAG, __FILE_NAME__, __LINE__, fmt, ##arg)
#define LOGI(fmt, arg...) ProtobufLog(LOG_INFO, PROTOBUF_TAG, __FILE_NAME__, __LINE__, fmt, ##arg)
#define LOGW(fmt, arg...) ProtobufLog(LOG_WARN, PROTOBUF_TAG, __FILE_NAME__, __LINE__, fmt, ##arg)
#define LOGD(fmt, arg...) ProtobufLog(LOG_DEBUG, PROTOBUF_TAG, __FILE_NAME__, __LINE__, fmt, ##arg)


#endif // TURBO_TRANS_LOGGER_H

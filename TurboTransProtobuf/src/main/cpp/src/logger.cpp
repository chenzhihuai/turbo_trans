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

#include "hilog/log.h"
#include <cstdarg>
#include <cstdint>
#include <cstdio>
void ProtobufLog(LogLevel loglevel, const char *tag, const char *filename, int32_t line, const char *format, ...) {
  if (filename == nullptr) {
    filename = "<unknown>";
  }
  const int max_length = 2048;
  char content[max_length] = {0};
  va_list arg;
  va_start(arg, format);
  int count = vsnprintf(content, max_length - 1, format, arg);
  va_end(arg);
  if (count == -1) {
    OH_LOG_Print(LOG_APP, loglevel, LOG_DOMAIN, tag, "[%{public}s:%{public}d] <illegal log format>\n", filename, line);
  }
  OH_LOG_Print(LOG_APP, loglevel, LOG_DOMAIN, tag, "[%{public}s:%{public}d] %{public}s\n", filename, line, content);
}
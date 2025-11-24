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

#ifndef TURBO_TRANS_PROTOBUF_TRACE_H
#define TURBO_TRANS_PROTOBUF_TRACE_H

#include <string>

#include "hitrace/trace.h"

namespace turbo_trans {
namespace protobuf_trace {
#define COMPILE_HIDDEN __attribute__((visibility("hidden")))
class TurboTransProtobufTracer final {
public:
    TurboTransProtobufTracer(HiTrace_Output_Level level = HITRACE_LEVEL_INFO) : _level(level){};

    virtual ~TurboTransProtobufTracer()
    {
        for (int32_t i = 0; i < _count; i++) {
            OH_HiTrace_FinishTraceEx(_level);
        }
        _count = 0;
    }

    void Start(const std::string &label, const char *customArgs)
    {
        OH_HiTrace_StartTraceEx(_level, label.c_str(), customArgs);
        _count++;
    }
    void Finish(const std::string &label)
    {
        OH_HiTrace_FinishTraceEx(_level);
        _count--;
    }

private:
    COMPILE_HIDDEN int32_t _count = 0;
    COMPILE_HIDDEN HiTrace_Output_Level _level = HITRACE_LEVEL_INFO;
};
}  // namespace protobuf_trace
}  // namespace turbo_trans
#endif  // TURBO_TRANS_PROTOBUF_TRACE_H

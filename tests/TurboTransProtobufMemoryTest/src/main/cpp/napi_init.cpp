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

#include "napi/native_api.h"
#include <iostream>
#include <string>
#include <random>
#include "bigdata.pb.h" 

using namespace std;

const uint64_t RANDOM_SEED = 123456;       
const int LONG_STRING_LENGTH = 1000;       
const int LONG_BYTES_LENGTH = 1024;        

class RandomGenerator {
private:
    mt19937_64 rng;
public:
    RandomGenerator(uint64_t seed) : rng(seed) {}

    uint32_t rand_uint32(uint32_t max = UINT32_MAX) {
        uniform_int_distribution<uint32_t> dist(0, max);
        return dist(rng);
    }

    uint64_t rand_uint64(uint64_t max = UINT64_MAX) {
        uniform_int_distribution<uint64_t> dist(0, max);
        return dist(rng);
    }

    bool rand_bool() {
        return rand_uint32(1) == 1;
    }

    string rand_string(size_t length) {
        string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        string res;
        res.reserve(length);
        for (size_t i = 0; i < length; ++i) {
            res += chars[rand_uint32(chars.size() - 1)];
        }
        return res;
    }

    string rand_bytes(size_t length) {
        string res;
        res.resize(length);
        for (size_t i = 0; i < length; ++i) {
            res[i] = static_cast<char>(rand_uint32(255)); 
        }
        return res;
    }

    int rand_count(int min, int max) {
        if (min > max) swap(min, max);
        return min + rand_uint32(max - min);
    }
};

com::example::FSource generateFSource(RandomGenerator& rng) {
    com::example::FSource msg;
    msg.set_a(rng.rand_uint32());
    msg.set_b(rng.rand_uint64());
    return msg;
}

com::example::SInfo generateSInfo(RandomGenerator& rng) {
   com::example::SInfo msg;
    msg.set_a(rng.rand_uint32());
    msg.set_b(rng.rand_uint32());
    msg.set_c(rng.rand_uint64());
    msg.set_d(rng.rand_string(LONG_STRING_LENGTH));  
    msg.set_e(rng.rand_uint64());
    msg.set_f(rng.rand_string(LONG_STRING_LENGTH));  
    return msg;
}

com::example::TStatus generateTStatus(RandomGenerator& rng) {
    com::example::TStatus msg;
    msg.set_a(rng.rand_uint32());
    msg.set_b(rng.rand_uint32());
    return msg;
}

com::example::LId generateLId(RandomGenerator& rng) {
    com::example::LId msg;
    msg.set_a(rng.rand_uint64());
    msg.set_b(rng.rand_uint64());
    msg.set_c(rng.rand_uint64());
    msg.set_d(rng.rand_uint32());
    msg.set_e(rng.rand_uint64());
    return msg;
}

com::example::TInfo generateTInfo(RandomGenerator& rng) {
    com::example::TInfo msg;
    msg.set_a(rng.rand_uint32());
    msg.set_b(rng.rand_bytes(LONG_BYTES_LENGTH));  
    msg.set_c(rng.rand_bytes(LONG_BYTES_LENGTH));
    msg.set_f(rng.rand_uint64());
    msg.set_g(rng.rand_uint32());
    msg.set_h(rng.rand_bytes(LONG_BYTES_LENGTH));
    msg.set_i(rng.rand_bytes(LONG_BYTES_LENGTH));
    msg.set_k(rng.rand_uint32());
    msg.set_l(rng.rand_bool());
    *msg.mutable_m() = generateTStatus(rng);
    *msg.mutable_n() = generateSInfo(rng);
    *msg.mutable_o() = generateFSource(rng);

    int bytes_count = rng.rand_count(1, 5);
    for (int i = 0; i < bytes_count; ++i) {
        msg.add_d(rng.rand_bytes(LONG_BYTES_LENGTH));
    }

    int lid_count = rng.rand_count(1, 3);
    for (int i = 0; i < lid_count; ++i) {
        *msg.add_j() = generateLId(rng);
    }

    return msg;
}

com::example::TList generateTList(RandomGenerator& rng) {
    com::example::TList msg;
    // TInfo数量：随机2-6个
    int tinfo_count = rng.rand_count(2, 6);
    for (int i = 0; i < tinfo_count; ++i) {
        *msg.add_items() = generateTInfo(rng);
    }
    return msg;
}

com::example::Info generateInfo(RandomGenerator& rng) {
    com::example::Info msg;
    msg.set_a(rng.rand_uint64());
    msg.set_b(rng.rand_uint64());
    msg.set_c(rng.rand_uint64());
    msg.set_d(rng.rand_uint32());
    msg.set_e(rng.rand_uint32());
    msg.set_f(rng.rand_uint32());
    msg.set_g(rng.rand_uint64());
    msg.set_h(rng.rand_uint32());
    *msg.mutable_i() = generateTInfo(rng);
    msg.set_j(rng.rand_uint64());
    *msg.mutable_k() = generateTList(rng);
    msg.set_l(rng.rand_uint64());
    msg.set_m(rng.rand_uint32());
    msg.set_n(rng.rand_uint32());
    msg.set_o(rng.rand_uint64());
    return msg;
}

com::example::InfoList generateInfoList(int size, RandomGenerator& rng) {
    com::example::InfoList msg;
    for (int i = 0; i < size; ++i) {
        *msg.add_a() = generateInfo(rng);
    }
    return msg;
}

com::example::Resp generateResp(int infoListSize, RandomGenerator& rng) {
    com::example::Resp msg;
    msg.set_a(static_cast<int32_t>(rng.rand_uint32()));  
    msg.set_b(static_cast<int32_t>(rng.rand_uint32()));
    msg.set_c(rng.rand_uint64());
    *msg.mutable_d() = generateInfoList(infoListSize, rng);
    return msg;
}


static napi_value GetDataByLength(napi_env env, napi_callback_info info) {
    size_t argc = 2;
    napi_value args[2] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);

    napi_valuetype type;
    napi_typeof(env, args[0], &type);
    if (type != napi_number) {
        napi_throw_error(env, nullptr, "param must be number");
    }
    int32_t count;
    napi_status status = napi_get_value_int32(env, args[0], &count);
    if (status != napi_ok) {
        return nullptr;
    }

    int32_t seed;
    napi_status seed_status = napi_get_value_int32(env, args[1], &seed);
    if (seed_status != napi_ok) {
        return nullptr;
    }
    RandomGenerator rng(seed);
     com::example::Resp resp = generateResp(count, rng);
     size_t size = resp.ByteSizeLong();
     void *arr_buf_ptr = nullptr;
     napi_value array_buffer = nullptr;
     napi_create_arraybuffer(env, size, &arr_buf_ptr, &array_buffer);
    
     if (!resp.SerializeToArray(static_cast<char *>(arr_buf_ptr), size)) {
        throw std::runtime_error("Failed to serialize data set");
     }
    
     return array_buffer;
}

EXTERN_C_START
static napi_value Init(napi_env env, napi_value exports)
{
    napi_property_descriptor desc[] = {
        { "getDataByLength", nullptr, GetDataByLength, nullptr, nullptr, nullptr, napi_default, nullptr }
    };
    napi_define_properties(env, exports, sizeof(desc) / sizeof(desc[0]), desc);
    return exports;
}
EXTERN_C_END

static napi_module demoModule = {
    .nm_version = 1,
    .nm_flags = 0,
    .nm_filename = nullptr,
    .nm_register_func = Init,
    .nm_modname = "turbotransprotobufmemorytest",
    .nm_priv = ((void*)0),
    .reserved = { 0 },
};

extern "C" __attribute__((constructor)) void RegisterTurboTransProtobufMemoryTestModule(void)
{
    napi_module_register(&demoModule);
}

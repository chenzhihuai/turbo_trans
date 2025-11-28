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

#include <iostream>
#include <random>
#include <string>

#include "bigdata.pb.h"
#include "napi/native_api.h"

using namespace std;

const uint64_t RANDOM_SEED = 123456;
const int LONG_STRING_LENGTH = 1000;
const int LONG_BYTES_LENGTH = 1024;
const int NUM_1 = 1;
const int NUM_2 = 2;
const int NUM_3 = 3;
const int NUM_5 = 5;
const int NUM_6 = 6;
const int NUM_255 = 255;

class RandomGenerator {


public:
    RandomGenerator(uint64_t seed) : rng(seed) {}

    uint32_t randUint32(uint32_t max = UINT32_MAX)
    {
        uniform_int_distribution<uint32_t> dist(0, max);
        return dist(rng);
    }

    uint64_t randUint64(uint64_t max = UINT64_MAX)
    {
        uniform_int_distribution<uint64_t> dist(0, max);
        return dist(rng);
    }

    bool randBool() { return randUint32(1) == 1; }

    string rand_string(size_t length)
    {
        string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        string res;
        res.reserve(length);
        for (size_t i = 0; i < length; ++i) {
            res += chars[randUint32(chars.size() - 1)];
        }
        return res;
    }

    string randBytes(size_t length)
    {
        string res;
        res.resize(length);
        for (size_t i = 0; i < length; ++i) {
            res[i] = static_cast<char>(randUint32(NUM_255));
        }
        return res;
    }

    int randCount(int min, int max)
    {
        if (min > max) {
            swap(min, max);
        }
        return min + randUint32(max - min);
    }
private:
    mt19937_64 rng;
};

com::example::FSource GenerateFSource(RandomGenerator& rng)
{
    com::example::FSource msg;
    msg.set_a(rng.randUint32());
    msg.set_b(rng.randUint64());
    return msg;
}

com::example::SInfo GenerateSInfo(RandomGenerator& rng)
{
    com::example::SInfo msg;
    msg.set_a(rng.randUint32());
    msg.set_b(rng.randUint32());
    msg.set_c(rng.randUint64());
    msg.set_d(rng.rand_string(LONG_STRING_LENGTH));
    msg.set_e(rng.randUint64());
    msg.set_f(rng.rand_string(LONG_STRING_LENGTH));
    return msg;
}

com::example::TStatus GenerateTStatus(RandomGenerator& rng)
{
    com::example::TStatus msg;
    msg.set_a(rng.randUint32());
    msg.set_b(rng.randUint32());
    return msg;
}

com::example::LId GenerateLId(RandomGenerator& rng)
{
    com::example::LId msg;
    msg.set_a(rng.randUint64());
    msg.set_b(rng.randUint64());
    msg.set_c(rng.randUint64());
    msg.set_d(rng.randUint32());
    msg.set_e(rng.randUint64());
    return msg;
}

com::example::TInfo GenerateTInfo(RandomGenerator& rng)
{
    com::example::TInfo msg;
    msg.set_a(rng.randUint32());
    msg.set_b(rng.randBytes(LONG_BYTES_LENGTH));
    msg.set_c(rng.randBytes(LONG_BYTES_LENGTH));
    msg.set_f(rng.randUint64());
    msg.set_g(rng.randUint32());
    msg.set_h(rng.randBytes(LONG_BYTES_LENGTH));
    msg.set_i(rng.randBytes(LONG_BYTES_LENGTH));
    msg.set_k(rng.randUint32());
    msg.set_l(rng.randBool());
    *msg.mutable_m() = GenerateTStatus(rng);
    *msg.mutable_n() = GenerateSInfo(rng);
    *msg.mutable_o() = GenerateFSource(rng);

    int bytes_count = rng.randCount(NUM_1, NUM_5);
    for (int i = 0; i < bytes_count; ++i) {
        msg.add_d(rng.randBytes(LONG_BYTES_LENGTH));
    }

    int lid_count = rng.randCount(NUM_1, NUM_3);
    for (int i = 0; i < lid_count; ++i) {
        *msg.add_j() = GenerateLId(rng);
    }

    return msg;
}

com::example::TList GenerateTList(RandomGenerator& rng)
{
    com::example::TList msg;
    // TInfo数量：随机2-6个
    int tinfoCount = rng.randCount(NUM_2, NUM_6);
    for (int i = 0; i < tinfoCount; ++i) {
        *msg.add_items() = GenerateTInfo(rng);
    }
    return msg;
}

com::example::Info GenerateInfo(RandomGenerator& rng)
{
    com::example::Info msg;
    msg.set_a(rng.randUint64());
    msg.set_b(rng.randUint64());
    msg.set_c(rng.randUint64());
    msg.set_d(rng.randUint32());
    msg.set_e(rng.randUint32());
    msg.set_f(rng.randUint32());
    msg.set_g(rng.randUint64());
    msg.set_h(rng.randUint32());
    *msg.mutable_i() = GenerateTInfo(rng);
    msg.set_j(rng.randUint64());
    *msg.mutable_k() = GenerateTList(rng);
    msg.set_l(rng.randUint64());
    msg.set_m(rng.randUint32());
    msg.set_n(rng.randUint32());
    msg.set_o(rng.randUint64());
    return msg;
}

com::example::InfoList GenerateInfoList(int size, RandomGenerator& rng)
{
    com::example::InfoList msg;
    for (int i = 0; i < size; ++i) {
        *msg.add_a() = GenerateInfo(rng);
    }
    return msg;
}

com::example::Resp GenerateResp(int infoListSize, RandomGenerator& rng)
{
    com::example::Resp msg;
    msg.set_a(static_cast<int32_t>(rng.randUint32()));
    msg.set_b(static_cast<int32_t>(rng.randUint32()));
    msg.set_c(rng.randUint64());
    *msg.mutable_d() = GenerateInfoList(infoListSize, rng);
    return msg;
}

static napi_value GetDataByLength(napi_env env, napi_callback_info info)
{
    size_t argc = 2;
    napi_value args[NUM_2] = {};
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
    com::example::Resp resp = GenerateResp(count, rng);
    size_t size = resp.ByteSizeLong();
    void* arrBufPtr = nullptr;
    napi_value arrayBuffer = nullptr;
    napi_create_arraybuffer(env, size, &arrBufPtr, &arrayBuffer);

    if (!resp.SerializeToArray(static_cast<char*>(arrBufPtr), size)) {
        throw std::runtime_error("Failed to serialize data set");
    }

    return arrayBuffer;
}

EXTERN_C_START
static napi_value Init(napi_env env, napi_value exports)
{
    napi_property_descriptor desc[] = {
        {"getDataByLength", nullptr, GetDataByLength, nullptr, nullptr, nullptr, napi_default, nullptr}};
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
    .reserved = {0},
};

extern "C" __attribute__((constructor)) void RegisterTurboTransProtobufMemoryTestModule(void)
{
    napi_module_register(&demoModule);
}

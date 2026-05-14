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

#include <ctime>
#include <iomanip>
#include <iostream>
#include <random>
#include <string>

#include "addressbook.pb.h"
#include "logger.h"
#include "napi/native_api.h"
#include "protobuf_cpp.h"

std::string GenerateRandomString(
    std::mt19937 &rng, int minLen, int maxLen,
    const std::string &charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789")
{
    if (minLen > maxLen) {
        minLen = maxLen;
    }
    std::uniform_int_distribution<> lenDist(minLen, maxLen);
    int len = lenDist(rng);

    std::string result;
    std::uniform_int_distribution<> charDist(NUM_0, charset.size() - NUM_1);
    for (int i = NUM_0; i < len; ++i) {
        result += charset[charDist(rng)];
    }
    return result;
}

std::string GenerateRandomTime(std::mt19937 &rng)
{
    const int yearStart = 2020;
    const int yearEnd = 2030;
    const int monthStart = 1;
    const int monthEnd = 12;
    const int datStart = 1;
    const int dayEnd = 28;
    const int hourStart = 0;
    const int hourEnd = 23;
    const int minSecStart = 0;
    const int minSecEnd = 59;
    std::uniform_int_distribution<> yearDist(yearStart, yearEnd);
    std::uniform_int_distribution<> monthDist(monthStart, monthEnd);
    std::uniform_int_distribution<> dayDist(datStart, dayEnd);
    std::uniform_int_distribution<> hourDist(hourStart, hourEnd);
    std::uniform_int_distribution<> minSecDist(minSecStart, minSecEnd);

    int year = yearDist(rng);
    int month = monthDist(rng);
    int day = dayDist(rng);
    int hour = hourDist(rng);
    int minute = minSecDist(rng);
    int second = minSecDist(rng);

    const int tw4 = 4;
    const int tw2 = 2;

    std::stringstream ss;
    ss << std::setfill('0') <<
        std::setw(tw4) << year << "-" <<
        std::setw(tw2) << month << "-" <<
        std::setw(tw2) << day << " " <<
        std::setw(tw2) << hour << ":" <<
        std::setw(tw2) << minute << ":" <<
        std::setw(tw2) << second;
    return ss.str();
}

enum class PhoneType {
    MOBILE,
    LANDLINE
};

std::string GenerateRandomPhone(std::mt19937 &rng)
{
    std::uniform_int_distribution<> typeDist(NUM_0, NUM_1);
    PhoneType phoneType = (typeDist(rng) == 0) ?PhoneType::MOBILE : PhoneType::LANDLINE;
    if (phoneType == PhoneType::MOBILE) {
        std::string prefixes[] = {"13", "14", "15", "16", "17", "18", "19"};
        std::uniform_int_distribution<> prefixDist(NUM_0, NUM_6);
        std::string prefix = prefixes[prefixDist(rng)];
        std::uniform_int_distribution<> digitDist(NUM_0, NUM_9);
        for (int i = NUM_0; i < NUM_9; ++i) {
            prefix += std::to_string(digitDist(rng));
        }
        return prefix;
    } else {
        std::uniform_int_distribution<> areaLenDist(NUM_3, NUM_4);
        int areaLen = areaLenDist(rng);
        std::string areaCode;
        std::uniform_int_distribution<> digitDist(NUM_0, NUM_9);
        for (int i = NUM_0; i < areaLen; ++i) {
            areaCode += std::to_string(digitDist(rng));
        }
        std::string number;
        for (int i = NUM_0; i < NUM_8; ++i) {
            number += std::to_string(digitDist(rng));
        }
        return areaCode + "-" + number;
    }
}

tutorial::Person GenerateRandomPerson(std::mt19937 &rng, int historyCallCount, int phoneCount)
{
    tutorial::Person person;

    person.set_name(GenerateRandomString(rng, NUM_3, NUM_10));

    const int min = 1000;
    const int max = 9999;
    std::uniform_int_distribution<> id_dist(min, max);
    person.set_id(id_dist(rng));

    std::string domainSuffixes[] = {"com", "cn", "org", "net", "edu"};
    std::uniform_int_distribution<> suffixDist(NUM_0, NUM_4);
    std::string email = person.name() + "@" + GenerateRandomString(rng, NUM_4, NUM_8) + "." +
        domainSuffixes[suffixDist(rng)];
    person.set_email(email);

    person.set_inserttime(GenerateRandomTime(rng));

    for (int i = NUM_0; i < historyCallCount; ++i) {
        person.add_historycalltime(GenerateRandomTime(rng));
    }

    std::uniform_int_distribution<> phoneTypeDist(NUM_0, NUM_3);
    for (int i = NUM_0; i < phoneCount; ++i) {
        tutorial::Person::PhoneNumber *phone = person.add_phones();
        phone->set_number(GenerateRandomPhone(rng));
        phone->set_type(static_cast<tutorial::Person::PhoneType>(phoneTypeDist(rng)));
    }

    return person;
}

tutorial::AddressBook GenerateRandomAddressBook(uint32_t seed, int personCount, int historyCallCountPerPerson,
    int phoneCountPerPerson)
{
    std::mt19937 rng(seed);

    tutorial::AddressBook addressBook;

    for (int i = NUM_0; i < personCount; ++i) {
        tutorial::Person *person = addressBook.add_people();
        *person = GenerateRandomPerson(rng, historyCallCountPerPerson, phoneCountPerPerson);
    }

    return addressBook;
}


napi_value turbo_trans::protobuf_cpp::GetAddressBookByCount(napi_env env, napi_callback_info info)
{
    size_t argc = NUM_2;
    napi_value args[NUM_2] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);
    int32_t count;
    napi_status status = napi_get_value_int32(env, args[0], &count);
    if (status != napi_ok) {
        LOGE("can not get count");
        return nullptr;
    }

    int32_t seed;
    napi_status seed_status = napi_get_value_int32(env, args[NUM_1], &seed);
    if (seed_status != napi_ok) {
        LOGE("can not get seed");
        return nullptr;
    }

    tutorial::AddressBook address_book = GenerateRandomAddressBook(seed, count, count, count);
    return turbo_trans::protobuf_cpp::EncodeUtil(env, &address_book);
}

napi_value turbo_trans::protobuf_cpp::GetAddressBookDecodeStr(napi_env env, napi_callback_info info)
{
    tutorial::AddressBook address_book;
    return turbo_trans::protobuf_cpp::DecodeUtil(env, info, &address_book);
}

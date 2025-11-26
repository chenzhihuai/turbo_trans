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

std::string generate_random_string(
    std::mt19937 &rng, int min_len, int max_len,
    const std::string &charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789")
{
    if (min_len > max_len) min_len = max_len;
    std::uniform_int_distribution<> len_dist(min_len, max_len);
    int len = len_dist(rng);

    std::string result;
    std::uniform_int_distribution<> char_dist(0, charset.size() - 1);
    for (int i = 0; i < len; ++i) {
        result += charset[char_dist(rng)];
    }
    return result;
}

std::string generate_random_time(std::mt19937 &rng)
{
    std::uniform_int_distribution<> year_dist(2020, 2030);
    std::uniform_int_distribution<> month_dist(1, 12);
    std::uniform_int_distribution<> day_dist(1, 28);
    std::uniform_int_distribution<> hour_dist(0, 23);
    std::uniform_int_distribution<> min_sec_dist(0, 59);

    int year = year_dist(rng);
    int month = month_dist(rng);
    int day = day_dist(rng);
    int hour = hour_dist(rng);
    int minute = min_sec_dist(rng);
    int second = min_sec_dist(rng);

    std::stringstream ss;
    ss << std::setfill('0') << std::setw(4) << year << "-" << std::setw(2) << month << "-" << std::setw(2) << day << " "
       << std::setw(2) << hour << ":" << std::setw(2) << minute << ":" << std::setw(2) << second;
    return ss.str();
}

std::string generate_random_phone(std::mt19937 &rng)
{
    std::uniform_int_distribution<> type_dist(0, 1);
    if (type_dist(rng) == 0) {
        std::string prefixes[] = {"13", "14", "15", "16", "17", "18", "19"};
        std::uniform_int_distribution<> prefix_dist(0, 6);
        std::string prefix = prefixes[prefix_dist(rng)];
        std::uniform_int_distribution<> digit_dist(0, 9);
        for (int i = 0; i < 9; ++i) {
            prefix += std::to_string(digit_dist(rng));
        }
        return prefix;
    } else {
        std::uniform_int_distribution<> area_len_dist(3, 4);
        int area_len = area_len_dist(rng);
        std::string area_code;
        std::uniform_int_distribution<> digit_dist(0, 9);
        for (int i = 0; i < area_len; ++i) {
            area_code += std::to_string(digit_dist(rng));
        }
        std::string number;
        for (int i = 0; i < 8; ++i) {
            number += std::to_string(digit_dist(rng));
        }
        return area_code + "-" + number;
    }
}

tutorial::Person generate_random_person(std::mt19937 &rng, int history_call_count, int phone_count)
{
    tutorial::Person person;

    person.set_name(generate_random_string(rng, 3, 10));

    std::uniform_int_distribution<> id_dist(1000, 9999);
    person.set_id(id_dist(rng));

    std::string domain_suffixes[] = {"com", "cn", "org", "net", "edu"};
    std::uniform_int_distribution<> suffix_dist(0, 4);
    std::string email =
        person.name() + "@" + generate_random_string(rng, 4, 8) + "." + domain_suffixes[suffix_dist(rng)];
    person.set_email(email);

    person.set_inserttime(generate_random_time(rng));

    for (int i = 0; i < history_call_count; ++i) {
        person.add_historycalltime(generate_random_time(rng));
    }

    std::uniform_int_distribution<> phone_type_dist(0, 3);
    for (int i = 0; i < phone_count; ++i) {
        tutorial::Person::PhoneNumber *phone = person.add_phones();
        phone->set_number(generate_random_phone(rng));
        phone->set_type(static_cast<tutorial::Person::PhoneType>(phone_type_dist(rng)));
    }

    return person;
}

tutorial::AddressBook generate_random_address_book(uint32_t seed, int person_count, int history_call_count_per_person,
                                                   int phone_count_per_person)
{
    std::mt19937 rng(seed);

    tutorial::AddressBook address_book;

    for (int i = 0; i < person_count; ++i) {
        tutorial::Person *person = address_book.add_people();
        *person = generate_random_person(rng, history_call_count_per_person, phone_count_per_person);
    }

    return address_book;
}

void print_address_book(const tutorial::AddressBook &address_book)
{
    std::cout << "AddressBook contains " << address_book.people_size() << " people:\n";
    for (int i = 0; i < address_book.people_size(); ++i) {
        const tutorial::Person &person = address_book.people(i);
        std::cout << "\nPerson " << i + 1 << ":\n";
        std::cout << "  Name: " << person.name() << "\n";
        std::cout << "  ID: " << person.id() << "\n";
        std::cout << "  Email: " << person.email() << "\n";
        std::cout << "  InsertTime: " << person.inserttime() << "\n";

        std::cout << "  HistoryCallTime (" << person.historycalltime_size() << "):\n";
        for (int j = 0; j < person.historycalltime_size(); ++j) {
            std::cout << "    - " << person.historycalltime(j) << "\n";
        }

        std::cout << "  Phones (" << person.phones_size() << "):\n";
        for (int j = 0; j < person.phones_size(); ++j) {
            const tutorial::Person::PhoneNumber &phone = person.phones(j);
            std::string phone_type_str;
            switch (phone.type()) {
                case tutorial::Person::PHONE_TYPE_UNSPECIFIED:
                    phone_type_str = "Unspecified";
                    break;
                case tutorial::Person::PHONE_TYPE_MOBILE:
                    phone_type_str = "Mobile";
                    break;
                case tutorial::Person::PHONE_TYPE_HOME:
                    phone_type_str = "Home";
                    break;
                case tutorial::Person::PHONE_TYPE_WORK:
                    phone_type_str = "Work";
                    break;
                default:
                    phone_type_str = "Unknown";
            }
            std::cout << "    - Number: " << phone.number() << " (Type: " << phone_type_str << ")\n";
        }
    }
}

napi_value turbo_trans::protobuf_cpp::GetAddressBookByCount(napi_env env, napi_callback_info info)
{
    size_t argc = 2;
    napi_value args[2] = {};
    napi_get_cb_info(env, info, &argc, args, nullptr, nullptr);
    int32_t count;
    napi_status status = napi_get_value_int32(env, args[0], &count);
    if (status != napi_ok) {
        LOGE("can not get count");
        return nullptr;
    }

    int32_t seed;
    napi_status seed_status = napi_get_value_int32(env, args[1], &seed);
    if (seed_status != napi_ok) {
        LOGE("can not get seed");
        return nullptr;
    }

    tutorial::AddressBook address_book = generate_random_address_book(seed, count, count, count);
    return turbo_trans::protobuf_cpp::EncodeUtil(env, &address_book);
}

napi_value turbo_trans::protobuf_cpp::GetAddressBookDecodeStr(napi_env env, napi_callback_info info)
{
    tutorial::AddressBook address_book;
    return turbo_trans::protobuf_cpp::DecodeUtil(env, info, &address_book);
}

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
#include <fstream>
#include <string>
#include "order_data.pb.h"

using namespace com::hadss;
using namespace std;

constexpr const char* USER_ID = "USR2025000001";
constexpr const char* USER_NAME = "张三";
constexpr const char* USER_PHONE = "13800138000";

constexpr const char* PRODUCT_PHONE_ID = "PROD2025000001";
constexpr const char* PRODUCT_PHONE_NAME = "智能手机";
constexpr const int64_t PRODUCT_PHONE_PRICE = 499900L;
constexpr const int32_t QUANTITY_ONE = 1;
constexpr const int64_t TOTAL_PHONE_PRICE = PRODUCT_PHONE_PRICE * QUANTITY_ONE;

constexpr const char* PRODUCT_EARPHONE_ID = "PROD2025000002";
constexpr const char* PRODUCT_EARPHONE_NAME = "无线耳机";
constexpr const int64_t PRODUCT_EARPHONE_PRICE = 79900L;
constexpr const int64_t TOTAL_EARPHONE_PRICE = PRODUCT_EARPHONE_PRICE * QUANTITY_ONE;

constexpr const char* ORDER_ID = "ORD20251129000001";
constexpr const int64_t ORDER_TOTAL_AMOUNT = TOTAL_PHONE_PRICE + TOTAL_EARPHONE_PRICE;
constexpr const char* CREATE_TIME = "2025-11-29 10:00:00";
constexpr const char* DEFAULT_OUTPUT_FILE = "OrderData_cpp.bin";

User BuildUser() 
{
    User user;
    user.set_user_id(USER_ID);
    user.set_username(USER_NAME);
    user.set_phone(USER_PHONE);
    return user;
}

Product BuildPhoneProduct() 
{
    Product product;
    product.set_product_id(PRODUCT_PHONE_ID);
    product.set_product_name(PRODUCT_PHONE_NAME);
    product.set_unit_price(PRODUCT_PHONE_PRICE);
    return product;
}

Product BuildEarphoneProduct() 
{
    Product product;
    product.set_product_id(PRODUCT_EARPHONE_ID);
    product.set_product_name(PRODUCT_EARPHONE_NAME);
    product.set_unit_price(PRODUCT_EARPHONE_PRICE);
    return product;
}

OrderItem BuildPhoneOrderItem() 
{
    OrderItem item;
    *item.mutable_product() = BuildPhoneProduct();
    item.set_quantity(QUANTITY_ONE);
    item.set_total_price(TOTAL_PHONE_PRICE);
    return item;
}

OrderItem BuildEarphoneOrderItem() 
{
    OrderItem item;
    *item.mutable_product() = BuildEarphoneProduct();
    item.set_quantity(QUANTITY_ONE);
    item.set_total_price(TOTAL_EARPHONE_PRICE);
    return item;
}

Order BuildOrder() 
{
    Order order;
    order.set_order_id(ORDER_ID);
    *order.mutable_user() = BuildUser();
    *order.add_items() = BuildPhoneOrderItem();
    *order.add_items() = BuildEarphoneOrderItem();
    order.set_pay_method(PayMethod::PAY_METHOD_ALIPAY);
    order.set_status(OrderStatus::ORDER_STATUS_COMPLETED);
    order.set_total_amount(ORDER_TOTAL_AMOUNT);
    order.set_create_time(CREATE_TIME);
    return order;
}

OrderQueryResponse BuildQueryResponse() 
{
    OrderQueryResponse response;
    *response.add_orders() = BuildOrder();
    response.set_total(1L);
    return response;
}

bool SerializeToFile(const string& outputPath) 
{
    OrderQueryResponse response = BuildQueryResponse();
    fstream outputFile(outputPath, ios::out | ios::binary | ios::trunc);
    if (!outputFile.is_open()) {
        cerr << "Failed to open file: " << outputPath << endl;
        return false;
    }
    if (!response.SerializeToOstream(&outputFile)) {
        cerr << "Failed to serialize: " << outputPath << endl;
        return false;
    }
    cout << "C++ serialized to: " << outputPath << endl;
    return true;
}

int main() 
{
    GOOGLE_PROTOBUF_VERIFY_VERSION;
    string outputFile = DEFAULT_OUTPUT_FILE;
    if (!SerializeToFile(outputFile)) {
        return 1;
    }
    google::protobuf::ShutdownProtobufLibrary();
    return 0;
}
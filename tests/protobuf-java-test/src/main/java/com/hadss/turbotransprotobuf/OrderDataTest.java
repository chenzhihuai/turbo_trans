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

package com.hadss.turbotransprotobuf;

/**
 * OrderDataTest
 *
 * @Description OrderDataTest
 * @since 2025-11-29
 */
public final class OrderDataTest {
    /**
     * USER_ID
     */
    private static final String USER_ID = "USR2025000001";

    /**
     * USER_NAME
     */
    private static final String USER_NAME = "张三";

    /**
     * USER_PHONE
     */
    private static final String USER_PHONE = "13800138000";

    /**
     * PRODUCT_PHONE_ID
     */
    private static final String PRODUCT_PHONE_ID = "PROD2025000001";

    /**
     * PRODUCT_PHONE_NAME
     */
    private static final String PRODUCT_PHONE_NAME = "智能手机";

    /**
     * PRODUCT_PHONE_PRICE
     */
    private static final long PRODUCT_PHONE_PRICE = 499900L;

    /**
     * QUANTITY_ONE
     */
    private static final int QUANTITY_ONE = 1;

    /**
     * TOTAL_PHONE_PRICE
     */
    private static final long TOTAL_PHONE_PRICE = PRODUCT_PHONE_PRICE * QUANTITY_ONE;

    /**
     * PRODUCT_EARPHONE_ID
     */
    private static final String PRODUCT_EARPHONE_ID = "PROD2025000002";

    /**
     * PRODUCT_EARPHONE_NAME
     */
    private static final String PRODUCT_EARPHONE_NAME = "无线耳机";

    /**
     * PRODUCT_EARPHONE_PRICE
     */
    private static final long PRODUCT_EARPHONE_PRICE = 79900L;

    /**
     * TOTAL_EARPHONE_PRICE
     */
    private static final long TOTAL_EARPHONE_PRICE = PRODUCT_EARPHONE_PRICE * QUANTITY_ONE;

    /**
     * ORDER_ID
     */
    private static final String ORDER_ID = "ORD20251129000001";

    /**
     * ORDER_TOTAL_AMOUNT
     */
    private static final long ORDER_TOTAL_AMOUNT = TOTAL_PHONE_PRICE + TOTAL_EARPHONE_PRICE;

    /**
     * CREATE_TIME
     */
    private static final String CREATE_TIME = "2025-11-29 10:00:00";

    /**
     * DEFAULT_OUTPUT_FILE
     */
    private static final String DEFAULT_OUTPUT_FILE = "simple_biz_java.bin";

    private OrderDataTest() {}

    /**
     * buildUser
     *
     * @return OrderData.User
     */
    public static OrderData.User buildUser() {
        return OrderData.User.newBuilder().setUserId(USER_ID).setUsername(USER_NAME).setPhone(USER_PHONE).build();
    }

    /**
     * buildPhoneProduct
     *
     * @return OrderData.Product
     */
    public static OrderData.Product buildPhoneProduct() {
        return OrderData.Product.newBuilder().setProductId(PRODUCT_PHONE_ID).setProductName(PRODUCT_PHONE_NAME)
            .setUnitPrice(PRODUCT_PHONE_PRICE).build();
    }

    /**
     * buildEarphoneProduct
     *
     * @return OrderData.Product
     */
    public static OrderData.Product buildEarphoneProduct() {
        return OrderData.Product.newBuilder().setProductId(PRODUCT_EARPHONE_ID).setProductName(PRODUCT_EARPHONE_NAME)
            .setUnitPrice(PRODUCT_EARPHONE_PRICE).build();
    }

    /**
     * buildPhoneOrderItem
     *
     * @return OrderData.OrderItem
     */
    public static OrderData.OrderItem buildPhoneOrderItem() {
        return OrderData.OrderItem.newBuilder().setProduct(buildPhoneProduct()).setQuantity(QUANTITY_ONE)
            .setTotalPrice(TOTAL_PHONE_PRICE).build();
    }

    /**
     * buildEarphoneOrderItem
     *
     * @return OrderData.OrderItem
     */
    public static OrderData.OrderItem buildEarphoneOrderItem() {
        return OrderData.OrderItem.newBuilder().setProduct(buildEarphoneProduct()).setQuantity(QUANTITY_ONE)
            .setTotalPrice(TOTAL_EARPHONE_PRICE).build();
    }

    /**
     * buildOrder
     *
     * @return OrderData.Order
     */
    public static OrderData.Order buildOrder() {
        return OrderData.Order.newBuilder().setOrderId(ORDER_ID).setUser(buildUser()).addItems(buildPhoneOrderItem())
            .addItems(buildEarphoneOrderItem()).setPayMethod(OrderData.PayMethod.PAY_METHOD_ALIPAY)
            .setStatus(OrderData.OrderStatus.ORDER_STATUS_COMPLETED).setTotalAmount(ORDER_TOTAL_AMOUNT)
            .setCreateTime(CREATE_TIME).build();
    }

    /**
     * buildQueryResponse
     *
     * @return OrderData.OrderQueryResponse
     */
    public static OrderData.OrderQueryResponse buildQueryResponse() {
        return OrderData.OrderQueryResponse.newBuilder().addOrders(buildOrder()).setTotal(1L).build();
    }

    /**
     * serializeProtobuf
     *
     * @return byte[]
     */
    public static byte[] serializeProtobuf() {
        OrderData.OrderQueryResponse response = buildQueryResponse();
        return response.toByteArray();
    }
}
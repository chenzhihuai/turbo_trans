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

import { HMRouter } from '@hadss/hmrouter';
import { TJSON } from '@hadss/turbo-trans-json';
import {
  Address,
  BaseContainerStyles,
  CaseDescriptor,
  CodePreviewer,
  LogContainer,
  NavBar,
  PageRouteConstants,
  Product,
  ProductStatus,
  UserStatus
} from 'common';
import { CrossModuleUser } from 'sampleentry/ets/model/CrossModule/CrossModuleUser';
import { OrderStatus, OrderWithProduct } from 'sampleentry/ets/model/CrossModule/OrderWithProduct';

@HMRouter({ pageUrl: PageRouteConstants.CROSS_MODULE_PAGE })
@Component
export default struct CrossModuleSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '跨模块序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  private buildLogString(): void {
    // ========== 1. 测试Common模块中的Product类（带@Serializable装饰器） ==========
    const product = new Product();
    product.id = 1001;
    product.createTime = '2025-01-01 10:00:00';
    product.updateTime = '2025-01-02 15:30:00';
    product.name = '智能手机';
    product.description = '高性能旗舰手机';
    product.price = 4999.99;
    product.stock = 100;
    product.status = ProductStatus.ACTIVE;
    product.tags = ['电子产品', '热销', '新品'];
    product.isPublished = true;

    // 序列化Product
    const productEncoded = TJSON.toString(product, Product);
    // 反序列化Product
    const productDecoded = TJSON.fromString<Product>(productEncoded, Product);

    // ========== 2. 测试SampleEntry模块中的CrossModuleUser类 ==========
    const user = new CrossModuleUser();
    user.id = 2001;
    user.createTime = '2025-01-01 08:00:00';
    user.updateTime = '2025-01-03 12:00:00';
    user.username = '张三';
    user.email = 'zhangsan@example.com';
    user.age = 28;
    user.status = UserStatus.ACTIVE;

    // 设置嵌套的Address对象
    const address = new Address();
    address.province = '广东省';
    address.city = '深圳市';
    address.district = '南山区';
    address.street = '科技园路100号';
    address.zipCode = '518000';
    user.address = address;

    // 设置Address数组
    const workAddress = new Address();
    workAddress.province = '广东省';
    workAddress.city = '深圳市';
    workAddress.district = '福田区';
    workAddress.street = '华强北路200号';
    workAddress.zipCode = '518001';
    user.addressList = [address, workAddress];

    // 序列化CrossModuleUser
    const userEncoded = TJSON.toString(user, CrossModuleUser);
    // 反序列化CrossModuleUser
    const userDecoded = TJSON.fromString<CrossModuleUser>(userEncoded, CrossModuleUser);

    // ========== 3. 测试OrderWithProduct类（属性为跨模块@Serializable类） ==========
    const order = new OrderWithProduct();
    order.orderId = 'ORD-2025-001';
    order.orderTime = '2025-01-05 14:30:00';
    order.totalAmount = 5999.98;
    order.status = OrderStatus.PAID;
    order.quantity = 2;
    order.remark = '尽快发货';

    // 设置单个跨模块@Serializable类属性
    const orderProduct = new Product();
    orderProduct.id = 3001;
    orderProduct.name = '无线耳机';
    orderProduct.price = 299.99;
    orderProduct.status = ProductStatus.ACTIVE;
    order.product = orderProduct;

    // 设置跨模块@Serializable类数组属性
    const product2 = new Product();
    product2.id = 3002;
    product2.name = '手机壳';
    product2.price = 49.99;
    product2.status = ProductStatus.ACTIVE;
    order.productList = [orderProduct, product2];

    // 序列化OrderWithProduct
    const orderEncoded = TJSON.toString(order, OrderWithProduct);
    // 反序列化OrderWithProduct
    const orderDecoded = TJSON.fromString<OrderWithProduct>(orderEncoded, OrderWithProduct);

    // ========== 构建日志输出 ==========
    this.logString =
      `===== Product (Common模块 @Serializable) =====\n` +
        `序列化:\n${productEncoded}\n\n` +
        `反序列化验证:\n` +
        `  名称: ${productDecoded.name}\n` +
        `  价格: ${productDecoded.price}\n` +
        `  状态: ${productDecoded.status}\n` +
        `  标签: ${productDecoded.tags.join(', ')}\n` +
        `  继承属性ID: ${productDecoded.id}\n\n` +
        `===== CrossModuleUser (跨模块引用) =====\n` +
        `序列化:\n${userEncoded}\n\n` +
        `反序列化验证:\n` +
        `  用户名: ${userDecoded.username}\n` +
        `  邮箱: ${userDecoded.email}\n` +
        `  状态(枚举): ${userDecoded.status}\n` +
        `  地址: ${userDecoded.address.province}${userDecoded.address.city}\n` +
        `  地址列表数量: ${userDecoded.addressList.length}\n\n` +
        `===== OrderWithProduct (引用跨模块@Serializable类) =====\n` +
        `序列化:\n${orderEncoded}\n\n` +
        `反序列化验证:\n` +
        `  订单号: ${orderDecoded.orderId}\n` +
        `  订单状态: ${orderDecoded.status}\n` +
        `  商品名称: ${orderDecoded.product.name}\n` +
        `  商品价格: ${orderDecoded.product.price}\n` +
        `  商品列表数量: ${orderDecoded.productList.length}\n` +
        `  商品列表[0]: ${orderDecoded.productList[0].name}\n` +
        `  商品列表[1]: ${orderDecoded.productList[1].name}`;
  }

  build() {
    Flex({
      direction: FlexDirection.Column,
      justifyContent: FlexAlign.Start,
      alignItems: ItemAlign.Stretch,
    }) {
      NavBar({ title: this.title });
      CaseDescriptor({
        desc: '演示跨模块类型的序列化与反序列化，包括：\n' +
          '1. Common模块中使用@Serializable的Product类\n' +
          '2. 跨模块继承(BaseEntity)、枚举(UserStatus/ProductStatus)\n' +
          '3. 跨模块嵌套类型(Address)和数组\n' +
          '4. 属性为跨模块@Serializable类(OrderWithProduct引用Product)'
      });
      Scroll() {
        Column() {
          CodePreviewer({
            title: $r('app.string.object_structure'),
            code: this.buildMyCode()
          });
          LogContainer({ logString: this.logString });
        };
      }
      .layoutWeight(1)
      .edgeEffect(EdgeEffect.Spring);
    }
    .attributeModifier(this.baseContainerStyles);
  }

  private buildMyCode(): string {
    return '// Common模块 - Product类 (@Serializable)\n' +
      '@Serializable()\n' +
      'class Product extends BaseEntity {\n' +
      '    name: string\n' +
      '    price: number\n' +
      '    status: ProductStatus\n' +
      '}\n\n' +
      '// SampleEntry模块 - OrderWithProduct类\n' +
      '// 属性引用跨模块@Serializable类\n' +
      '@Serializable()\n' +
      'class OrderWithProduct {\n' +
      '    orderId: string\n' +
      '    status: OrderStatus\n' +
      '    product: Product       // 跨模块@Serializable类\n' +
      '    productList: Product[] // 跨模块@Serializable类数组\n' +
      '}';
  }
}
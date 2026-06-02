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

/**
 * 装饰器常量定义
 */
export class DecoratorConstants {
  // TurboTrans 核心包名
  static readonly TURBO_TRANS_CORE_PACKAGE = '@hadss/turbo-trans-core';

  // TSerialization装饰器
  static readonly SERIALIZABLE = 'Serializable';
  static readonly SERIAL_NAME = 'SerialName';
  static readonly REQUIRED = 'Required';
  static readonly TRANSIENT = 'Transient';
  static readonly PLAIN_VALUE = 'PlainValue';

  // 系统提供的装饰器
  static readonly SENDABLE = 'Sendable';

  static readonly SERIAL_DECORATORS = [
    this.SERIALIZABLE,
    this.SERIAL_NAME,
    this.REQUIRED,
    this.TRANSIENT,
    this.PLAIN_VALUE
  ];
}
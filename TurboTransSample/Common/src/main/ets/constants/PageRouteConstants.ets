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

export class PageRouteConstants {
  // ========== 主页面路由 ==========
  static readonly MAIN_PAGE: string = 'MainPage';
  // ========== 基本场景序列化路由 ==========
  static readonly BASIC_TYPE_PAGE: string = 'basicTypePage';
  static readonly USE_ANNOTATION_PAGE: string = 'useAnnotationPage';
  static readonly ENTITY_CLASS_PAGE: string = 'entityClassPage';
  static readonly NESTED_TYPE_PAGE: string = 'nestedTypePage';
  static readonly ARRAY_MAP_SET_TYPE_PAGE: string = 'arrayMapSetTypePage';
  static readonly GENERICS_PAGE: string = 'genericsPage';
  static readonly POLYMORPHIC_PAGE: string = 'polymorphicPage';
  static readonly UNION_TYPE_PAGE: string = 'unionTypePage';
  // ========== 高阶用法路由 ==========
  static readonly WITH_SENDABLE_PAGE: string = 'withSendablePage';
  static readonly COOPERATE_WITH_STATE_VARIABLE_V2_PAGE: string = 'cooperateWithStateVariableV2Page';
  static readonly NETWORK_DATA_INTERACTION_PAGE: string = 'networkDataInteractionPage';
  static readonly COMPREHENSIVE_USE_PAGE: string = 'comprehensiveUsePage';
  static readonly CUSTOM_SERIALIZER_PAGE: string = 'customSerializerPage';
  static readonly BIG_JSONFILE_DECODE_PAGE: string = 'bigJsonFileDecodePage';
  static readonly LAZY_LOAD_JSONNODE_PAGE: string = 'lazyLoadJsonnodePage';
  // ========== Protobuf基本类型路由 ==========
  static readonly PROTOBUF_BASIC_TYPE: string = 'protobufBasicType';
  static readonly PROTOBUF_COMPLEX_TYPE: string = 'protobufComplexType';
  static readonly PROTOBUF_SENDABLE: string = 'protobufSendable';
  // ========== Protobuf高阶用法路由 ==========
  static readonly PROTOBUF_CPP: string = 'protobufCpp';
  static readonly PROTOBUF_JS: string = 'protobufJs';
  static readonly PROTOBUF_JAVA: string = 'protobufJava';
  static readonly PERFORMANCE: string = 'protobufPerformance';
}
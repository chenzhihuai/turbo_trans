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
  public static readonly MAIN_PAGE: string = 'MainPage';
  public static readonly MAIN_PAGE_PB: string = 'MainPage_Pb';
  // ========== JSON功能演示页面路由 ==========
  public static readonly PRIMITIVE_TYPE_PAGE: string = 'primitiveTypePage';
  public static readonly ENTITY_CLASS_PAGE: string = 'entityClassPage';
  public static readonly USE_ANNOTATION_PAGE: string = 'useAnnotationPage';
  public static readonly NESTED_TYPE_PAGE: string = 'nestedTypePage';
  public static readonly ARRAY_MAP_SET_TYPE_PAGE: string = 'arrayMapSetTypePage';
  public static readonly GENERICS_PAGE: string = 'genericsPage';
  public static readonly POLYMORPHIC_PAGE: string = 'polymorphicPage';
  public static readonly UNION_TYPE_PAGE: string = 'unionTypePage';
  public static readonly BIG_JSONFILE_DECODE_PAGE: string = 'bigJsonFileDecodePage';
  public static readonly LAZY_LOAD_JSONNODE_PAGE: string = 'lazyLoadJsonnodePage';
  public static readonly ITSENDABLE_PAGE: string = 'itSendablePage';
  public static readonly CROSS_MODULE_PAGE: string = 'crossModulePage';
  public static readonly SELF_REFERENCE_TYPE_PAGE: string = 'selfReferenceTypePage';
  // ========== Protobuf基本类型路由 ==========
  public static readonly PROTOBUF_BASIC_TYPE: string = 'protobufBasicType';
  public static readonly PROTOBUF_COMPLEX_TYPE: string = 'protobufComplexType';
  public static readonly PROTOBUF_SENDABLE: string = 'protobufSendable';
  // ========== Protobuf高阶用法路由 ==========
  public static readonly PROTOBUF_CPP: string = 'protobufCpp';
  public static readonly PROTOBUF_JS: string = 'protobufJs';
  public static readonly PROTOBUF_JAVA: string = 'protobufJava';
}
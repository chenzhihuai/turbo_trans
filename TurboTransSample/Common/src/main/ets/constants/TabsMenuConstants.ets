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

import { MainPageListItem } from '../components/interface/Interface';
import { PageRouteConstants } from '../constants/PageRouteConstants';

export interface TabBarConfig {
  index: number;
  title: ResourceStr;
  iconSelected: Resource;
  iconNormal: Resource;
}

export class TabsMenuConstants {
  public static readonly MAIN_PAGE_TABS: Array<TabBarConfig> = [
    {
      index: 0,
      title: $r('app.string.json_function_demo'),
      iconSelected: $r('sys.symbol.doc_plaintext_fill'),
      iconNormal: $r('sys.symbol.doc_plaintext')
    },
    {
      index: 1,
      title: $r('app.string.protobuf_base'),
      iconSelected: $r('sys.symbol.arrow_right_folder_fill'),
      iconNormal: $r('sys.symbol.arrow_right_folder_circle'),
    }
  ];
  // ========== JSON功能演示 ==========
  public static JSON_FUNCTION_DEMO_PAGE_LIST: MainPageListItem[] = [
    {
      title: $r('app.string.primitive_type_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.PRIMITIVE_TYPE_PAGE }
    },
    {
      title: $r('app.string.entity_class_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.ENTITY_CLASS_PAGE }
    },
    {
      title: $r('app.string.self_reference_type_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.SELF_REFERENCE_TYPE_PAGE }
    },
    {
      title: $r('app.string.use_annotation_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.USE_ANNOTATION_PAGE }
    },
    {
      title: $r('app.string.nested_type_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.NESTED_TYPE_PAGE }
    },
    {
      title: $r('app.string.array_map_set_type_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.ARRAY_MAP_SET_TYPE_PAGE }
    },
    {
      title: $r('app.string.generics_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.GENERICS_PAGE }
    },
    {
      title: $r('app.string.polymorphic_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.POLYMORPHIC_PAGE }
    },
    {
      title: $r('app.string.union_type_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.UNION_TYPE_PAGE }
    },
    {
      title: $r('app.string.stream_data_decode'),
      pathInfo: { pageUrl: PageRouteConstants.BIG_JSONFILE_DECODE_PAGE }
    },
    {
      title: $r('app.string.lazy_load_JsonNode'),
      pathInfo: { pageUrl: PageRouteConstants.LAZY_LOAD_JSONNODE_PAGE }
    },
    {
      title: $r('app.string.itsendable_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.ITSENDABLE_PAGE }
    },
    {
      title: $r('app.string.cross_module_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.CROSS_MODULE_PAGE }
    }
  ];
  // ========== protobuf基本用法使用 ==========
  public static PROTOBUF_BASE_USE: MainPageListItem[] = [
    {
      title: $r('app.string.protobuf_encode'),
      pathInfo: { pageUrl: PageRouteConstants.PROTOBUF_BASIC_TYPE }
    },
    {
      title: $r('app.string.protobuf_decode'),
      pathInfo: { pageUrl: PageRouteConstants.PROTOBUF_COMPLEX_TYPE }
    },
    {
      title: $r('app.string.protobuf_sendable'),
      pathInfo: { pageUrl: PageRouteConstants.PROTOBUF_SENDABLE }
    },
    {
      title: $r('app.string.protobuf_cpp'),
      pathInfo: { pageUrl: PageRouteConstants.PROTOBUF_CPP }
    },
    {
      title: $r('app.string.protobuf_js'),
      pathInfo: { pageUrl: PageRouteConstants.PROTOBUF_JS }
    },
    {
      title: $r('app.string.protobuf_java'),
      pathInfo: { pageUrl: PageRouteConstants.PROTOBUF_JAVA }
    }
  ];
}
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

// import { MainPageListItem } from 'ui_components';
import { PageRouteConstants } from '../constants/PageRouteConstants';
import { MainPageListItem } from '../components/interface/Interface';


export interface TabBarConfig {
  index: number;
  title: ResourceStr;
  iconSelected: Resource;
  iconNormal: Resource;
}

export class TabsMenuConstants {
  static readonly MAIN_PAGE_TABS: Array<TabBarConfig> = [
    {
      index: 0,
      title: $r('app.string.basic_demo'),
      iconSelected: $r('sys.symbol.doc_plaintext_fill'),
      iconNormal: $r('sys.symbol.doc_plaintext')
    },
    {
      index: 1,
      title: $r('app.string.tab_advanced_demo'),
      iconSelected: $r('sys.symbol.arrow_right_folder_fill'),
      iconNormal: $r('sys.symbol.arrow_right_folder_circle'),
    },
    {
      index: 2,
      title: $r('app.string.protobuf_base'),
      iconSelected: $r('sys.symbol.arrow_right_folder_fill'),
      iconNormal: $r('sys.symbol.arrow_right_folder_circle'),
    },
    {
      index: 3,
      title: $r('app.string.protobuf_third'),
      iconSelected: $r('sys.symbol.arrow_right_folder_fill'),
      iconNormal: $r('sys.symbol.arrow_right_folder_circle'),
    }
  ];
  // ========== 基础使用 ==========
  static SERIALIZATION_PAGE_LIST: MainPageListItem[] = [
    {
      title: $r('app.string.basic_type_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.BASIC_TYPE_PAGE }
    },
    {
      title: $r('app.string.use_annotation_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.USE_ANNOTATION_PAGE }
    },
    {
      title: $r('app.string.entity_class_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.ENTITY_CLASS_PAGE }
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
    }
  ];
  // ========== 高阶使用 ==========
  static HIGH_LEVEL_USE_PAGE_LIST: MainPageListItem[] = [

    {
      title: $r('app.string.with_sendable_serialization'),
      pathInfo: { pageUrl: PageRouteConstants.WITH_SENDABLE_PAGE }
    },
    {
      title: $r('app.string.cooperate_with_state_variable_v2'),
      pathInfo: { pageUrl: PageRouteConstants.COOPERATE_WITH_STATE_VARIABLE_V2_PAGE }
    },
    {
      title: $r('app.string.network_data_interaction_case'),
      pathInfo: { pageUrl: PageRouteConstants.NETWORK_DATA_INTERACTION_PAGE }
    },
    {
      title: $r('app.string.comprehensive_use_case'),
      pathInfo: { pageUrl: PageRouteConstants.COMPREHENSIVE_USE_PAGE }
    },
    {
      title: $r('app.string.custom_serializer'),
      pathInfo: { pageUrl: PageRouteConstants.CUSTOM_SERIALIZER_PAGE }
    },
    {
      title: $r('app.string.stream_data_decode'),
      pathInfo: { pageUrl: PageRouteConstants.BIG_JSONFILE_DECODE_PAGE }
    },
    {
      title: $r('app.string.lazy_load_JsonNode'),
      pathInfo: { pageUrl: PageRouteConstants.LAZY_LOAD_JSONNODE_PAGE }
    }
  ];
  // ========== protobuf基本用法使用 ==========
  static PROTOBUF_BASE_USE: MainPageListItem[] = [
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
    }
  ];
  // ========== protobuf高级用法 ==========
  static PROTOBUF_THIRD_USE: MainPageListItem[] = [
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
    },
    {
      title: $r('app.string.protobuf_performance'),
      pathInfo: { pageUrl: PageRouteConstants.PERFORMANCE }
    }
  ];
}
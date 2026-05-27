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

export { proto_perf_test } from './protobufs/ArkTS/camelCaseAndNoSendable/all_types';

export { repeated_test_pb3, repeated_test_pb3_enum, repeated_test_pb3_message }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/repeated_test_pb3';

export { singular_test_pb3, singular_test_pb3_enum, singular_test_pb3_message }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/singular_test_pb3';

export { optional_test_pb2, optional_test_pb2_enum, optional_test_pb2_message }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/optional_test_pb2';

export { string }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/keywords_test_pb3';

export { DefaultValuesExample }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/default_test_pb2';

export { required_test_pb2, required_test_pb2_enum, required_test_pb2_message }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/required_test_pb2';

export { enum_test_pb2, enum_test_pb2_enum }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/enum_test_pb2';

export { enum_test_pb3, enum_test_pb3_enum }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/enum_test_pb3';

export { map_test_pb3_inner, map_test_pb3, map_test_pb3_enum }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/map_test_pb3';

export { oneof_test_pb3, oneof_test_pb3_message, oneof_test_pb3_enum, Ioneof_test_pb3_message }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/oneof_test_pb3';

export { simple_test_pb2 }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/simple_test_pb2';

export { simple_test_pb3 }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/simple_test_pb3';

export { outermost_layer }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/namespace_test_pb1';

export { test1 }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/namespace_test_pb2';

export { test3 }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/namespace_test_pb3';

export { location }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/stackoverflow_test';

export { playUser }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/enum_import_test1';

export { Gender, GenderMessage }
  from './protobufs/ArkTS/defaultPatternAndNoSendable/enum_import_test2';

export { com as defaultPatternAndSendable_bigdata } from './protobufs/ArkTS/defaultPatternAndSendable/bigdata';

export { player }
  from './protobufs/ArkTS/defaultPatternAndSendable/enum_new_import1';

export { Color, Age }
  from './protobufs/ArkTS/defaultPatternAndSendable/enum_new_import2';

export { playerProfile }
  from './protobufs/ArkTS/defaultPatternAndSendable/dir_outer/dir_inner/dir_test1';

export { GameRole }
  from './protobufs/ArkTS/defaultPatternAndSendable/dir_outer/dir_test2';

export { ItemInfo }
  from './protobufs/ArkTS/defaultPatternAndSendable/dir_test3';


export {
  enum_test_pb2 as pbjs_enum_test_pb2, enum_test_pb2_enum as pbjs_enum_test_pb2_enum,
  google as pbjs_google, simple_test_pb3 as pbjs_simple_test_pb3,
  oneof_test_pb3 as pbjs_oneof_test_pb3, oneof_test_pb3_enum as pbjs_oneof_test_pb3_enum,
  oneof_test_pb3_message as pbjs_oneof_test_pb3_message, com as protobufjs_com,
  map_test_pb3 as pbjs_map_test_pb3, map_test_pb3_inner as pbjs_map_test_pb3_inner,
  map_test_pb3_enum as pbjs_map_test_pb3_enum, proto_perf_test as pbjs_proto_perf_test,
  simple_test_pb2 as pbjs_simple_test_pb2, enum_test_pb3 as pbjs_enum_test_pb3,
  enum_test_pb3_enum as pbjs_enum_test_pb3_enum, hmprotobuf as pbjs_hmprotobuf,
  person2 as pbjs_person2, tutorial as pbjs_tutorial
} from './protobufs/pbjs/pbjs';

export { tutorial as camelCaseAndNoSendable_addressbook_tutorial } from './protobufs/ArkTS/camelCaseAndNoSendable/addressbook';

// sendable


export { simple_test_pb3 as defaultPatternAndSendable_simple_test_pb3 }
  from './protobufs/ArkTS/defaultPatternAndSendable/simple_test_pb3';

export { oneof_test_pb3 as defaultPatternAndSendable_oneof_test_pb3,
  oneof_test_pb3_enum as defaultPatternAndSendable_oneof_test_pb3_enum,
  oneof_test_pb3_message as defaultPatternAndSendable_oneof_test_pb3_message
} from './protobufs/ArkTS/defaultPatternAndSendable/oneof_test_pb3';

export {
  map_test_pb3 as defaultPatternAndSendable_map_test_pb3,
  map_test_pb3_inner as defaultPatternAndSendable_map_test_pb3_inner,
  map_test_pb3_enum as defaultPatternAndSendable_map_test_pb3_enum
} from './protobufs/ArkTS/defaultPatternAndSendable/map_test_pb3';

export {
  enum_test_pb2 as defaultPatternAndSendable_enum_test_pb2,
  enum_test_pb2_enum as defaultPatternAndSendable_enum_test_pb2_enum
} from './protobufs/ArkTS/defaultPatternAndSendable/enum_test_pb2';

// camelCase
export { simple_test_pb2 as camelCaseAndNoSendable_simple_test_pb2 } from './protobufs/ArkTS/camelCaseAndNoSendable/simple_test_pb2';

export { simple_test_pb2 as camelCaseAndSendable_simple_test_pb2 } from './protobufs/ArkTS/camelCaseAndSendable/simple_test_pb2';

export { simple_test_pb2 as defaultPatternAndSendable_simple_test_pb2 } from './protobufs/ArkTS/defaultPatternAndSendable/simple_test_pb2';

export { hmprotobuf as defaultPatternAndSendable_person_hmprotobuf } from './protobufs/ArkTS/defaultPatternAndSendable/person';

export { person2 as defaultPatternAndSendable_person2 } from './protobufs/ArkTS/defaultPatternAndSendable/person2';

export { pkg1 as defaultPatternAndSendable_user_pkg1 } from './protobufs/ArkTS/defaultPatternAndSendable/user';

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

import EnumTestPb2ProtobufTest from './pbjstest/enum_test_pb2.test';
import MapTestPb3ProtobufTest from './pbjstest/map_test_pb3.test';
import SimpleTestPb2ProtobufTest from './pbjstest/simple_test_pb2.test';
import EnumTestPb3ProtobufTest from './pbjstest/enum_test_pb3.test';
import OneofTestPb3ProtobufTest from './pbjstest/oneof_test_pb3.test';
import SimpleTestPb3ProtobufTest from './pbjstest/simple_test_pb3.test';
import MapEncodeTestPb3ProtobufTest from './pbjstest/mapEncode_test_pb3.test';

export default function testsuite() {
  EnumTestPb2ProtobufTest();
  MapTestPb3ProtobufTest();
  SimpleTestPb2ProtobufTest();
  EnumTestPb3ProtobufTest();
  OneofTestPb3ProtobufTest();
  SimpleTestPb3ProtobufTest();
  MapEncodeTestPb3ProtobufTest();
}
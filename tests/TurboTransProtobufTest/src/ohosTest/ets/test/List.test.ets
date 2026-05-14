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

import DefaultValueTest from './plugin/DefaultValue.test';
import EnumTest from './plugin/enum.test';
import KeyWordsTest from './plugin/keywords.test';
import MapTest from './plugin/map.test';
import OneOfTest from './plugin/oneof.test';
import OptionalTest from './plugin/optional.test';
import RepeatedTest from './plugin/repeated.test';
import RequiredTest from './plugin/required.test';
import SingularTest from './plugin/singular.test';

// defaultPatternAndNoSendable
import EnumTestPb2ProtobufTest from './pbjstest/enum_test_pb2.test';
import EnumTestPb3ProtobufTest from './pbjstest/enum_test_pb3.test';
import MapTestPb3ProtobufTest from './pbjstest/map_test_pb3.test';
import MapEncodeTestPb3ProtobufTest from './pbjstest/mapEncode_test_pb3.test';
import OneofTestPb3ProtobufTest from './pbjstest/oneof_test_pb3.test';
import SimpleTestPb2ProtobufTest from './pbjstest/simple_test_pb2.test';
import SimpleTestPb3ProtobufTest from './pbjstest/simple_test_pb3.test';
import AnyTestProtobufTest from './pbjstest/any.test';

//camelCaseAndNoSendable
import SimpleTestPb2camelCase from './pbjstest/camelCaseAndNoSendable/simple_test_pb2.test'

import AllTypesPerformanceTest from './performance/AllTypes.test';

//defaultPatternAndSendable
import SimpleTestPb2Sendable from './defaultPatternAndSendable/simple_test_pb2.test';
import SimpleTestPb3Sendable from './defaultPatternAndSendable/simple_test_pb3.test';
import OneofTestPb3Sendable from './defaultPatternAndSendable/oneof_test_pb3.test';
import MapTestPb3Sendable from './defaultPatternAndSendable/map_test_pb3.test';
import EnumTestPb2Sendable from './defaultPatternAndSendable/enum_test_pb2.test';
import EnumNewImportTestProtobufTest from './defaultPatternAndSendable/enum_new_import.test';
import DirTestProtobufTest from './defaultPatternAndSendable/dir_test.test';

import CppMapTestPb3ProtobufTest from './cpptest/map_test_pb3.test';
import CppEnumTestPb2ProtobufTest from './cpptest/enum_test_pb2.test';
import CppSimpleTestPb2ProtobufTest from './cpptest/simple_test_pb2.test';
import CppEnumTestPb3ProtobufTest from './cpptest/enum_test_pb3.test';
import CppOneofTestPb3ProtobufTest from './cpptest/oneof_test_pb3.test';
import CppSimpleTestPb3ProtobufTest from './cpptest/simple_test_pb3.test';
import CppAnyTestProtobufTest from './cpptest/any.test';
import NamespaceTestPb1ProtobufTest from './cpptest/namespace_test.test';
import StackoverflowTestProtobufTest from './cpptest/stackoverflow_test.test';
import EnumImportTestProtobufTest from './cpptest/enum_import_test.test';

import javaEnumTestPb2ProtobufTest from './javatest/enum_test_pb2.test';
import javaEnumTestPb3ProtobufTest from './javatest/enum_test_pb3.test';
import javaOneofTestPb3ProtobufTest from './javatest/oneof_test_pb3.test';
import javaMapTestPb3ProtobufTest from './javatest/map_test_pb3.test';
import javaSimpleTestPb2ProtobufTest from './javatest/simple_test_pb2.test';
import javaSimpleTestPb3ProtobufTest from './javatest/simple_test_pb3.test';
import AddressBookPerformanceTest from './performance/AddressBook.test';
import PersonTestProtobufTest from './pbjstest/person.test';

export default function testsuite() {
  OptionalTest();
  SingularTest();
  RepeatedTest();
  RequiredTest();
  EnumTest();
  MapTest();
  OneOfTest();
  KeyWordsTest();
  DefaultValueTest();
  MapTestPb3ProtobufTest();
  EnumTestPb2ProtobufTest();
  MapEncodeTestPb3ProtobufTest();
  SimpleTestPb2ProtobufTest();
  EnumTestPb3ProtobufTest();
  OneofTestPb3ProtobufTest();
  SimpleTestPb3ProtobufTest();
  AllTypesPerformanceTest();
  AddressBookPerformanceTest();
  AnyTestProtobufTest();

  SimpleTestPb2camelCase();

  SimpleTestPb2Sendable();
  SimpleTestPb3Sendable();
  OneofTestPb3Sendable();
  MapTestPb3Sendable();
  EnumTestPb2Sendable();
  PersonTestProtobufTest();

  NamespaceTestPb1ProtobufTest();
  StackoverflowTestProtobufTest();
  EnumImportTestProtobufTest();
  EnumNewImportTestProtobufTest();
  DirTestProtobufTest();


  CppEnumTestPb2ProtobufTest();
  CppSimpleTestPb2ProtobufTest();
  CppEnumTestPb3ProtobufTest();
  CppOneofTestPb3ProtobufTest();
  CppSimpleTestPb3ProtobufTest();
  CppAnyTestProtobufTest();
  CppMapTestPb3ProtobufTest();

  javaEnumTestPb2ProtobufTest();
  javaEnumTestPb3ProtobufTest();
  javaMapTestPb3ProtobufTest();
  javaOneofTestPb3ProtobufTest();
  javaSimpleTestPb2ProtobufTest();
  javaSimpleTestPb3ProtobufTest();

}
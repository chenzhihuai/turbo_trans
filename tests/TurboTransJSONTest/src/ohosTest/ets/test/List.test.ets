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

import ArrayBufferCarrierTest from './arkts/ArrayBufferCarrier.test';
import BuiltInSerializerTest from './arkts/BuiltInSerializer.test';
import CoerceInputValuesTest from './arkts/CoerceInputValues.test';
import ComplexModelTest from './arkts/ComplexModel.test';
import CustomSerializerTest from './arkts/CustomSerializer.test';
import EnumTest from './arkts/Enum.test';
import GenericSerializationTest from './arkts/GenericSerialization.test';
import JsonNodeTest from './arkts/JsonNode.test';
import PlainValueTest from './arkts/PlainValue.test';
import PolymorphicSerializationTest from './arkts/PolymorphicSerialization.test';
import PrimitiveTest from './arkts/Primitive.test';
import RequiredDecoratorTest from './arkts/RequiredDecorator.test';
import SendableConversionTest from './arkts/SendableConversion.test';
import ContainingSendablePropertyTest from './arkts/ContainingSendableProperty.test';
import SerializationTest from './arkts/Serialization.test';
import SerialNameDecoratorTest from './arkts/SerialNameDecorator.test';
import UnionTypeSerializationTest from './arkts/UnionTypeSerialization.test';
import RawJsonNodeTest from './napi/RawJsonNode.test';
import YyjsonPrimitiveTest from './napi/YyjsonPrimitive.test';
import SendableDemoTest from './other/SendableDemo.test';
import BigJsonFileTest from './performance/BigJsonFileTest.test';
import YYJSONPerformanceTest from './performance/YYJSONPerformance.test';
import LoggableTest from './logger/Loggable.test';
import CustomLogTest from './logger/CustomLog.test';
import DefinedErrorTest from './logger/DefinedError.test';
import ITJSONTest from './arkts/IHMJSONTest.test';
import NoKeyTest from './arkts/StringArrayNoKey.test'
import MapClassDifferencesTest from './other/MapClassDifferences.test';
import PerformanceTestWithoutVerifyDecodingType from './performance/PerformanceWithoutVerifyType.test';
import PerformanceTestWithVerifyDecodingType from './performance/PerformanceWithVerifyType.test';
import VerifyEncodingTypeTest from './arkts/VerifyEncodingType.test';
import TraceTest from './logger/Trace.test';
import DisableSourceReuseTest from './arkts/DisableSourceReuse.test';
import ParseOptionTest from './arkts/ParseOption.test';
import MultiThreadTest from './arkts/MultiThread.test';
import InteractWithNonTurboTransClassModelTest from './arkts/InteractWithNonTurboTransClassModel.test';
import ObjectReuseTest from './arkts/ObjectReuse.test';
import PrivatePropertySerializationTest from './arkts/PrivatePropertySerialization.test';
import TypeSelfReferenceTest from './arkts/TypeSelfReference.test';
import ITSendableTest from './arkts/ITSendable.test';
import SameNamedDecoratorsTest from './other/SameNamedDecorators.test';

export default function testsuite() {
  // ---- napi ----
  YyjsonPrimitiveTest();
  RawJsonNodeTest();

  // ---- ArkTS ----
  PrimitiveTest();
  EnumTest();
  BuiltInSerializerTest();
  GenericSerializationTest();
  PolymorphicSerializationTest();
  UnionTypeSerializationTest();
  ObjectReuseTest();
  VerifyEncodingTypeTest();
  DisableSourceReuseTest();
  CoerceInputValuesTest();
  CustomSerializerTest();
  SerialNameDecoratorTest();
  RequiredDecoratorTest();
  ComplexModelTest();
  ArrayBufferCarrierTest();
  ContainingSendablePropertyTest();
  SendableConversionTest();
  ParseOptionTest();
  SerializationTest();
  ITJSONTest();
  JsonNodeTest();
  InteractWithNonTurboTransClassModelTest();
  MultiThreadTest();
  PrivatePropertySerializationTest();
  PlainValueTest();
  TypeSelfReferenceTest();
  ITSendableTest();
  NoKeyTest();

  // ---- performance ----
  YYJSONPerformanceTest();
  PerformanceTestWithoutVerifyDecodingType();
  PerformanceTestWithVerifyDecodingType();
  BigJsonFileTest();

  // ---- Logger ----
  LoggableTest();
  CustomLogTest();
  DefinedErrorTest();
  TraceTest();

  // ---- other ----
  MapClassDifferencesTest();
  SendableDemoTest();
  SameNamedDecoratorsTest();
}
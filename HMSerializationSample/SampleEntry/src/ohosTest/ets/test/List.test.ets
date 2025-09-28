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

import abilityTest from './Ability.test';
import BuiltInSerializer from './BuiltInSerializer.test';
import BigJsonFileTest from './BigJsonFileTest.test';
import CoerceInputValuesTest from './CoerceInputValuesTest.test';
import ComplexModelTestSuite from './ComplexModelTestSuite.test';
import DemonstrationModel from './DemonstrationModel.test';
import EnumTestSuite from './EnumTestSuite.test';
import IHMJSONTest from './IHMJSONTest.test';
import JsonNodeTest from './JsonNode.test';
import YYJSONPerformanceTest from './YYJSONPerformance.test';
import PrimitiveTestSuite from './PrimitiveTestSuite.test';
import RawJsonNodeTest from './RawJsonNode.test';
import SerializationTest from './Serialization.test';
import YyjsonPrimitive from './YyjsonPrimitive.test';
import YYJSONMemoryUsageTest from './YYJSONMemoryUsage.test';
import GenericSerialization from './GenericSerialization.test';
import RequiredDecorator from './RequiredDecorator.test';
import UnionTypeSerialization from './UnionTypeSerialization.test';
import SerialNameDecorator from './SerialNameDecorator.test';
import PolymorphicSerialization from './PolymorphicSerialization.test';
import CustomSerializer from './CustomSerializer.test';
import DataDrivenTestDemo from './DataDrivenTestDemo.test';
import MemoryTestWithoutVerifyType from './MemoryTestWithoutVerifyType.test';
import MemoryTestWithVerifyType from './MemoryTestWithVerifyType.test';
import TurboTransPerformanceWithoutVerifyType from './TurboTransPerformanceWithoutVerifyType.test';
import TurboTransPerformanceWithVerifyType from './TurboTransPerformanceWithVerifyType.test';
import ArrayBufferCarrierTestSuite from './ArrayBufferCarrierTestSuite.test';
import SendableConversionTestSuite from './SendableConversionTestSuite.test';

export default function testsuite() {
  abilityTest();
  DataDrivenTestDemo();
  RawJsonNodeTest();
  YyjsonPrimitive();
  PrimitiveTestSuite();
  BuiltInSerializer();
  GenericSerialization();
  ComplexModelTestSuite();
  EnumTestSuite();
  PolymorphicSerialization();
  UnionTypeSerialization();
  CoerceInputValuesTest();
  CustomSerializer();
  SerialNameDecorator();
  RequiredDecorator();
  SendableConversionTestSuite();
  ArrayBufferCarrierTestSuite();
  SerializationTest();
  JsonNodeTest();
  YYJSONPerformanceTest();
  TurboTransPerformanceWithoutVerifyType();
  TurboTransPerformanceWithVerifyType();
  DemonstrationModel();
  IHMJSONTest();
  BigJsonFileTest();
  YYJSONMemoryUsageTest();
  MemoryTestWithoutVerifyType();
  MemoryTestWithVerifyType();
}
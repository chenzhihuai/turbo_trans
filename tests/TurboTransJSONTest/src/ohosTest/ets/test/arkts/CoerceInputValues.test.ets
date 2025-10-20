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
import { ClassKey, SerializationError, SerializationErrorCodes } from '@hadss/turbo-trans-core';
import { ITJSON, json } from '@hadss/turbo-trans-json';
import { describe, expect, it } from '@ohos/hypium';
import { CoerceInputValuesBaseModel } from 'turbotransjsontest/ets/model/coerceinputvalues/CoerceInputValuesBaseModel';
import {
  CoerceInputValuesPerformanceModel
} from 'turbotransjsontest/ets/model/coerceinputvalues/CoerceInputValuesPerformanceModel';
import {
  CoerceInputValuesStrictModel
} from 'turbotransjsontest/ets/model/coerceinputvalues/CoerceInputValuesStrictModel';
import { Habit } from '../../../../main/ets/model/EnumOwner';

export default function CoerceInputValuesTest() {
  describe('CoerceInputValuesTest', () => {

    it('placeholder', 0, () => {
      // This test case is critical and must NOT be deleted.
      // It serves as a workaround: if all test case names are enclosed in backticks (``),
      // the test runner will fail to detect them and throw "No Any Test Case Found In The Suite".
      expect(true).assertEqual(true);
    });

    const decodeNullNameCases: readonly TestCase[] = [
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: false }),
        deserializationMode: 'performance',
        result: { type: 'success', propertyValue: null }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: false }),
        deserializationMode: 'strict',
        result: { type: 'success', propertyValue: null }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: true }),
        deserializationMode: 'performance',
        result: { type: 'success', propertyValue: null }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: true }),
        deserializationMode: 'strict',
        result: { type: 'success', propertyValue: 'default value' }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: false }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'TypeMismatch',
          code: SerializationErrorCodes.DECODE_TYPE_MISMATCH,
          messageContains: ['string', 'null']
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: false }),
        deserializationMode: 'strict',
        result: {
          type: 'throwSerializationError',
          errorName: 'TypeMismatch',
          code: SerializationErrorCodes.DECODE_TYPE_MISMATCH,
          messageContains: ['string', 'null']
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: true }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'TypeMismatch',
          code: SerializationErrorCodes.DECODE_TYPE_MISMATCH,
          messageContains: ['string', 'null']
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: true }),
        deserializationMode: 'strict',
        result: { type: 'success', propertyValue: 'default value' }
      },
    ];

    decodeNullNameCases.forEach(testCase => {
      testSinglePropertyScaffold(testCase, 'decodeNullName', '{"name":null,"age":18}', 'name');
    });

    const decodeBooleanNameCases: readonly TestCase[] = [
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: false }),
        deserializationMode: 'performance',
        result: { type: 'success', propertyValue: true }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: false }),
        deserializationMode: 'strict',
        result: { type: 'success', propertyValue: true }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: true }),
        deserializationMode: 'performance',
        result: { type: 'success', propertyValue: true }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: true }),
        deserializationMode: 'strict',
        result: { type: 'success', propertyValue: true }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: false }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'TypeMismatch',
          code: SerializationErrorCodes.DECODE_TYPE_MISMATCH,
          messageContains: ['string', 'boolean']
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: false }),
        deserializationMode: 'strict',
        result: {
          type: 'throwSerializationError',
          errorName: 'TypeMismatch',
          code: SerializationErrorCodes.DECODE_TYPE_MISMATCH,
          messageContains: ['string', 'boolean']
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: true }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'TypeMismatch',
          code: SerializationErrorCodes.DECODE_TYPE_MISMATCH,
          messageContains: ['string', 'boolean']
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: true }),
        deserializationMode: 'strict',
        result: {
          type: 'throwSerializationError',
          errorName: 'TypeMismatch',
          code: SerializationErrorCodes.DECODE_TYPE_MISMATCH,
          messageContains: ['string', 'boolean']
        }
      },
    ];

    decodeBooleanNameCases.forEach(testCase => {
      testSinglePropertyScaffold(testCase, 'decodeBooleanName', '{"name":true,"age":18}', 'name');
    });

    const decodeInvalidStringHabitCases: readonly TestCase[] = [
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: false }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'InvalidEnumMember',
          code: SerializationErrorCodes.INVALID_ENUM_MEMBER,
          messageContains: []
        }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: false }),
        deserializationMode: 'strict',
        result: {
          type: 'throwSerializationError',
          errorName: 'InvalidEnumMember',
          code: SerializationErrorCodes.INVALID_ENUM_MEMBER,
          messageContains: []
        }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: true }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'InvalidEnumMember',
          code: SerializationErrorCodes.INVALID_ENUM_MEMBER,
          messageContains: []
        }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: true }),
        deserializationMode: 'strict',
        result: { type: 'success', propertyValue: Habit.HAVE_FUN }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: false }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'InvalidEnumMember',
          code: SerializationErrorCodes.INVALID_ENUM_MEMBER,
          messageContains: []
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: false }),
        deserializationMode: 'strict',
        result: {
          type: 'throwSerializationError',
          errorName: 'InvalidEnumMember',
          code: SerializationErrorCodes.INVALID_ENUM_MEMBER,
          messageContains: []
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: true }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'InvalidEnumMember',
          code: SerializationErrorCodes.INVALID_ENUM_MEMBER,
          messageContains: []
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: true }),
        deserializationMode: 'strict',
        result: { type: 'success', propertyValue: Habit.HAVE_FUN }
      },
    ];

    decodeInvalidStringHabitCases.forEach(testCase => {
      testSinglePropertyScaffold(testCase, 'decodeInvalidStringHabit', '{"age":18,"habit":"Invalid Habit"}', 'habit');
    });

    const decodeBooleanHabitCases: readonly TestCase[] = [
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: false }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'InvalidEnumMember',
          code: SerializationErrorCodes.INVALID_ENUM_MEMBER,
          messageContains: []
        }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: false }),
        deserializationMode: 'strict',
        result: {
          type: 'throwSerializationError',
          errorName: 'InvalidEnumMember',
          code: SerializationErrorCodes.INVALID_ENUM_MEMBER,
          messageContains: []
        }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: true }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'InvalidEnumMember',
          code: SerializationErrorCodes.INVALID_ENUM_MEMBER,
          messageContains: []
        }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: true }),
        deserializationMode: 'strict',
        result: {
          type: 'throwSerializationError',
          errorName: 'InvalidEnumMember',
          code: SerializationErrorCodes.INVALID_ENUM_MEMBER,
          messageContains: []
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: false }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'TypeMismatch',
          code: SerializationErrorCodes.DECODE_TYPE_MISMATCH,
          messageContains: ['enum', 'boolean']
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: false }),
        deserializationMode: 'strict',
        result: {
          type: 'throwSerializationError',
          errorName: 'TypeMismatch',
          code: SerializationErrorCodes.DECODE_TYPE_MISMATCH,
          messageContains: ['enum', 'boolean']
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: true }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'TypeMismatch',
          code: SerializationErrorCodes.DECODE_TYPE_MISMATCH,
          messageContains: ['enum', 'boolean']
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: true }),
        deserializationMode: 'strict',
        result: {
          type: 'throwSerializationError',
          errorName: 'TypeMismatch',
          code: SerializationErrorCodes.DECODE_TYPE_MISMATCH,
          messageContains: ['enum', 'boolean']
        }
      },
    ];

    decodeBooleanHabitCases.forEach(testCase => {
      testSinglePropertyScaffold(testCase, 'decodeBooleanHabit', '{"age":18,"habit":true}', 'habit');
    });

    const decodeNullCoolCases: readonly TestCase[] = [
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: false }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'NoValidUnionTypeMember',
          code: SerializationErrorCodes.NO_VALID_UNION_TYPE_MEMBER,
          messageContains: ['boolean | bigint']
        }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: false }),
        deserializationMode: 'strict',
        result: {
          type: 'throwSerializationError',
          errorName: 'NoValidUnionTypeMember',
          code: SerializationErrorCodes.NO_VALID_UNION_TYPE_MEMBER,
          messageContains: ['boolean | bigint']
        }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: true }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'NoValidUnionTypeMember',
          code: SerializationErrorCodes.NO_VALID_UNION_TYPE_MEMBER,
          messageContains: ['boolean | bigint']
        }
      },
      {
        hmjson: json({ verifyDecodingType: false, coerceInputValues: true }),
        deserializationMode: 'strict',
        result: { type: 'success', propertyValue: true }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: false }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'NoValidUnionTypeMember',
          code: SerializationErrorCodes.NO_VALID_UNION_TYPE_MEMBER,
          messageContains: ['boolean | bigint']
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: false }),
        deserializationMode: 'strict',
        result: {
          type: 'throwSerializationError',
          errorName: 'NoValidUnionTypeMember',
          code: SerializationErrorCodes.NO_VALID_UNION_TYPE_MEMBER,
          messageContains: ['boolean | bigint']
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: true }),
        deserializationMode: 'performance',
        result: {
          type: 'throwSerializationError',
          errorName: 'NoValidUnionTypeMember',
          code: SerializationErrorCodes.NO_VALID_UNION_TYPE_MEMBER,
          messageContains: ['boolean | bigint']
        }
      },
      {
        hmjson: json({ verifyDecodingType: true, coerceInputValues: true }),
        deserializationMode: 'strict',
        result: { type: 'success', propertyValue: true }
      },
    ];

    decodeNullCoolCases.forEach(testCase => {
      testSinglePropertyScaffold(testCase, 'decodeNullCool', '{"age":18,"cool":null}', 'cool');
    });

  });
}

function testSinglePropertyScaffold(
  testCase: TestCase,
  testCaseNamePrefix: string,
  toDecode: string,
  testingPropertyName: keyof CoerceInputValuesBaseModel
) {
  const deserializationModeClause = testCase.deserializationMode === 'performance' ? 'Performance' : 'Strict';
  const verifyDecodingTypeWithClause = testCase.hmjson.options.verifyDecodingType ? 'with' : 'without';
  const coerceInputValuesWithClause = testCase.hmjson.options.coerceInputValues ? 'with' : 'without';
  const resultClause = testCase.result.type === 'success' ?
    `\`${testingPropertyName}\`WillBe\`${testCase.result.propertyValue}\`` :
    `throw${testCase.result.errorName}Error`;

  it(`${testCaseNamePrefix}_in${deserializationModeClause}Mode_${verifyDecodingTypeWithClause}VerifyDecodingType_${coerceInputValuesWithClause}CoerceInputValues_${resultClause}`,
    0,
    () => {
      const typeKey: ClassKey<CoerceInputValuesBaseModel> = testCase.deserializationMode === 'performance' ?
        CoerceInputValuesPerformanceModel : CoerceInputValuesStrictModel;
      if (testCase.result.type === 'success') {
        const decoded = testCase.hmjson.decodeFromString<CoerceInputValuesBaseModel>(toDecode, typeKey);
        expect((decoded as object)[testingPropertyName]).assertEqual(testCase.result.propertyValue);
      } else {
        try {
          const decoded = testCase.hmjson.decodeFromString<CoerceInputValuesBaseModel>(toDecode, typeKey);
          expect().assertFail();
        } catch (e) {
          expect(e instanceof SerializationError).assertEqual(true);
          expect(e.code).assertEqual(testCase.result.code);
          testCase.result.messageContains.forEach(contained => expect(e.message).assertContain(contained));
        }
      }
    });
}

interface TestCase {
  hmjson: ITJSON,
  deserializationMode: 'performance' | 'strict',
  result: Result
}

type Result = ThrowSerializationErrorResult | SuccessResult;

interface ThrowSerializationErrorResult {
  type: 'throwSerializationError',
  errorName: string,
  code: string,
  messageContains: readonly string[]
}

interface SuccessResult {
  type: 'success',
  propertyValue: ESObject
}

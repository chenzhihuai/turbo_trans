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
import { beforeAll, beforeEach, describe, expect, it } from '@ohos/hypium';
import { ITurboTransLog, TurboTransLogger, TurboTransLoggerLevel } from '@hadss/turbo-trans-core';
import { TurboTransError } from '@hadss/turbo-trans-core/src/main/ets/interface/TurboTransError';

class SpyLog implements ITurboTransLog {
  debugMessage: [string, ...(string | number)[]] | undefined;
  infoMessage: [string, ...(string | number)[]] | undefined;
  warnMessage: [string, ...(string | number)[]] | undefined;
  errorMessage: [string, ...(string | number)[]] | undefined;

  debug(format: string, ...args: (string | number)[]): void {
    this.debugMessage = [format, ...args];
  }

  info(format: string, ...args: (string | number)[]): void {
    this.infoMessage = [format, ...args];
  }

  warn(format: string, ...args: (string | number)[]): void {
    this.warnMessage = [format, ...args];
  }

  error(format: string, ...args: (string | number)[]): void {
    this.errorMessage = [format, ...args];
  }

  clear(): void {
    this.debugMessage = undefined;
    this.infoMessage = undefined;
    this.warnMessage = undefined;
    this.errorMessage = undefined;
  }
}

interface TestCase {
  inputFormat: string,
  args: (string | number)[],
  outputFormat: string
}

export default function DefinedErrorTest() {
  describe('DefinedErrorTest', () => {

    const spyLog = new SpyLog();

    beforeAll(() => {
      TurboTransLogger.setCustomLog(spyLog);
    });

    beforeEach(() => {
      spyLog.clear();
      TurboTransLogger.setMinLogLevel(TurboTransLoggerLevel.DEBUG);
    });

    it('placeholder', 0, () => {
      expect().not().assertFail();
    });

    const testCases: TestCase[] = [
      {
        inputFormat: TurboTransError.INTERNAL_ERROR,
        args: ['an error'],
        outputFormat: '[TurboTrans ERROR]INTERNAL_ERROR 1000 Internal error: %{public}s.'
      },
      {
        inputFormat: TurboTransError.DUPLICATED_SERIAL_NAME,
        args: ['Person'],
        outputFormat: '[TurboTrans ERROR]DUPLICATED_SERIAL_NAME 1001 Class with serial name of `%{public}s` is already registered.'
      },
      {
        inputFormat: TurboTransError.TYPE_INFO_NOT_SPECIFIED,
        args: [],
        outputFormat: '[TurboTrans ERROR]TYPE_INFO_NOT_SPECIFIED 1002 TypeKey parameter must be set when serialize an non-object value.'
      },
      {
        inputFormat: TurboTransError.GENERIC_PARAMETER_TYPE_INFO_INSUFFICIENT,
        args: ['MapSerializer', 2, 1],
        outputFormat: '[TurboTrans ERROR]GENERIC_PARAMETER_TYPE_INFO_INSUFFICIENT 1003 `%{public}s` requires %{public}i serializer parameter(s) but got %{public}i.'
      },
      {
        inputFormat: TurboTransError.SERIALIZER_ENTRY_NOT_REGISTERED,
        args: ['Person'],
        outputFormat: '[TurboTrans ERROR]SERIALIZER_ENTRY_NOT_REGISTERED 1004 Serializer entry for `%{public}s` is not found.'
      },
      {
        inputFormat: TurboTransError.DUPLICATED_SERIAL_DESCRIPTOR_ELEMENT_NAME,
        args: ['name', 'Person'],
        outputFormat: '[TurboTrans ERROR]DUPLICATED_SERIAL_DESCRIPTOR_ELEMENT_NAME 1005 Element name `%{public}s` already exists in `%{public}s` serial descriptor.'
      },
      {
        inputFormat: TurboTransError.INVALID_ENUM_VALUE,
        args: [8, 'Sport'],
        outputFormat: '[TurboTrans ERROR]INVALID_ENUM_VALUE 1100 Encounter invalid enum value `%{public}s` for enum `%{public}s`.'
      },
      {
        inputFormat: TurboTransError.INVALID_ENUM_MEMBER,
        args: ['Sport'],
        outputFormat: '[TurboTrans ERROR]INVALID_ENUM_MEMBER 1101 Encounter invalid enum member for enum `%{public}s`.'
      },
      {
        inputFormat: TurboTransError.MAP_KEY_TYPE_MISMATCH,
        args: ['string', 'number'],
        outputFormat: '[TurboTrans ERROR]MAP_KEY_TYPE_MISMATCH 1110 Expect `%{public}s` type map key, but got `%{public}s` key instead.'
      },
      {
        inputFormat: TurboTransError.INVALID_MAP_KEY_TYPE,
        args: ['Person'],
        outputFormat: '[TurboTrans ERROR]INVALID_MAP_KEY_TYPE 1111 Encounter structure kind map key `%{public}s`, and structure kind map key is not allowed in TJSONOptions.'
      },
      {
        inputFormat: TurboTransError.DECODE_TYPE_MISMATCH,
        args: ['string', 'number'],
        outputFormat: '[TurboTrans ERROR]DECODE_TYPE_MISMATCH 1200 Expect `%{public}s`, but got `%{public}s` instead during deserialization.'
      },
      {
        inputFormat: TurboTransError.ENCODE_TYPE_MISMATCH,
        args: ['string', 'undefined'],
        outputFormat: '[TurboTrans ERROR]ENCODE_TYPE_MISMATCH 1210 Expect `%{public}s`, but got `%{public}s` instead during serialization.'
      },
      {
        inputFormat: TurboTransError.DECODE_INVALID_VALUE_FOR_BIGINT_CONVERSION,
        args: [12.34, 'number'],
        outputFormat: '[TurboTrans ERROR]DECODE_INVALID_VALUE_FOR_BIGINT_CONVERSION 1201 Failed to convert to `bigint` when decoding `bigint`: expect a valid integer `number` or `string`, but got `%{public}s` (type: `%{public}s`).'
      },
      {
        inputFormat: TurboTransError.UNREGISTERED_SUBTYPE,
        args: ['Child', 'Root'],
        outputFormat: '[TurboTrans ERROR]UNREGISTERED_SUBTYPE 1300 Sub type `%{public}s` is not found within `%{public}s` scope.'
      },
      {
        inputFormat: TurboTransError.POLYMORPHIC_SERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA,
        args: ['Root', `on \`string\` kind serialized data`],
        outputFormat: '[TurboTrans ERROR]POLYMORPHIC_SERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA 1301 Cannot add polymorphic type mark for base class `%{public}s` %{public}s.'
      },
      {
        inputFormat: TurboTransError.POLYMORPHIC_DESERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA,
        args: ['Root'],
        outputFormat: '[TurboTrans ERROR]POLYMORPHIC_DESERIALIZATION_ON_NON_OBJECT_SERIALIZED_DATA 1302 Cannot read polymorphic type mark for base class `%{public}s` on non-object serialized data.'
      },
      {
        inputFormat: TurboTransError.POLYMORPHIC_TYPE_MARK_MISSING,
        args: ['Root'],
        outputFormat: '[TurboTrans ERROR]POLYMORPHIC_TYPE_MARK_MISSING 1303 Polymorphic type mark for base class `%{public}s` is not found in serialized data.'
      },
      {
        inputFormat: TurboTransError.INVALID_POLYMORPHIC_TYPE_MARK,
        args: ['Child'],
        outputFormat: '[TurboTrans ERROR]INVALID_POLYMORPHIC_TYPE_MARK 1304 Serializer entry for polymorphic type mark value `%{public}s` is not found.'
      },
      {
        inputFormat: TurboTransError.INVALID_UNION_TYPE_VALUE,
        args: ['serialize', 'symbol', '(string|number)'],
        outputFormat: '[TurboTrans ERROR]INVALID_UNION_TYPE_VALUE 1400 Cannot %{public}s `%{public}s` type value via union type `%{public}s`.'
      },
      {
        inputFormat: TurboTransError.NO_VALID_UNION_TYPE_MEMBER,
        args: ['serialize', 'symbol', '(string|number)'],
        outputFormat: '[TurboTrans ERROR]NO_VALID_UNION_TYPE_MEMBER 1401 Cannot %{public}s `%{public}s` type value via any member of union type `%{public}s`.'
      },
      {
        inputFormat: TurboTransError.UNION_TYPE_MARK_MISSING,
        args: ['(string | number)'],
        outputFormat: '[TurboTrans ERROR]UNION_TYPE_MARK_MISSING 1402 Cannot find union type mark for union type `%{public}s` on serialized data.'
      },
      {
        inputFormat: TurboTransError.UNION_TYPE_MARK_UNREGISTERED,
        args: ['Root'],
        outputFormat: '[TurboTrans ERROR]UNION_TYPE_MARK_UNREGISTERED 1403 Serializer entry for union type mark value `%{public}s` is not registered.'
      },
      {
        inputFormat: TurboTransError.UNION_TYPE_MARK_NOT_VALID,
        args: ['GroupOwner'],
        outputFormat: '[TurboTrans ERROR]UNION_TYPE_MARK_NOT_VALID 1404 Cannot deserialize `%{public}s` type via union type.'
      },
      {
        inputFormat: TurboTransError.CANNOT_BEGIN_STRUCTURE_ON_NON_STRUCTURE_KIND,
        args: ['Root'],
        outputFormat: '[TurboTrans ERROR]CANNOT_BEGIN_STRUCTURE_ON_NON_STRUCTURE_KIND 1500 Cannot deserialize `%{public}s` from non-object serialized data in strict deserialization.'
      },
      {
        inputFormat: TurboTransError.ENCOUNTER_UNKNOWN_KEY,
        args: ['duration', 'Person'],
        outputFormat: '[TurboTrans ERROR]ENCOUNTER_UNKNOWN_KEY 1501 Encounter unknown property `%{public}s` when deserialize `%{public}s`.'
      },
      {
        inputFormat: TurboTransError.MISSING_REQUIRED_PROPERTY,
        args: ['`age`,`money`', 'Person'],
        outputFormat: '[TurboTrans ERROR]MISSING_REQUIRED_PROPERTY 1502 Missing required properties [%{public}s] when deserialize `%{public}s`.'
      },
      {
        inputFormat: TurboTransError.CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT,
        args: ['ASendable'],
        outputFormat: '[TurboTrans ERROR]CANNOT_CONVERT_A_NON_GENERATED_SENDABLE_OBJECT_TO_ORIGIN_CLASS_OBJECT 1600 Cannot convert a non-generated sendable object of `%{public}s` type to origin class object.'
      },
      {
        inputFormat: TurboTransError.METHOD_CANNOT_BE_USED_BY_INVALID_TYPE,
        args: ['JsonObject'],
        outputFormat: '[TurboTrans ERROR]METHOD_CANNOT_BE_USED_BY_INVALID_TYPE 1700 Method cannot be used ' +
          'because of an invalid JsonNode type: %{public}s.'
      },
      {
        inputFormat: TurboTransError.METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE,
        args: [],
        outputFormat: '[TurboTrans ERROR]METHOD_EXECUTION_RESULTED_IN_UNEXPECTED_RETURN_VALUE 1701 ' +
          'The method execution resulted in an unexpected return value: undefined or null.'
      },
    ];

    testCases.forEach(testCase => {
      it(`logError_with\`${testCase.inputFormat}\`Format_checkSpyLog`, 0, () => {
        TurboTransLogger.error(testCase.inputFormat, ...testCase.args);
        expect(spyLog.debugMessage).assertEqual(undefined);
        expect(spyLog.infoMessage).assertEqual(undefined);
        expect(spyLog.warnMessage).assertEqual(undefined);
        expect(spyLog.errorMessage!.length).assertEqual(testCase.args.length + 1);
        expect(spyLog.errorMessage![0]).assertEqual(testCase.outputFormat);
        for (let i = 0; i < testCase.args.length; i++) {
          expect(spyLog.errorMessage![i + 1]).assertEqual(testCase.args[i]);
        }
      });
    });

  });
}
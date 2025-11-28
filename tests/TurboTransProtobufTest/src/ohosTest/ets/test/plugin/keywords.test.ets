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

import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect } from '@ohos/hypium';
import { defaultPatternAndNoSendable_keywords_test_pb3 } from '@hadss/turbotransprotobufcommon';


export default function KeyWordsTest() {
  describe('KeyWordsTest', () => {
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    });
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: preset action function.
    });
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: clear action function.
    });
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    });

    it('NamespaceNameTest', 0, () => {
      let nsObject: defaultPatternAndNoSendable_keywords_test_pb3.string.Ikeywords_test_pb3_outer_message =
        new defaultPatternAndNoSendable_keywords_test_pb3.string.keywords_test_pb3_outer_message();
      expect(nsObject.content).assertEqual('');
    });

    it('ClassAndFieldNameTest', 0, () => {
      let classObject: defaultPatternAndNoSendable_keywords_test_pb3.string.IPB_string =
        new defaultPatternAndNoSendable_keywords_test_pb3.string.PB_string();
      expect(classObject.string).assertEqual('');
      expect(classObject.inner_message).assertEqual(undefined);
      expect(classObject.outer_message).assertEqual(undefined);

      let classObject1: defaultPatternAndNoSendable_keywords_test_pb3.string.PB_PB_string =
        new defaultPatternAndNoSendable_keywords_test_pb3.string.PB_PB_string();
      expect(classObject1.string).assertEqual('');
    });

    it('EncodeAndDecodeDefaultValueTest', 0, () => {
      let classObject: defaultPatternAndNoSendable_keywords_test_pb3.string.PB_string =
        new defaultPatternAndNoSendable_keywords_test_pb3.string.PB_string();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_keywords_test_pb3.string.PB_string;

      buffer = defaultPatternAndNoSendable_keywords_test_pb3.string.PB_string.encode(classObject)!;
      res = defaultPatternAndNoSendable_keywords_test_pb3.string.PB_string.decode(buffer)!;

      expect(res.string).assertEqual(classObject.string);
      expect(res.outer_message).assertEqual(classObject.outer_message);
      expect(res.inner_message).assertEqual(classObject.inner_message);
    });

    it('EncodeAndDecodeChangeValueTest', 0, () => {
      let classObject: defaultPatternAndNoSendable_keywords_test_pb3.string.PB_string =
        new defaultPatternAndNoSendable_keywords_test_pb3.string.PB_string();
      let buffer: ArrayBuffer;
      let res: defaultPatternAndNoSendable_keywords_test_pb3.string.PB_string;

      classObject.string = 'abc';
      let outer_message = new defaultPatternAndNoSendable_keywords_test_pb3.string.keywords_test_pb3_outer_message();
      outer_message.content = 'outer';
      classObject.outer_message = outer_message;
      let inner_message =
        new defaultPatternAndNoSendable_keywords_test_pb3.string.PB_string.keywords_test_pb3_inner_message();
      inner_message.content = 'inner';
      classObject.inner_message = inner_message;

      buffer = defaultPatternAndNoSendable_keywords_test_pb3.string.PB_string.encode(classObject)!;
      res = defaultPatternAndNoSendable_keywords_test_pb3.string.PB_string.decode(buffer)!;

      expect(res.string).assertEqual(classObject.string);
      expect(res.outer_message?.content).assertEqual(classObject.outer_message.content);
      expect(res.inner_message?.content).assertEqual(classObject.inner_message.content);
    });
  });
}
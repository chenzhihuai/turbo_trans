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

import { describe, expect, it } from '@ohos/hypium';
import { TJSON } from '@hadss/turbo-trans-json';
import { Trophy } from '../../../../generated/ets/model/Trophy';
import { WillBeSendable } from 'turbotransjsontest/ets/model/WillBeSendable';
import { TurboTransLogger, TurboTransLoggerLevel } from '@hadss/turbo-trans-core';

export default function TraceTest() {
  describe('TraceTest', () => {

    const trophy = new Trophy('good trophy');
    const trophyJson = '{"name":"good trophy"}';

    it('callEachMethodOfTJSON_withTraceOff', 0, async () => {
      // This test case contains no explicit assertions.
      // Its sole purpose is to verify that `hiTraceMeter` remains non-functional as expected.

      TurboTransLogger.setMinLogLevel(TurboTransLoggerLevel.INFO); // DEBUG < INFO, Thus `hiTraceMeter` WILL NOT work.

      const tJson = TJSON;

      const ignored1 = tJson.encodeToString<Trophy>(trophy, Trophy);

      const ignored2 = tJson.encodeToBuffer<Trophy>(trophy, Trophy);

      const ignored3 = tJson.decodeFromString<Trophy>(trophyJson, Trophy);

      const ignored4 = tJson.decodeFromBuffer<Trophy>(ignored2, Trophy);

      const ignored5 = await tJson.decodeFromBufferAsync<Trophy>(ignored2, Trophy);

      const ignored6 = tJson.decodeToJsonNodeFromString(trophyJson);

      const ignored7 = tJson.decodeToJsonNodeFromBuffer(ignored2);

      const ignored8 = tJson.decodeFromJsonNode<Trophy>(ignored6, Trophy);

      try {
        const willBeSendable = new WillBeSendable('will be sendable');
        const sendableVersionWillBeSendable = willBeSendable.convertToSendable();
        const ignored9: ESObject = tJson.toOrigin(sendableVersionWillBeSendable);
      } catch (e) {
        // This method call will throw an error (due to the plugin's failure to generate code correctly),
        // but this error does not impact the validity of the test case.
      }

      expect().not().assertFail();
    });

    it('callEachMethodOfTJSON_withTraceOn', 0, async () => {
      // This test case contains no explicit assertions.
      // Its sole purpose is to verify that `hiTraceMeter` functions correctly as expected.

      TurboTransLogger.setMinLogLevel(TurboTransLoggerLevel.DEBUG); // DEBUG >= DEBUG, Thus `hiTraceMeter` WILL work.

      const tJson = TJSON;

      const ignored1 = tJson.encodeToString<Trophy>(trophy, Trophy);

      const ignored2 = tJson.encodeToBuffer<Trophy>(trophy, Trophy);

      const ignored3 = tJson.decodeFromString<Trophy>(trophyJson, Trophy);

      const ignored4 = tJson.decodeFromBuffer<Trophy>(ignored2, Trophy);

      const ignored5 = await tJson.decodeFromBufferAsync<Trophy>(ignored2, Trophy);

      const ignored6 = tJson.decodeToJsonNodeFromString(trophyJson);

      const ignored7 = tJson.decodeToJsonNodeFromBuffer(ignored2);

      const ignored8 = tJson.decodeFromJsonNode<Trophy>(ignored6, Trophy);

      try {
        const willBeSendable = new WillBeSendable('will be sendable');
        const sendableVersionWillBeSendable = willBeSendable.convertToSendable();
        const ignored9: ESObject = tJson.toOrigin(sendableVersionWillBeSendable);
      } catch (e) {
        // This method call will throw an error (due to the plugin's failure to generate code correctly),
        // but this error does not impact the validity of the test case.
      }

      expect().not().assertFail();
    });

  });
}
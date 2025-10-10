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
import { taskpool } from '@kit.ArkTS';
import { modifyASendable } from '../../concurrent/ModifyASendable';
import { ASendable } from '../../model/ASendable';
import { SendableOwner } from '../../model/SendableOwner';
import { modifySendableOwner } from '../../concurrent/ModifySendableOwner';
import { SendableOwnerOwner } from '../../model/SendableOwnerOwner';
import { modifySendableOwnerOwner } from '../../concurrent/ModifySendableOwnerOwner';

export default function SendableDemoTest() {
  describe('SendableDemoTest', () => {
    it('modifyASendable', 0, async () => {
      const input = new ASendable('叶宁');
      const task = new taskpool.Task(modifyASendable, input);
      const output = await taskpool.execute(task) as ASendable;

      expect(input === output).assertEqual(true);
      expect(input.name).assertEqual('叶宁(changed)');
      expect(output.name).assertEqual('叶宁(changed)');
    });

    it('modifySendableOwner', 0, async () => {
      const input = new SendableOwner('贺纪元', new ASendable('叶宁'));
      const task = new taskpool.Task(modifySendableOwner, input);
      const output = await taskpool.execute(task) as SendableOwner;

      expect(input === output).assertEqual(false);
      expect(input.name).assertEqual('贺纪元');
      expect(output.name).assertEqual('贺纪元(changed)');
      expect(input.aSendable === output.aSendable).assertEqual(true);
      expect(input.aSendable.name).assertEqual('叶宁(changed)');
      expect(output.aSendable.name).assertEqual('叶宁(changed)');
    });

    it('modifySendableOwnerOwner', 0, async () => {
      const input = new SendableOwnerOwner(
        '钟宇飞',
        new SendableOwner(
          '贺纪元',
          new ASendable('叶宁')
        )
      );
      const task = new taskpool.Task(modifySendableOwnerOwner, input);
      const output = await taskpool.execute(task) as SendableOwnerOwner;

      expect(input === output).assertEqual(false);
      expect(input.name).assertEqual('钟宇飞');
      expect(output.name).assertEqual('钟宇飞(changed)');
      expect(input.sendableOwner === output.sendableOwner).assertEqual(false);
      expect(input.sendableOwner.name).assertEqual('贺纪元');
      expect(output.sendableOwner.name).assertEqual('贺纪元(changed)');
      expect(input.sendableOwner.aSendable === output.sendableOwner.aSendable).assertEqual(true);
      expect(input.sendableOwner.aSendable.name).assertEqual('叶宁(changed)');
      expect(output.sendableOwner.aSendable.name).assertEqual('叶宁(changed)');
    });
  });
}


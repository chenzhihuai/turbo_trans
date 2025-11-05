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
import {
  chinaUsingTurboTransWithoutVerifyType,
  hugeUsingTurboTransWithoutVerifyType,
  largeUsingTurboTransWithoutVerifyType,
  mediumUsingTurboTransWithoutVerifyType,
  russiaUsingTurboTransWithoutVerifyType,
  smallUsingTurboTransWithoutVerifyType
} from '../testcase/TurboTransTestCasesWithoutVerifyType';
import {
  chinaUsingTurboTransWithVerifyType,
  hugeUsingTurboTransWithVerifyType,
  largeUsingTurboTransWithVerifyType,
  mediumUsingTurboTransWithVerifyType,
  russiaUsingTurboTransWithVerifyType,
  smallUsingTurboTransWithVerifyType
} from '../testcase/TurboTransTestCasesWithVerifyType';
import { decodeTest, encodeTest, MemoryTestCase, prepareEncodeTest } from '../utils/MemoryTestScaffold';
import { UIUtils } from '@kit.ArkUI';
import {
  chinaUsingYyjson,
  hugeUsingYyjson,
  largeUsingYyjson,
  mediumUsingYyjson,
  russiaUsingYyjson,
  smallUsingYyjson
} from '../testcase/YyjsonTestCases';
import {
  chinaUsingClassTrans,
  hugeUsingClassTrans,
  largeUsingClassTrans,
  mediumUsingClassTrans,
  russiaUsingClassTrans,
  smallUsingClassTrans
} from '../testcase/ClassTransformerTestCases';
import {
  chinaUsingOhosUtilJson,
  hugeUsingOhosUtilJson,
  largeUsingOhosUtilJson,
  mediumUsingOhosUtilJson,
  russiaUsingOhosUtilJson,
  smallUsingOhosUtilJson
} from '../testcase/OhosUtilJsonTestCases';
import {
  chinaUsingQuickTrans,
  hugeUsingQuickTrans,
  largeUsingQuickTrans,
  mediumUsingQuickTrans,
  russiaUsingQuickTrans,
  smallUsingQuickTrans
} from '../testcase/QuickTransformerTestCases';
import { DataSet, SerializationTool } from 'performancetestsharedstuff';

@Entry
@ComponentV2
struct Index {
  private readonly dataSets: DataSet[] = ['small', 'medium', 'large', 'huge', 'china', 'russia'];
  private readonly tools: SerializationTool[] = [
    'ohos.util.json',
    'class-transformer',
    'quick-transformer',
    'yyjson',
    'TurboTrans',
    'TurboTrans+withTypeVerification'
  ];
  private readonly testCases: Map<DataSet, Map<SerializationTool, MemoryTestCase<ESObject>>> = this.createTestCases();
  @Local currentDataSet: DataSet = 'small';
  @Local currentTool: SerializationTool = 'ohos.util.json';
  _currentTestCase: MemoryTestCase<ESObject> | undefined = undefined;
  @Local preparedForEncoding: boolean = false;
  decodedObject: ESObject = undefined;

  private createTestCases(): Map<DataSet, Map<SerializationTool, MemoryTestCase<ESObject>>> {
    return new Map(
      [
        [
          'small',
          new Map<SerializationTool, MemoryTestCase<ESObject>>([
            ['ohos.util.json', UIUtils.makeObserved(smallUsingOhosUtilJson)],
            ['class-transformer', UIUtils.makeObserved(smallUsingClassTrans)],
            ['quick-transformer', UIUtils.makeObserved(smallUsingQuickTrans)],
            ['yyjson', UIUtils.makeObserved(smallUsingYyjson)],
            ['TurboTrans', UIUtils.makeObserved(smallUsingTurboTransWithoutVerifyType)],
            ['TurboTrans+withTypeVerification', UIUtils.makeObserved(smallUsingTurboTransWithVerifyType)],
          ])
        ],
        [
          'medium',
          new Map<SerializationTool, MemoryTestCase<ESObject>>([
            ['ohos.util.json', UIUtils.makeObserved(mediumUsingOhosUtilJson)],
            ['class-transformer', UIUtils.makeObserved(mediumUsingClassTrans)],
            ['quick-transformer', UIUtils.makeObserved(mediumUsingQuickTrans)],
            ['yyjson', UIUtils.makeObserved(mediumUsingYyjson)],
            ['TurboTrans', UIUtils.makeObserved(mediumUsingTurboTransWithoutVerifyType)],
            ['TurboTrans+withTypeVerification', UIUtils.makeObserved(mediumUsingTurboTransWithVerifyType)],
          ])
        ],
        [
          'large',
          new Map<SerializationTool, MemoryTestCase<ESObject>>([
            ['ohos.util.json', UIUtils.makeObserved(largeUsingOhosUtilJson)],
            ['class-transformer', UIUtils.makeObserved(largeUsingClassTrans)],
            ['quick-transformer', UIUtils.makeObserved(largeUsingQuickTrans)],
            ['yyjson', UIUtils.makeObserved(largeUsingYyjson)],
            ['TurboTrans', UIUtils.makeObserved(largeUsingTurboTransWithoutVerifyType)],
            ['TurboTrans+withTypeVerification', UIUtils.makeObserved(largeUsingTurboTransWithVerifyType)],
          ])
        ],
        [
          'huge',
          new Map<SerializationTool, MemoryTestCase<ESObject>>([
            ['ohos.util.json', UIUtils.makeObserved(hugeUsingOhosUtilJson)],
            ['class-transformer', UIUtils.makeObserved(hugeUsingClassTrans)],
            ['quick-transformer', UIUtils.makeObserved(hugeUsingQuickTrans)],
            ['yyjson', UIUtils.makeObserved(hugeUsingYyjson)],
            ['TurboTrans', UIUtils.makeObserved(hugeUsingTurboTransWithoutVerifyType)],
            ['TurboTrans+withTypeVerification', UIUtils.makeObserved(hugeUsingTurboTransWithVerifyType)],
          ])
        ],
        [
          'china',
          new Map<SerializationTool, MemoryTestCase<ESObject>>([
            ['ohos.util.json', UIUtils.makeObserved(chinaUsingOhosUtilJson)],
            ['class-transformer', UIUtils.makeObserved(chinaUsingClassTrans)],
            ['quick-transformer', UIUtils.makeObserved(chinaUsingQuickTrans)],
            ['yyjson', UIUtils.makeObserved(chinaUsingYyjson)],
            ['TurboTrans', UIUtils.makeObserved(chinaUsingTurboTransWithoutVerifyType)],
            ['TurboTrans+withTypeVerification', UIUtils.makeObserved(chinaUsingTurboTransWithVerifyType)],
          ])
        ],
        [
          'russia',
          new Map<SerializationTool, MemoryTestCase<ESObject>>([
            ['ohos.util.json', UIUtils.makeObserved(russiaUsingOhosUtilJson)],
            ['class-transformer', UIUtils.makeObserved(russiaUsingClassTrans)],
            ['quick-transformer', UIUtils.makeObserved(russiaUsingQuickTrans)],
            ['yyjson', UIUtils.makeObserved(russiaUsingYyjson)],
            ['TurboTrans', UIUtils.makeObserved(russiaUsingTurboTransWithoutVerifyType)],
            ['TurboTrans+withTypeVerification', UIUtils.makeObserved(russiaUsingTurboTransWithVerifyType)],
          ])
        ],
      ]
    );
  }

  @Computed
  get currentTestCase(): MemoryTestCase<ESObject> {
    this._currentTestCase?.afterTest?.();
    this.decodedObject = undefined;
    this.preparedForEncoding = false;
    this._currentTestCase = this.testCases.get(this.currentDataSet)!.get(this.currentTool)!;
    this._currentTestCase.beforeTest?.();
    return this._currentTestCase;
  }

  build() {
    Column() {
      this.buildDataSetsBlock();
      this.buildSerializationToolsBlock();
      this.buildButtonsBlock();
    }
    .width('100%')
    .height('100%')
    .alignItems(HorizontalAlign.Start)
    .padding({ left: 16 });
  }

  @Builder
  private buildDataSetsBlock(): void {
    Text($r('app.string.data_set'))
      .margin({ top: 16 });
    ForEach(
      this.dataSets,
      (dataSet: DataSet, index: number) => {
        Row() {
          Radio({ group: 'dataSet', value: dataSet })
            .checked(index === 0)
            .onChange(() => {
              this.currentDataSet = dataSet;
            });
          Text(dataSet);
        };
      },
      (dataSet: DataSet) => dataSet
    );
  }

  @Builder
  private buildSerializationToolsBlock(): void {
    Text($r('app.string.serialization_tool'))
      .margin({ top: 16 });
    ForEach(
      this.tools,
      (tool: SerializationTool, index: number) => {
        Row() {
          Radio({ group: 'serializationTool', value: tool })
            .checked(index === 0)
            .onChange(() => {
              this.currentTool = tool;
            });
          Text(tool);
        };
      },
      (tool: SerializationTool) => tool
    );
  }

  @Builder
  private buildButtonsBlock(): void {
    Row() {
      Button($r('app.string.prepare_for_serialization'))
        .onClick(() => {
          this.prepareEncodeTest();
        });

      Button($r('app.string.serialize'))
        .enabled(this.preparedForEncoding)
        .onClick(() => {
          this.performEncodeTest();
        });

      Button($r('app.string.deserialize'))
        .onClick(() => {
          this.performDecodeTest();
        });
    }
    .margin({ top: 16 })
    .width('100%')
    .justifyContent(FlexAlign.SpaceAround);
  }

  private prepareEncodeTest(): void {
    this.decodedObject = prepareEncodeTest(this.getUIContext().getHostContext()!, this.currentTestCase);
    this.preparedForEncoding = true;
  }

  private performEncodeTest(): void {
    if (!this.preparedForEncoding) {
      this.getUIContext()
        .getPromptAction()
        .showToast({ message: $r('app.string.test_case_is_not_prepared_for_serialization') });
      return;
    }
    encodeTest(this.currentTestCase, this.decodedObject!);
    this.decodedObject = undefined;
    this.preparedForEncoding = false;
  }

  private performDecodeTest(): void {
    decodeTest(this.getUIContext().getHostContext()!, this.currentTestCase);
  }
}
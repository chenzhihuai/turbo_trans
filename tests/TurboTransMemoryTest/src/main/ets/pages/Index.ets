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
  hugeUsingTurboTransWithoutVerifyType,
  location1UsingTurboTransWithoutVerifyType,
  location2UsingTurboTransWithoutVerifyType,
  smallUsingTurboTransWithoutVerifyType
} from '../testcase/TurboTransTestCasesWithoutVerifyType';
import {
  hugeUsingTurboTransWithVerifyType,
  location1UsingTurboTransWithVerifyType,
  location2UsingTurboTransWithVerifyType,
  smallUsingTurboTransWithVerifyType
} from '../testcase/TurboTransTestCasesWithVerifyType';
import { decodeTest, encodeTest, MemoryTestCase, prepareEncodeTest } from '../utils/MemoryTestScaffold';
import { UIUtils } from '@kit.ArkUI';
import {
  hugeUsingYyjson,
  location1UsingYyjson,
  location2UsingYyjson,
  smallUsingYyjson
} from '../testcase/YyjsonTestCases';
import {
  hugeUsingClassTrans,
  location1UsingClassTrans,
  location2UsingClassTrans,
  smallUsingClassTrans
} from '../testcase/ClassTransformerTestCases';
import {
  hugeUsingOhosUtilJson,
  location1UsingOhosUtilJson,
  location2UsingOhosUtilJson,
  smallUsingOhosUtilJson
} from '../testcase/OhosUtilJsonTestCases';
import {
  hugeUsingQuickTrans,
  location1UsingQuickTrans,
  location2UsingQuickTrans,
  smallUsingQuickTrans
} from '../testcase/QuickTransformerTestCases';
import { DataSet, SerializationTool } from 'performancetestsharedstuff';

@Entry
@ComponentV2
struct Index {
  private readonly dataSets: DataSet[] = ['small', 'huge', 'location1', 'location2'];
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
          'location1',
          new Map<SerializationTool, MemoryTestCase<ESObject>>([
            ['ohos.util.json', UIUtils.makeObserved(location1UsingOhosUtilJson)],
            ['class-transformer', UIUtils.makeObserved(location1UsingClassTrans)],
            ['quick-transformer', UIUtils.makeObserved(location1UsingQuickTrans)],
            ['yyjson', UIUtils.makeObserved(location1UsingYyjson)],
            ['TurboTrans', UIUtils.makeObserved(location1UsingTurboTransWithoutVerifyType)],
            ['TurboTrans+withTypeVerification', UIUtils.makeObserved(location1UsingTurboTransWithVerifyType)],
          ])
        ],
        [
          'location2',
          new Map<SerializationTool, MemoryTestCase<ESObject>>([
            ['ohos.util.json', UIUtils.makeObserved(location2UsingOhosUtilJson)],
            ['class-transformer', UIUtils.makeObserved(location2UsingClassTrans)],
            ['quick-transformer', UIUtils.makeObserved(location2UsingQuickTrans)],
            ['yyjson', UIUtils.makeObserved(location2UsingYyjson)],
            ['TurboTrans', UIUtils.makeObserved(location2UsingTurboTransWithoutVerifyType)],
            ['TurboTrans+withTypeVerification', UIUtils.makeObserved(location2UsingTurboTransWithVerifyType)],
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
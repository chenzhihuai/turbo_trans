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

import { HMRouter } from '@hadss/hmrouter';
import { CellGroup, NavBar, PageRouteConstants } from 'common';
import { AppGlobalState } from 'sampleentry/ets/model/state/AppGlobalState';
import { BatchUpdateOptions, StateManagerV2 } from '../../model/state/StateManagerV2';
import { LengthMetrics } from '@kit.ArkUI';

@HMRouter({ pageUrl: PageRouteConstants.COOPERATE_WITH_STATE_VARIABLE_V2_PAGE })
@ComponentV2
export default struct StateManagementV2Demo {
  @Local stateManager: StateManagerV2 = new StateManagerV2(this.getUIContext().getHostContext()!);
  @Local globalState: AppGlobalState = this.stateManager.getGlobalState();
  @Local showJsonDetails: boolean = false;
  @Local currentStateSnapshot: string = '';

  aboutToAppear(): void {
    this.updateStateSnapshot();
    // 恢复持久化状态
    this.restoreStateFromStorage();
  }

  build() {
    Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Stretch }) {
      NavBar({ title: $r("app.string.state_demo") });

      Scroll(){
        Column() {
          // 状态信息展示区域
          CellGroup({ title: '当前状态信息' }) {
            Column() {
              this.buildStateInfoSection();
            }
            .padding(12);
          };

          // JSON详情区域
          CellGroup({ title: 'JSON序列化详情' }) {
            Column() {
              Row() {
                Text('显示JSON详情')
                  .fontSize(16)
                  .layoutWeight(1);

                Toggle({ type: ToggleType.Switch, isOn: this.showJsonDetails })
                  .onChange((isOn: boolean) => {
                    this.showJsonDetails = isOn;
                  });
              }
              .width('100%')
              .padding({ top: 8, bottom: 8 });

              if (this.showJsonDetails) {
                Text(this.currentStateSnapshot)
                  .fontSize(12)
                  .fontColor($r('app.color.text_secondary'))
                  .padding(8)
                  .borderRadius(4)
                  .width('100%')
                  .maxLines(10)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })
                  .fontFamily('monospace');
              }
            }
            .width('100%')
            .padding(12);
          };

          // 按钮操作区域
          Flex({
            direction: FlexDirection.Column,
            alignItems: ItemAlign.Stretch,
            space: { main: LengthMetrics.vp(8) }
          }) {
            // 将当前状态序列化并保存到本地存储
            Button('持久化状态').onClick(() => {
              this.persistState();
            }).height($r('app.float.vp_40'));

            // 删除本地存储的状态数据
            Button('清除持久化状态').onClick(() => {
              this.clearPersistedState();
            }).height($r('app.float.vp_40'));

            // 将所有状态重置为初始值
            Button('重置为默认状态').onClick(() => {
              this.resetState();
            }).height($r('app.float.vp_40'));

            //从本地存储反序列化并恢复状态
            Button('恢复状态').onClick(() => {
              this.restoreStateFromStorage();
            }).height($r('app.float.vp_40'));

            // 一次性更新多个状态属性
            Button('批量状态更新').onClick(() => {
              this.performBatchUpdate();
            }).height($r('app.float.vp_40'));
          }.width('100%')
          .margin({ left: $r('app.float.vp_16') })
          .padding({ right: $r('app.float.vp_16'), top: $r('app.float.vp_16') });
        }
        .padding({ bottom: 20 })
        .backgroundColor($r('app.color.main_content_background'));
      }.scrollBar(BarState.Off)
    };
  }

  private updateStateSnapshot(): void {
    this.currentStateSnapshot = this.stateManager.exportStateAsJson();
  }

  private persistState(): void {
    this.stateManager.persistState();
    this.updateStateSnapshot();
  }

  private restoreStateFromStorage(): void {
    try {
      const success = this.stateManager.restoreState();
      if (success) {
        this.globalState = this.stateManager.getGlobalState();
      }
    } finally {
      this.updateStateSnapshot();
    }
  }

  private clearPersistedState(): void {
    this.stateManager.clearPersistedState();
    this.updateStateSnapshot();
  }

  private performBatchUpdate(): void {
    // 创建批量更新选项
    const updates: BatchUpdateOptions = {
      switchTab: (this.globalState.currentTab + 1) % 2,
      addActions: ['Batch update performed', 'Multiple properties changed']
    };

    // 设置用户偏好更新
    const prefUpdates: ESObject = {};
    prefUpdates['themeMode'] = this.globalState.userPreferences.themeMode === 'light' ? 'dark' : 'light';
    prefUpdates['fontSize'] = this.globalState.userPreferences.fontSize === 16 ? 18 : 16;
    updates.updatePreferences = prefUpdates;

    // 设置功能标志更新
    const flagUpdates: ESObject = {};
    flagUpdates['batch_update_demo'] = true;
    updates.setFeatureFlags = flagUpdates;

    this.stateManager.batchUpdateState(updates);
    this.globalState = this.stateManager.getGlobalState();
    this.updateStateSnapshot();
  }

  private resetState(): void {
    this.stateManager.resetToDefault();
    this.globalState = this.stateManager.getGlobalState();
    this.updateStateSnapshot();
  }

  @Builder
  private buildStateInfoSection() {
    Column({ space: 8 }) {
      // 应用版本信息
      Row() {
        Text('应用版本')
          .fontSize(14)
          .fontColor($r('app.color.text_primary'))
          .width(80);

        Text(': ')
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'));

        Text(this.globalState.appVersion)
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Start);
      }
      .width('100%')
      .alignItems(VerticalAlign.Center);

      // 当前Tab
      Row() {
        Text('当前Tab')
          .fontSize(14)
          .fontColor($r('app.color.text_primary'))
          .width(80);

        Text(': ')
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'));

        Text(this.globalState.currentTab.toString())
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Start);
      }
      .width('100%')
      .alignItems(VerticalAlign.Center);

      // 用户偏好信息
      Row() {
        Text('主题模式')
          .fontSize(14)
          .fontColor($r('app.color.text_primary'))
          .width(80);

        Text(': ')
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'));

        Text(this.globalState.userPreferences.themeMode)
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Start);
      }
      .width('100%')
      .alignItems(VerticalAlign.Center);

      Row() {
        Text('字体大小')
          .fontSize(14)
          .fontColor($r('app.color.text_primary'))
          .width(80);

        Text(': ')
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'));

        Text(`${this.globalState.userPreferences.fontSize}px`)
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Start);
      }
      .width('100%')
      .alignItems(VerticalAlign.Center);

      Row() {
        Text('语言')
          .fontSize(14)
          .fontColor($r('app.color.text_primary'))
          .width(80);

        Text(': ')
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'));

        Text(this.globalState.userPreferences.language)
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Start);
      }
      .width('100%')
      .alignItems(VerticalAlign.Center);

      // 状态统计 - 移除变量声明，直接使用计算结果
      Row() {
        Text('操作数量')
          .fontSize(14)
          .fontColor($r('app.color.text_primary'))
          .width(80);

        Text(': ')
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'));

        Text(this.globalState.getStateStats().actionsCount.toString())
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Start);
      }
      .width('100%')
      .alignItems(VerticalAlign.Center);

      Row() {
        Text('功能标志数')
          .fontSize(14)
          .fontColor($r('app.color.text_primary'))
          .width(80);

        Text(': ')
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'));

        Text(this.globalState.getStateStats().flagsCount.toString())
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Start);
      }
      .width('100%')
      .alignItems(VerticalAlign.Center);

      Row() {
        Text('临时标志数')
          .fontSize(14)
          .fontColor($r('app.color.text_primary'))
          .width(80);

        Text(': ')
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'));

        Text(this.globalState.getStateStats().temporaryFlagsCount.toString())
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Start);
      }
      .width('100%')
      .alignItems(VerticalAlign.Center);

      // 最后更新时间 - 移除变量声明，直接使用计算结果
      Row() {
        Text('最后更新')
          .fontSize(14)
          .fontColor($r('app.color.text_primary'))
          .width(80);

        Text(': ')
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'));

        Text(new Date(this.globalState.lastSyncTime).toLocaleString())
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Start);
      }
      .width('100%')
      .alignItems(VerticalAlign.Center);
    }
    .alignItems(HorizontalAlign.Start)
    .width('100%');
  }
}

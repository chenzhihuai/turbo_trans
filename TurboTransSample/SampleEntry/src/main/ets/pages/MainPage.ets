/*
 * Copyright (c) 2024-2025 Huawei Device Co., Ltd.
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

import { HMLifecycleState, HMRouter, HMRouterMgr } from '@hadss/hmrouter';
import { TabStateManager } from '../model/TabStateManager';
import { TabBarConfig, TabsMenuConstants } from 'common/src/main/ets/constants/TabsMenuConstants';
import BasicDemo from './BasicDemo';
import { BaseContainerStyles, PageRouteConstants } from 'common';
import AdvancedDemo from './AdvancedDemo';
import ProtobufBase from './ProtobufBase';
import ProtobufAdvanced from './ProtobufAdvanced';

@HMRouter({ pageUrl: PageRouteConstants.MAIN_PAGE })
@Component
export default struct MainPage {
  @State currentTabIndex: number = 0;
  @State tabsLoaded: boolean[] = [false, false]; // Tab内容懒加载标记
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private tabStateManager: TabStateManager = TabStateManager.getInstance();
  private scroller: Scroller = new Scroller();

  aboutToAppear(): void {
    HMRouterMgr.getCurrentLifecycleOwner()?.addObserver(HMLifecycleState.onBackPressed, () => this.handleBackPress());

    // 恢复Tab状态
    this.tabStateManager.restoreTabStates();
    this.currentTabIndex = this.tabStateManager.getCurrentTab();

    // 标记当前Tab为已加载
    this.tabsLoaded[this.currentTabIndex] = true;
  }

  aboutToDisappear(): void {
    // 保存Tab状态
    this.tabStateManager.persistTabStates();
  }

  @Builder
  TabBarBuilder(tabBarConfig: TabBarConfig) {
    Column() {
      SymbolGlyph(this.currentTabIndex === tabBarConfig.index ? tabBarConfig.iconSelected : tabBarConfig.iconNormal)
        .fontSize(24)
        .fontColor([this.currentTabIndex === tabBarConfig.index ? $r('app.color.tab_selected') :
          $r('app.color.tab_normal')])
        .margin({ bottom: 4 });

      Text(tabBarConfig.title)
        .fontSize(12)
        .fontColor(this.currentTabIndex === tabBarConfig.index ? $r('app.color.tab_selected') :
          $r('app.color.tab_normal'))
        .lineHeight(14);
    }
    .width('100%')
    .height(56)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center);
  }

  @Builder
  TabContentBuilder(index: number) {
    if (this.tabsLoaded[index]) {
      // 懒加载：仅在Tab被访问时才创建内容
      if (index === 0) {
        BasicDemo();
      } else if (index === 1) {
        AdvancedDemo();
      } else if (index === 2) {
        ProtobufBase();
      }else if (index === 3) {
        ProtobufAdvanced();
      }
    } else {
      // 占位符，显示加载状态
      Column() {
        Text($r('app.string.loading_state'))
          .fontSize(16)
          .fontColor($r('app.color.load_font'));
      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Center);
    }
  }

  build() {
    Column() {
      Tabs({
        index: this.currentTabIndex,
        barPosition: BarPosition.End
      }) {
        TabContent() {
          Stack({ alignContent: Alignment.Top }) {
            Column() {
              Scroll(this.scroller) {
                this.TabContentBuilder(0);
              }
              .scrollBar(BarState.Off)
              .padding({ top: 78, bottom: 56 })
              .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.BOTTOM]);
            };

            Column() {
              Text($r('app.string.main_title'))
                .fontSize(24)
                .fontWeight(FontWeight.Bold)
                .align(Alignment.Bottom)
                .padding({ left: 20, right: 20, bottom: 12 })
                .height($r('app.string.title_height'))
                .width('100%')
                .backdropBlur(20);
            }
            .height($r('app.string.title_height'))
            .width('100%')
            .backgroundColor($r('app.color.main_content_background'))
            .opacity(0.9)
            .alignItems(HorizontalAlign.Start);
          }
          .height('100%');
        }
        .tabBar(this.TabBarBuilder(TabsMenuConstants.MAIN_PAGE_TABS[0]))
        .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.BOTTOM]);

        TabContent() {
          Column() {
            Text($r('app.string.main_title'))
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .align(Alignment.Bottom)
              .padding({ left: 20, right: 20, bottom: 12 })
              .height($r('app.string.title_height'))
              .width('100%')
              .backgroundColor($r('app.color.main_content_background'));

            Column() {
              this.TabContentBuilder(1);
            }
            .backgroundColor($r('app.color.main_content_background'))
            .height('100%');
          }.height('100%');
        }
        .tabBar(this.TabBarBuilder(TabsMenuConstants.MAIN_PAGE_TABS[1]));

        TabContent() {
          Column() {
            Text($r('app.string.main_title'))
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .align(Alignment.Bottom)
              .padding({ left: 20, right: 20, bottom: 12 })
              .height($r('app.string.title_height'))
              .width('100%')
              .backgroundColor($r('app.color.main_content_background'));

            Column() {
              this.TabContentBuilder(2);
            }
            .backgroundColor($r('app.color.main_content_background'))
            .height('100%');
          }.height('100%');
        }
        .tabBar(this.TabBarBuilder(TabsMenuConstants.MAIN_PAGE_TABS[2]));

        TabContent() {
          Column() {
            Text($r('app.string.main_title'))
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .align(Alignment.Bottom)
              .padding({ left: 20, right: 20, bottom: 12 })
              .height($r('app.string.title_height'))
              .width('100%')
              .backgroundColor($r('app.color.main_content_background'));

            Column() {
              this.TabContentBuilder(3);
            }
            .backgroundColor($r('app.color.main_content_background'))
            .height('100%');
          }.height('100%');
        }
        .tabBar(this.TabBarBuilder(TabsMenuConstants.MAIN_PAGE_TABS[3]));
      }
      .width('100%')
      .height('100%')
      .barOverlap(true)
      .barBackgroundColor('rgba(241, 243, 245, 0.1)')
      .barBackgroundBlurStyle(BlurStyle.Thin)
      .scrollable(false) // 禁用滑动切换，提升性能
      .animationDuration(0)
      .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.BOTTOM])
      .onChange((index: number) => {
        this.handleTabSwitch(index);
      })
      .onKeyEvent((event: KeyEvent) => {
        // 处理返回键
        if (event.keyCode === 2012 && event.type === KeyType.Down) {
          return this.handleBackPress();
        }
        return false;
      });
    }
    .width('100%')
    .height('100%')
    .attributeModifier(this.baseContainerStyles)
    .backgroundColor($r('app.color.main_content_background'))
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM]);
  }

  /**
   * 处理Tab切换逻辑
   * @param index Tab索引
   */
  private handleTabSwitch(index: number): void {
    if (this.currentTabIndex === index) {
      return; // 如果点击的是当前Tab，不进行任何操作
    }

    // 保存当前Tab状态
    this.tabStateManager.setCurrentTab(this.currentTabIndex);

    // 切换到新Tab
    this.currentTabIndex = index;
    this.tabStateManager.setCurrentTab(index);

    // 懒加载：标记新Tab为已加载
    if (!this.tabsLoaded[index]) {
      this.tabsLoaded[index] = true;
    }
  }

  /**
   * 处理返回键逻辑
   */
  private handleBackPress(): boolean {
    // 检查当前是否在Tab根页面
    const currentRoute = this.tabStateManager.getTabRootPage(this.currentTabIndex);
    const isAtRoot = this.tabStateManager.isTabRootPage(currentRoute);

    if (isAtRoot) {
      // 如果在Tab根页面，退出Tabs场景
      HMRouterMgr.popAsync();
      return true;
    } else {
      // 如果在Tab内的二级页面，返回到Tab根页面
      HMRouterMgr.popAsync();
      return true;
    }
  }
}
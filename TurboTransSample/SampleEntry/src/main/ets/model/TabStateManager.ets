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
import { TabsMenuConstants } from "common/src/main/ets/constants/TabsMenuConstants";


/**
 * Tab栈状态接口
 */
interface TabStackState {
  tabIndex: number;
  pageStack: string[];
  paramStack: ESObject[];
  currentPage: string;
}

/**
 * Tab状态管理器
 * 负责管理Tab切换时的状态保存和恢复
 */
export class TabStateManager {
  private static instance: TabStateManager = new TabStateManager();
  private tabStacks: Map<number, TabStackState> = new Map();
  private currentTab: number = 0;

  /**
   * 获取单例实例
   */
  public static getInstance(): TabStateManager {
    return TabStateManager.instance;
  }

  /**
   * 获取当前Tab索引
   */
  public getCurrentTab(): number {
    return this.currentTab;
  }

  /**
   * 设置当前Tab索引
   */
  public setCurrentTab(tabIndex: number): void {
    this.currentTab = tabIndex;
  }

  /**
   * 保存指定Tab的栈状态
   * @param tabIndex Tab索引
   * @param pageStack 页面栈
   * @param paramStack 参数栈
   * @param currentPage 当前页面
   */
  public saveTabStack(
    tabIndex: number,
    pageStack: string[],
    paramStack: ESObject[],
    currentPage: string
  ): void {
    const state: TabStackState = {
      tabIndex,
      pageStack: [...pageStack],
      paramStack: [...paramStack],
      currentPage
    };

    this.tabStacks.set(tabIndex, state);
  }

  /**
   * 获取指定Tab的栈状态
   * @param tabIndex Tab索引
   * @returns Tab栈状态或null
   */
  public getTabStack(tabIndex: number): TabStackState | null {
    return this.tabStacks.get(tabIndex) || null;
  }

  /**
   * 清除指定Tab的栈状态
   * @param tabIndex Tab索引
   */
  public clearTabStack(tabIndex: number): void {
    this.tabStacks.delete(tabIndex);
  }

  /**
   * 清除所有Tab状态
   */
  public clearAllTabStacks(): void {
    this.tabStacks.clear();
  }

  /**
   * 获取Tab的根页面URL
   * @param tabIndex Tab索引
   * @returns 根页面URL
   */
  public getTabRootPage(tabIndex: number): ResourceStr {
    return TabsMenuConstants.MAIN_PAGE_TABS[tabIndex].title || $r('app.string.basic_demo')
  }

  /**
   * 判断页面是否为Tab根页面
   * @param pageUrl 页面URL
   * @returns 是否为Tab根页面
   */
  public isTabRootPage(pageUrl: ResourceStr): boolean {
    const rootPages = [
      $r('app.string.tab_basic_demo'),
      $r('app.string.tab_integrated_demo'),
      $r('app.string.tab_advanced_demo'),
    ];
    return rootPages.includes(pageUrl as Resource);
  }

  /**
   * 持久化Tab状态到本地存储
   */
  public persistTabStates(): void {
    try {
      const statesData = JSON.stringify(Array.from(this.tabStacks.entries()));
      AppStorage.setOrCreate('tabStackStates', statesData);
      AppStorage.setOrCreate('currentTabIndex', this.currentTab);
    } catch (error) {
      console.error('Failed to persist tab states:', error);
    }
  }

  /**
   * 从本地存储恢复Tab状态
   */
  public restoreTabStates(): void {
    try {
      const statesData = AppStorage.get<string>('tabStackStates');
      if (statesData) {
        const statesArray = JSON.parse(statesData) as Array<[number, TabStackState]>;
        this.tabStacks = new Map(statesArray);
      }

      const currentTabIndex = AppStorage.get<number>('currentTabIndex');
      if (currentTabIndex !== undefined) {
        this.currentTab = currentTabIndex;
      }
    } catch (error) {
      console.error('Failed to restore tab states:', error);
      this.clearAllTabStacks();
    }
  }
}
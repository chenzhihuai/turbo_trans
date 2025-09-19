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

import { Serializable, SerialName, Transient } from '@hadss/hmserialization-core';
import { UserPreferences } from './UserPreferences';

export interface StateStats {
  actionsCount: number;
  flagsCount: number;
  temporaryFlagsCount: number;
  lastUpdateTime: string;
}

@Serializable()
@ObservedV2
export class AppGlobalState {
  @SerialName({ name: 'app_version' })
  @Trace appVersion: string;
  @SerialName({ name: 'user_preferences' })
  @Trace userPreferences: UserPreferences = new UserPreferences();
  @SerialName({ name: 'ui_current_tab' })
  @Trace currentTab: number;
  @SerialName({ name: 'recent_actions' })
  @Trace recentActions: string[] = [];
  @SerialName({ name: 'is_first_launch' })
  @Trace isFirstLaunch: boolean;
  @SerialName({ name: 'last_sync_time' })
  @Trace lastSyncTime: string = new Date().toISOString();
  // 临时状态，不持久化
  @Transient()
  @Trace isOnline: boolean = true;
  @Transient()
  @Trace temporaryFlags: Set<string> = new Set();
  @Transient()
  @Trace currentOperation: string | null = null;

  constructor(
    appVersion: string = '1.0.0',
    currentTab: number = 0,
    isFirstLaunch: boolean = true,
    userPreferences?: UserPreferences
  ) {
    this.appVersion = appVersion;
    this.userPreferences ?? userPreferences;
    this.currentTab = currentTab;
    this.isFirstLaunch = isFirstLaunch;
  }

  getStateStats(): StateStats {
    const stats: StateStats = {
      actionsCount: this.recentActions.length,
      flagsCount: 0,
      temporaryFlagsCount: this.temporaryFlags.size,
      lastUpdateTime: this.lastSyncTime
    };
    return stats;
  }

  setFeatureFlag(flagName: string, enabled: boolean): void {
    this.addRecentAction(`Feature '${flagName}' ${enabled ? 'enabled' : 'disabled'}`);
    this.updateSyncTime();
  }

  switchToTab(tabIndex: number): void {
    this.currentTab = tabIndex;
    this.addRecentAction(`Switch to tab ${tabIndex}`);
    this.updateSyncTime();
  }

  addRecentAction(action: string): void {
    this.recentActions.unshift(action);
    // 只保留最近10个操作
    if (this.recentActions.length > 10) {
      this.recentActions = this.recentActions.slice(0, 10);
    }
    this.updateSyncTime();
  }

  private updateSyncTime(): void {
    this.lastSyncTime = new Date().toISOString();
  }
}


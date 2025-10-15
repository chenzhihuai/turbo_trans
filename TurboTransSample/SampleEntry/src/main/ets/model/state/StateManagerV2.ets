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

import { preferences } from '@kit.ArkData';
import { TJSON } from '@hadss/turbo-trans-json';
import { AppGlobalState, StateStats } from 'sampleentry/ets/model/state/AppGlobalState';
import { UserPreferences } from 'sampleentry/ets/model/state/UserPreferences';
import { common } from '@kit.AbilityKit';

export interface StateSnapshot {
  json: string;
  size: number;
  stats: StateStats;
}

export interface BatchUpdateOptions {
  switchTab?: number;
  updatePreferences?: Partial<UserPreferences>;
  setFeatureFlags?: Record<string, boolean>;
  addActions?: string[];
}

export class StateManagerV2 {
  private globalState: AppGlobalState;
  private preferencesStore: preferences.Preferences | null = null;
  private readonly PREFS_NAME = 'app_global_state';
  private readonly STATE_KEY = 'serialized_state';
  private context: common.BaseContext

  constructor(context: common.BaseContext) {
    this.context = context
    this.globalState = new AppGlobalState();
    this.initPreferences();
  }

  public getGlobalState(): AppGlobalState {
    return this.globalState;
  }

  public persistState(): boolean {
    try {
      if (!this.preferencesStore) {
        this.initPreferences();
        if (!this.preferencesStore) {
          throw new Error('Preferences store not available');
        }
      }

      // 使用序列化库将状态转换为JSON
      const serializedState: string = TJSON.encodeToString(this.globalState);

      // 保存到首选项
      this.preferencesStore.putSync(this.STATE_KEY, serializedState);
      this.preferencesStore.flushSync();

      console.info('State persisted successfully');
      this.globalState.addRecentAction('State persisted to storage');

      return true;
    } catch (error) {
      console.error('Failed to persist state:', error);
      this.globalState.addRecentAction(`Failed to persist state: ${error.message}`);
      return false;
    }
  }

  public restoreState(): boolean {
    try {
      if (!this.preferencesStore) {
        this.initPreferences();
        if (!this.preferencesStore) {
          throw new Error('Preferences store not available');
        }
      }

      const serializedState = this.preferencesStore.getSync(this.STATE_KEY, '') as string;

      if (serializedState) {
        // 使用序列化库从JSON恢复状态
        const restoredState = TJSON.decodeFromString<AppGlobalState>(serializedState, AppGlobalState);
        this.globalState = restoredState;

        console.info('State restored successfully');
        this.globalState.addRecentAction('State restored from storage');

        return true;
      } else {
        console.info('No saved state found, using default state');
        this.globalState.addRecentAction('No saved state found, initialized with defaults');
        return false;
      }
    } catch (error) {
      console.error('Failed to restore state:', error);
      this.globalState.addRecentAction(`Failed to restore state: ${error.message}`);
      // 恢复失败时保持当前状态
      return false;
    }
  }

  public clearPersistedState(): boolean {
    try {
      if (!this.preferencesStore) {
        this.initPreferences();
        if (!this.preferencesStore) {
          throw new Error('Preferences store not available');
        }
      }

      this.preferencesStore.deleteSync(this.STATE_KEY);
      this.preferencesStore.flushSync();

      console.info('Persisted state cleared');
      this.globalState.addRecentAction('Persisted state cleared');

      return true;
    } catch (error) {
      console.error('Failed to clear persisted state:', error);
      this.globalState.addRecentAction(`Failed to clear state: ${error.message}`);
      return false;
    }
  }

  public resetToDefault(): void {
    this.globalState = new AppGlobalState();
    this.globalState.addRecentAction('State reset to defaults');
    console.info('State reset to default values');
  }

  public exportStateAsJson(): string {
    try {
      const serializedState: string = TJSON.encodeToString(this.globalState);
      this.globalState.addRecentAction('State exported as JSON');
      return serializedState;
    } catch (error) {
      console.error('Failed to export state as JSON:', error);
      this.globalState.addRecentAction(`Failed to export state: ${error.message}`);
      return '';
    }
  }

  public batchUpdateState(updates: BatchUpdateOptions): void {
    this.globalState.currentOperation = 'Performing batch update...';

    try {
      if (updates.switchTab !== undefined) {
        this.globalState.switchToTab(updates.switchTab);
      }

      if (updates.updatePreferences) {
        const prefs = this.globalState.userPreferences;
        // 手动复制属性以避免Object.assign
        const updatePrefs = updates.updatePreferences;
        if (updatePrefs.themeMode !== undefined) {
          prefs.themeMode = updatePrefs.themeMode;
        }
        if (updatePrefs.language !== undefined) {
          prefs.language = updatePrefs.language;
        }
        if (updatePrefs.autoSync !== undefined) {
          prefs.autoSync = updatePrefs.autoSync;
        }
        if (updatePrefs.enableNotifications !== undefined) {
          prefs.enableNotifications = updatePrefs.enableNotifications;
        }
      }

      if (updates.setFeatureFlags) {
        // 手动遍历属性以避免for..in和hasOwnProperty
        const flags = updates.setFeatureFlags;
        // 直接设置已知的功能标志
        if (flags['batch_update_demo'] !== undefined) {
          this.globalState.setFeatureFlag('batch_update_demo', flags['batch_update_demo']);
        }
        if (flags['experimental_ui'] !== undefined) {
          this.globalState.setFeatureFlag('experimental_ui', flags['experimental_ui']);
        }
      }

      if (updates.addActions) {
        updates.addActions.forEach(action => {
          this.globalState.addRecentAction(action);
        });
      }

      this.globalState.currentOperation = null;
      this.globalState.addRecentAction('Batch update completed');
    } catch (error) {
      this.globalState.currentOperation = null;
      this.globalState.addRecentAction(`Batch update failed: ${error.message}`);
    }
  }

  private initPreferences(): void {
    try {
      this.preferencesStore = preferences.getPreferencesSync(this.context, {name: this.PREFS_NAME});
    } catch (error) {
      console.error('Failed to initialize preferences:', error);
    }
  }
}
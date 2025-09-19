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

import { Serializable, SerialName } from '@hadss/hmserialization-core';

export enum ThemeMode {
  LIGHT = 'light',
  DARK = 'dark',
  AUTO = 'auto'
}

@Serializable()
@ObservedV2
export class UserPreferences {
  @SerialName({ name: 'theme_mode' })
  @Trace themeMode: string;
  @SerialName({ name: 'font_size' })
  @Trace fontSize: number;
  @SerialName({ name: 'language' })
  @Trace language: string;
  @SerialName({ name: 'enable_notifications' })
  @Trace enableNotifications: boolean;
  @SerialName({ name: 'auto_sync' })
  @Trace autoSync: boolean;
  @SerialName({ name: 'privacy_mode' })
  @Trace privacyMode: boolean;
  @SerialName({ name: 'last_updated' })
  @Trace lastUpdated: string = new Date().toISOString();

  constructor(
    themeMode: string = ThemeMode.AUTO,
    fontSize: number = 16,
    language: string = 'zh-CN',
    enableNotifications: boolean = true,
    autoSync: boolean = true,
    privacyMode: boolean = false
  ) {
    this.themeMode = themeMode;
    this.fontSize = fontSize;
    this.language = language;
    this.enableNotifications = enableNotifications;
    this.autoSync = autoSync;
    this.privacyMode = privacyMode;
  }
}

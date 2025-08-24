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

import { hilog } from '@kit.PerformanceAnalysisKit';
import { SampleConstants } from '../constants/SampleConstants';

/**
 * Hilog tag used in this page.
 */
const TAG = 'index page';

@Entry
@Component
struct Index {
  build() {
    Column({ space: 10 }) {
      Button('Manual register example')
        .onClick(() => this.pushUrl('pages/ManualRegisterExample'));

      Button('Generic serialization example')
        .onClick(() => this.pushUrl('pages/GenericSerializationExample'));

      Button('@Required Example')
        .onClick(() => this.pushUrl('pages/RequiredExample'));

      Button('JsonNodeTest')
        .onClick(() => this.pushUrl('pages/JsonNodeTest'));

      Button('Polymorphic Example')
        .onClick(() => this.pushUrl('pages/PolymorphicExample'));

      Button('Union type Example')
        .onClick(() => this.pushUrl('pages/UnionTypeExample'));
    }
    .height('100%')
    .width('100%');
  }

  async pushUrl(url: string): Promise<void> {
    try {
      await this.getUIContext().getRouter().pushUrl({ url: url });
      hilog.info(SampleConstants.DOMAIN, TAG, `push url success: ${url}`);
    } catch (e) {
      hilog.error(SampleConstants.DOMAIN, TAG, `push url failed: ${e}`);
    }
  }
}
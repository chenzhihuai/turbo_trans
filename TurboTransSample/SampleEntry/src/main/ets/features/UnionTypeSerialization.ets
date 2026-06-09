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
import { TJSON } from '@hadss/turbo-trans-json';
import { BaseContainerStyles, CaseDescriptor, CodePreviewer, LogContainer, NavBar, PageRouteConstants } from 'common';
import { CoerceInputValuesModel } from 'sampleentry/ets/model/UnionType/CoerceInputValuesModel';

@HMRouter({ pageUrl: PageRouteConstants.UNION_TYPE_PAGE })
@Component
export default struct PolymorphicSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '联合类型序列化';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  private buildLogString(): void {
    const model = new CoerceInputValuesModel(29);
    model.cool = 10_000_000_000_000_100n;

    const encoded1 = TJSON.toString(model, CoerceInputValuesModel);
    const decoded1 = TJSON.fromString<CoerceInputValuesModel>(encoded1, CoerceInputValuesModel);

    model.cool = false;
    const encoded2 = TJSON.toString(model, CoerceInputValuesModel);
    const decoded2 = TJSON.fromString<CoerceInputValuesModel>(encoded2, CoerceInputValuesModel);

    this.logString = `序列化(cool属性类型为bigint):\n` +
      `${encoded1}\n\n` +
      `反序列化, cool属性值为:\n` +
      `${decoded1.cool}\n\n` +
      `序列化(cool属性类型为bool):\n` +
      `${encoded2}\n\n` +
      `反序列化, cool属性值为:\n` +
      `${decoded2.cool}`;
  }

  build() {
    Flex({
      direction: FlexDirection.Column,
      justifyContent: FlexAlign.Start,
      alignItems: ItemAlign.Stretch,
    }) {
      NavBar({ title: this.title });
      CaseDescriptor({
        desc: this.title
      });
      CodePreviewer({
        title: $r('app.string.object_structure'),
        code: this.buildMyCode()
      });
      LogContainer({ logString: this.logString });
    }
    .attributeModifier(this.baseContainerStyles);
  }

  private buildMyCode(): string {
    return '// 对象1, cool属性类型为bigint\n' +
      'model1: {\n' +
      '    name: "default value",\n' +
      '    age: 29,\n' +
      '    habit: Habit.HAVE_FUN,\n' +
      '    cool: 10_000_000_000_000_100n\n' +
      '}\n\n' +
      '// 对象2, cool属性类型为boolean\n' +
      'model2: {\n' +
      '    name: "default value",\n' +
      '    age: 29,\n' +
      '    habit: Habit.HAVE_FUN,\n' +
      '    cool: false\n' +
      '}';
  }
}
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
import { SendablePerson } from 'sampleentry/ets/model/SendablePerson';
import { collections } from '@kit.ArkTS';

@HMRouter({ pageUrl: PageRouteConstants.ITSENDABLE_PAGE })
@Component
export default struct ITSendableSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = 'ITSendable序列化';
  private description: string = '对于Sendable类, 可以令其实现ITSendable接口, 来使用序列化功能';
  @State logString: string = '';

  aboutToAppear(): void {
    this.buildLogString();
  }

  private buildLogString(): void {
    const model = new SendablePerson('Hello World', 25, true, new collections.Array('Running', 'Swimming'));

    const encoded = TJSON.toString(model, SendablePerson);
    const decoded = TJSON.fromString<SendablePerson>(encoded, SendablePerson);

    this.logString = `序列化:\n` +
      `${encoded}\n\n` +
      `反序列化, name属性值为:\n` +
      `${decoded.name}\n` +
      `反序列化, age属性值为:\n` +
      `${decoded.age}\n` +
      `反序列化, gender属性值为:\n` +
      `${decoded.gender}\n` +
      `反序列化, likes属性值为:\n` +
      `${decoded.likes}`;
  }

  build() {
    Flex({
      direction: FlexDirection.Column,
      justifyContent: FlexAlign.Start,
      alignItems: ItemAlign.Stretch,
    }) {
      NavBar({ title: this.title });
      CaseDescriptor({
        desc: this.description
      });
      CodePreviewer({
        title: $r('app.string.object_creation'),
        code: this.buildMyCode()
      });
      LogContainer({ logString: this.logString });
    }
    .attributeModifier(this.baseContainerStyles);
  }

  private buildMyCode(): string {
    return 'import { collections } from \'@kit.ArkTS\';\n' +
      'import { SerializationConfig } from \'@hadss/turbo-trans-core\';\n' +
      '\n' +
      '// 类型定义, 令Sendable类实现ITSendable接口\n' +
      '@Sendable\n' +
      'class SendablePerson implements ITSendable {\n' +
      '    public name: string;\n' +
      '    public age: number;\n' +
      '    public gender: boolean;\n' +
      '    public likes: collections.Array<string>;\n' +
      '    // 省略了构造器\n' +
      '}\n' +
      '\n' +
      '// 配置对象\n' +
      'const SendablePersonSerializationConfig: SerializationConfig<SendablePerson> = {\n' +
      '    properties: [\n' +
      '        [\'name\', { serialName: \'prop_name\' }],\n' +
      '        [\'age\', { serialName: \'prop_age\' }]\n' +
      '    ]\n' +
      '}\n' +
      '\n' +
      '// 对象创建\n' +
      'sendablePerson: {\n' +
      '    name: \'Hello World\',\n' +
      '    age: 25,\n' +
      '    gender: true,\n' +
      '    likes: new collections.Array(\'Running\', \'Swimming\')\n' +
      '}';
  }
}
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
import { ITJSON, json } from '@hadss/turbo-trans-json';
import { BaseContainerStyles, CaseDescriptor, CodePreviewer, LogContainer, NavBar, PageRouteConstants } from 'common';
import { Child } from 'sampleentry/ets/model/polymorphic/Child';
import { Grandchild } from 'sampleentry/ets/model/polymorphic/Grandchild';
import { Root } from 'sampleentry/ets/model/polymorphic/Root';
import { serializersModule } from '@hadss/turbo-trans-core';

@HMRouter({ pageUrl: PageRouteConstants.POLYMORPHIC_PAGE })
@Component
export default struct PolymorphicSerialization {
  private baseContainerStyles: BaseContainerStyles = new BaseContainerStyles();
  private title: string = '多态序列化';
  private readonly tjson: ITJSON = this.buildTjson();
  @State logString: string = '';

  private buildTjson(): ITJSON {
    return json({
      serializersModule: serializersModule(builder => {
        builder.polymorphic(Root, Child);
        builder.polymorphic(Child, Grandchild);
      })
    });
  }

  aboutToAppear(): void {
    this.buildLogString();
  }

  private buildLogString(): void {
    const root = new Root(true);
    const child = new Child(false, 100);
    const grandchild = new Grandchild(true, 200, 'Hello world!');

    const encodedRoot = this.tjson.toString(root, Root);
    const encodedChild = this.tjson.toString(child, Root);
    const encodedGrandchild = this.tjson.toString(grandchild, Root);

    const decodedRoot = this.tjson.fromString<Root>(encodedRoot, Root);
    const decodedChild = this.tjson.fromString<Root>(encodedChild, Root);
    const decodedGrandchild = this.tjson.fromString<Root>(encodedGrandchild, Root);

    this.logString = `使用Root类型多态序列化:\n` +
      `root:\n` +
      `${encodedRoot}\n` +
      `child:\n` +
      `${encodedChild}\n` +
      `grandchild:\n` +
      `${encodedGrandchild}\n\n` +
      `使用Root类型多态反序列化:\n` +
      `root:\n` +
      `${JSON.stringify(decodedRoot)}\n` +
      `child:\n` +
      `${JSON.stringify(decodedChild)}\n` +
      `grandchild:\n` +
      `${JSON.stringify(decodedGrandchild)}\n`;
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
    return 'root: {\n' +
      '    rootProperty: true\n' +
      '}\n' +
      'child: {\n' +
      '    rootProperty: false,\n' +
      '    childProperty: 100\n' +
      '}\n' +
      'grandchild: {\n' +
      '    rootProperty: true,\n' +
      '    childProperty: 200,\n' +
      '    grandchildProperty: "Hello world!"\n' +
      '}';
  }
}
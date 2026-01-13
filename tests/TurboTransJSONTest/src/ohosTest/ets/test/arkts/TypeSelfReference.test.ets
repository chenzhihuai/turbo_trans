/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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
import { TypeKey } from '@hadss/turbo-trans-core';
import { TJSON } from '@hadss/turbo-trans-json';
import { describe, expect, it } from '@ohos/hypium';
import {
  Message,
  NestedTreeNode,
  TreeNode,
  TreeNodeTreeNode,
  TypeCircularReferenceModelA,
  TypeCircularReferenceModelB
} from 'turbotransjsontest/ets/model/selfreference/TypeSelfReferenceModel';

/**
 * @brief Type self-reference test.
 */
export default function TypeSelfReferenceTest() {
  describe('TypeSelfReferenceTest', () => {
    const tjson = TJSON;

    it('encodeAndDecodeMessage', 0, () => {
      const message0 = new Message(0, undefined);
      const message1 = new Message(1, undefined);
      const message2 = new Message(2, undefined);
      const message3 = new Message(3, undefined);
      message0.next = message1;
      message1.next = message2;
      message2.next = message3;

      const encoded = tjson.toString(message0);
      const decodedMessage0 = tjson.fromString<Message>(encoded, Message);

      expect(decodedMessage0.what).assertEqual(0);
      expect(decodedMessage0.next).not().assertEqual(undefined);

      const decodedMessage1 = decodedMessage0.next!;
      expect(decodedMessage1.what).assertEqual(1);
      expect(decodedMessage1.next).not().assertEqual(undefined);

      const decodedMessage2 = decodedMessage1.next!;
      expect(decodedMessage2.what).assertEqual(2);
      expect(decodedMessage2.next).not().assertEqual(undefined);

      const decodedMessage3 = decodedMessage2.next!;
      expect(decodedMessage3.what).assertEqual(3);
      expect(decodedMessage3.next).assertEqual(undefined);
    });

    it('encodeAndDecodeTreeNode<string>', 0, () => {
      const node0 = new TreeNode<string>(0, 'node 0', []);
      const node1 = new TreeNode<string>(1, 'node 1', []);
      const node2 = new TreeNode<string>(2, 'node 2', []);
      const node3 = new TreeNode<string>(3, 'node 3', []);
      node0.child.push(node1, node2);
      node1.child.push(node3);

      const typeKey: TypeKey = { classKey: TreeNode, genericTypes: ['string'] };
      const encoded = tjson.toString(node0, typeKey);
      const decodedNode0 = tjson.fromString<TreeNode<string>>(encoded, typeKey);

      expect(decodedNode0.id).assertEqual(0);
      expect(decodedNode0.value).assertEqual('node 0');
      expect(decodedNode0.child.length).assertEqual(2);

      const decodedNode1 = decodedNode0.child[0];
      expect(decodedNode1.id).assertEqual(1);
      expect(decodedNode1.value).assertEqual('node 1');
      expect(decodedNode1.child.length).assertEqual(1);

      const decodedNode2 = decodedNode0.child[1];
      expect(decodedNode2.id).assertEqual(2);
      expect(decodedNode2.value).assertEqual('node 2');
      expect(decodedNode2.child.length).assertEqual(0);

      const decodedNode3 = decodedNode1.child[0];
      expect(decodedNode3.id).assertEqual(3);
      expect(decodedNode3.value).assertEqual('node 3');
      expect(decodedNode3.child.length).assertEqual(0);
    });

    it('encodeAndDecodeTreeNode<TreeNode<TreeNode<TreeNode<TreeNode<string>>>>>', 0, () => {
      const node0 = new TreeNode<string>(0, 'node 0', []);
      const node1 = new TreeNode<string>(1, 'node 1', []);
      const node2 = new TreeNode<string>(2, 'node 2', []);
      const node3 = new TreeNode<string>(3, 'node 3', []);

      const node10 = new TreeNode<TreeNode<string>>(10, node0, []);
      const node11 = new TreeNode<TreeNode<string>>(11, node1, []);
      const node12 = new TreeNode<TreeNode<string>>(12, node2, []);
      const node13 = new TreeNode<TreeNode<string>>(13, node3, []);

      const node110 = new TreeNode<TreeNode<TreeNode<string>>>(110, node10, []);
      const node111 = new TreeNode<TreeNode<TreeNode<string>>>(111, node11, []);
      const node112 = new TreeNode<TreeNode<TreeNode<string>>>(112, node12, []);
      const node113 = new TreeNode<TreeNode<TreeNode<string>>>(113, node13, []);

      const node1110 = new TreeNode<TreeNode<TreeNode<TreeNode<string>>>>(1110, node110, []);
      const node1111 = new TreeNode<TreeNode<TreeNode<TreeNode<string>>>>(1111, node111, []);
      const node1112 = new TreeNode<TreeNode<TreeNode<TreeNode<string>>>>(1112, node112, []);
      const node1113 = new TreeNode<TreeNode<TreeNode<TreeNode<string>>>>(1113, node113, []);

      const node11110 = new TreeNode<TreeNode<TreeNode<TreeNode<TreeNode<string>>>>>(11110, node1110, []);
      const node11111 = new TreeNode<TreeNode<TreeNode<TreeNode<TreeNode<string>>>>>(11111, node1111, []);
      const node11112 = new TreeNode<TreeNode<TreeNode<TreeNode<TreeNode<string>>>>>(11112, node1112, []);
      const node11113 = new TreeNode<TreeNode<TreeNode<TreeNode<TreeNode<string>>>>>(11113, node1113, []);

      node11110.child.push(node11111, node11112);
      node11111.child.push(node11113);

      const typeKey: TypeKey = {
        classKey: TreeNode,
        genericTypes: [{
          classKey: TreeNode,
          genericTypes: [{
            classKey: TreeNode,
            genericTypes: [{
              classKey: TreeNode,
              genericTypes: [{
                classKey: TreeNode,
                genericTypes: ['string']
              }]
            }]
          }]
        }]
      };
      const encoded = tjson.toString(node11110, typeKey);
      const decodedNode11110 =
        tjson.fromString<TreeNode<TreeNode<TreeNode<TreeNode<TreeNode<string>>>>>>(encoded, typeKey);

      expect(decodedNode11110.id).assertEqual(11110);
      expect(decodedNode11110.value.id).assertEqual(1110);
      expect(decodedNode11110.value.value.id).assertEqual(110);
      expect(decodedNode11110.value.value.value.id).assertEqual(10);
      expect(decodedNode11110.value.value.value.value.id).assertEqual(0);
      expect(decodedNode11110.value.value.value.value.value).assertEqual('node 0');
      expect(decodedNode11110.value.value.value.value.child.length).assertEqual(0);
      expect(decodedNode11110.value.value.value.child.length).assertEqual(0);
      expect(decodedNode11110.value.value.child.length).assertEqual(0);
      expect(decodedNode11110.value.child.length).assertEqual(0);
      expect(decodedNode11110.child.length).assertEqual(2);

      const decodedNode11111 = decodedNode11110.child[0];
      expect(decodedNode11111.id).assertEqual(11111);
      expect(decodedNode11111.value.id).assertEqual(1111);
      expect(decodedNode11111.value.value.id).assertEqual(111);
      expect(decodedNode11111.value.value.value.id).assertEqual(11);
      expect(decodedNode11111.value.value.value.value.id).assertEqual(1);
      expect(decodedNode11111.value.value.value.value.value).assertEqual('node 1');
      expect(decodedNode11111.value.value.value.value.child.length).assertEqual(0);
      expect(decodedNode11111.value.value.value.child.length).assertEqual(0);
      expect(decodedNode11111.value.value.child.length).assertEqual(0);
      expect(decodedNode11111.value.child.length).assertEqual(0);
      expect(decodedNode11111.child.length).assertEqual(1);

      const decodedNode11112 = decodedNode11110.child[1];
      expect(decodedNode11112.id).assertEqual(11112);
      expect(decodedNode11112.value.id).assertEqual(1112);
      expect(decodedNode11112.value.value.id).assertEqual(112);
      expect(decodedNode11112.value.value.value.id).assertEqual(12);
      expect(decodedNode11112.value.value.value.value.id).assertEqual(2);
      expect(decodedNode11112.value.value.value.value.value).assertEqual('node 2');
      expect(decodedNode11112.value.value.value.value.child.length).assertEqual(0);
      expect(decodedNode11112.value.value.value.child.length).assertEqual(0);
      expect(decodedNode11112.value.value.child.length).assertEqual(0);
      expect(decodedNode11112.value.child.length).assertEqual(0);
      expect(decodedNode11112.child.length).assertEqual(0);

      const decodedNode11113 = decodedNode11111.child[0];
      expect(decodedNode11113.id).assertEqual(11113);
      expect(decodedNode11113.value.id).assertEqual(1113);
      expect(decodedNode11113.value.value.id).assertEqual(113);
      expect(decodedNode11113.value.value.value.id).assertEqual(13);
      expect(decodedNode11113.value.value.value.value.id).assertEqual(3);
      expect(decodedNode11113.value.value.value.value.value).assertEqual('node 3');
      expect(decodedNode11113.value.value.value.value.child.length).assertEqual(0);
      expect(decodedNode11113.value.value.value.child.length).assertEqual(0);
      expect(decodedNode11113.value.value.child.length).assertEqual(0);
      expect(decodedNode11113.value.child.length).assertEqual(0);
      expect(decodedNode11113.child.length).assertEqual(0);
    });

    it('encodeAndDecodeTreeNodeTreeNode<string>', 0, () => {
      const node0 = new TreeNode<string>(0, 'node 0', []);
      const node1 = new TreeNode<string>(1, 'node 1', []);
      const node2 = new TreeNode<string>(2, 'node 2', []);
      const node3 = new TreeNode<string>(3, 'node 3', []);

      const node10 = new TreeNodeTreeNode<string>(10, node0, []);
      const node11 = new TreeNodeTreeNode<string>(11, node1, []);
      const node12 = new TreeNodeTreeNode<string>(12, node2, []);
      const node13 = new TreeNodeTreeNode<string>(13, node3, []);

      node10.child.push(node11, node12);
      node11.child.push(node13);

      const typeKey: TypeKey = { classKey: TreeNodeTreeNode, genericTypes: ['string'] };
      const encoded = tjson.toString(node10, typeKey);
      const decodedNode10 = tjson.fromString<TreeNodeTreeNode<string>>(encoded, typeKey);

      expect(decodedNode10.id).assertEqual(10);
      expect(decodedNode10.value.id).assertEqual(0);
      expect(decodedNode10.value.value).assertEqual('node 0');
      expect(decodedNode10.value.child.length).assertEqual(0);
      expect(decodedNode10.child.length).assertEqual(2);

      const decodedNode11 = decodedNode10.child[0];
      expect(decodedNode11.id).assertEqual(11);
      expect(decodedNode11.value.id).assertEqual(1);
      expect(decodedNode11.value.value).assertEqual('node 1');
      expect(decodedNode11.value.child.length).assertEqual(0);
      expect(decodedNode11.child.length).assertEqual(1);

      const decodedNode12 = decodedNode10.child[1];
      expect(decodedNode12.id).assertEqual(12);
      expect(decodedNode12.value.id).assertEqual(2);
      expect(decodedNode12.value.value).assertEqual('node 2');
      expect(decodedNode12.value.child.length).assertEqual(0);
      expect(decodedNode12.child.length).assertEqual(0);

      const decodedNode13 = decodedNode11.child[0];
      expect(decodedNode13.id).assertEqual(13);
      expect(decodedNode13.value.id).assertEqual(3);
      expect(decodedNode13.value.value).assertEqual('node 3');
      expect(decodedNode13.value.child.length).assertEqual(0);
      expect(decodedNode13.child.length).assertEqual(0);
    });

    it('encodeAndDecodeNestedTreeNode<string>', 0, () => {
      const node0 = new NestedTreeNode<string>(0, null, []);
      const node1 = new NestedTreeNode<string>(1, null, []);
      const node2 = new NestedTreeNode<string>(2, null, []);
      const node3 = new NestedTreeNode<string>(3, null, []);

      const node10 = new NestedTreeNode<string>(10, node0, []);
      const node11 = new NestedTreeNode<string>(11, node1, []);
      const node12 = new NestedTreeNode<string>(12, node2, []);
      const node13 = new NestedTreeNode<string>(13, node3, []);

      node10.child.push(node11, node12);
      node11.child.push(node13);

      const typeKey: TypeKey = { classKey: NestedTreeNode, genericTypes: ['string'] };
      const encoded = tjson.toString(node10, typeKey);
      const decodedNode10 = tjson.fromString<NestedTreeNode<string>>(encoded, typeKey);

      expect(decodedNode10.id).assertEqual(10);
      expect(decodedNode10.value).not().assertEqual(null);
      expect(decodedNode10.value!.id).assertEqual(0);
      expect(decodedNode10.value!.value).assertEqual(null);
      expect(decodedNode10.value!.child.length).assertEqual(0);
      expect(decodedNode10.child.length).assertEqual(2);

      const decodedNode11 = decodedNode10.child[0];
      expect(decodedNode11.id).assertEqual(11);
      expect(decodedNode11.value).not().assertEqual(null);
      expect(decodedNode11.value!.id).assertEqual(1);
      expect(decodedNode11.value!.value).assertEqual(null);
      expect(decodedNode11.value!.child.length).assertEqual(0);
      expect(decodedNode11.child.length).assertEqual(1);

      const decodedNode12 = decodedNode10.child[1];
      expect(decodedNode12.id).assertEqual(12);
      expect(decodedNode12.value).not().assertEqual(null);
      expect(decodedNode12.value!.id).assertEqual(2);
      expect(decodedNode12.value!.value).assertEqual(null);
      expect(decodedNode12.value!.child.length).assertEqual(0);
      expect(decodedNode12.child.length).assertEqual(0);

      const decodedNode13 = decodedNode11.child[0];
      expect(decodedNode13.id).assertEqual(13);
      expect(decodedNode13.value).not().assertEqual(null);
      expect(decodedNode13.value!.id).assertEqual(3);
      expect(decodedNode13.value!.value).assertEqual(null);
      expect(decodedNode13.value!.child.length).assertEqual(0);
      expect(decodedNode13.child.length).assertEqual(0);
    });

    it('encodeAndDecodeTypeCircularReferenceModels', 0, () => {
      const a0 = new TypeCircularReferenceModelA('a0', undefined);
      const a1 = new TypeCircularReferenceModelA('a1', undefined);
      const a2 = new TypeCircularReferenceModelA('a2', undefined);
      const a3 = new TypeCircularReferenceModelA('a3', undefined);

      const b0 = new TypeCircularReferenceModelB('b0', undefined);
      const b1 = new TypeCircularReferenceModelB('b1', undefined);
      const b2 = new TypeCircularReferenceModelB('b2', undefined);
      const b3 = new TypeCircularReferenceModelB('b3', undefined);

      a0.b = b0;
      b0.a = a1;
      a1.b = b1;
      b1.a = a2;
      a2.b = b2;
      b2.a = a3;
      a3.b = b3;

      const typeKey: TypeKey = TypeCircularReferenceModelA;
      const encoded = tjson.toString(a0);
      const decodedA0 = tjson.fromString<TypeCircularReferenceModelA>(encoded, typeKey);

      expect(decodedA0.name).assertEqual('a0');
      expect(decodedA0.b).not().assertEqual(undefined);

      const decodedB0 = decodedA0.b!;
      expect(decodedB0.name).assertEqual('b0');
      expect(decodedB0.a).not().assertEqual(undefined);

      const decodedA1 = decodedB0.a!;
      expect(decodedA1.name).assertEqual('a1');
      expect(decodedA1.b).not().assertEqual(undefined);

      const decodedB1 = decodedA1.b!;
      expect(decodedB1.name).assertEqual('b1');
      expect(decodedB1.a).not().assertEqual(undefined);

      const decodedA2 = decodedB1.a!;
      expect(decodedA2.name).assertEqual('a2');
      expect(decodedA2.b).not().assertEqual(undefined);

      const decodedB2 = decodedA2.b!;
      expect(decodedB2.name).assertEqual('b2');
      expect(decodedB2.a).not().assertEqual(undefined);

      const decodedA3 = decodedB2.a!;
      expect(decodedA3.name).assertEqual('a3');
      expect(decodedA3.b).not().assertEqual(undefined);

      const decodedB3 = decodedA3.b!;
      expect(decodedB3.name).assertEqual('b3');
      expect(decodedB3.a).assertEqual(undefined);
    });

  });
}
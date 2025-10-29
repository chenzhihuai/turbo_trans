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
import { json, TJSON } from '@hadss/turbo-trans-json';
import { describe, expect, it } from '@ohos/hypium';
import {
  MultiThreadInvalidStateV2Model,
  MultiThreadValidStateV2Model
} from 'turbotransjsontest/ets/model/multithread/MultiThreadStateV2Model';
import { lang, taskpool } from '@kit.ArkTS';
import {
  CrossFileMultiThreadStateV2Model
} from 'turbotransjsontest/ets/model/multithread/CrossFileMultiThreadStateV2Model';
import { serializersModule } from '@hadss/turbo-trans-core';
import { ChildMultiThreadStateV2Model } from 'turbotransjsontest/ets/model/multithread/ChildMultiThreadStateV2Model';
import { WillBeSendable } from 'turbotransjsontest/ets/model/WillBeSendable';

@Concurrent
function concurrentEncodeValidModel(): string {
  const tjson = TJSON;
  const model = new MultiThreadValidStateV2Model('My Name', 66);
  const encoded = tjson.encodeToString(model);
  return encoded;
}

@Concurrent
function concurrentDecodeValidModel(): lang.ISendable {
  const tjson = TJSON;
  const decoded = tjson.decodeFromString<MultiThreadValidStateV2Model>(
    '{"name":"My Name","age":66}', MultiThreadValidStateV2Model);
  return decoded.convertToSendable();
}

@Concurrent
function concurrentEncodeInvalidModel(): string {
  const tjson = TJSON;
  const model = new MultiThreadInvalidStateV2Model('My Name', 66);
  const encoded = tjson.encodeToString(model);
  return encoded;
}

@Concurrent
function concurrentDecodeInvalidModel(): lang.ISendable {
  const tjson = TJSON;
  const decoded = tjson.decodeFromString<MultiThreadInvalidStateV2Model>(
    '{"name":"My Name","age":66}', MultiThreadInvalidStateV2Model);
  return decoded.convertToSendable();
}

@Concurrent
function concurrentEncodeCrossFileModel(): string {
  const tjson = TJSON;
  const model = new CrossFileMultiThreadStateV2Model('My Name', 66, new MultiThreadValidStateV2Model('Her Name', 88));
  const encoded = tjson.encodeToString(model);
  return encoded;
}

@Concurrent
function concurrentDecodeCrossFileModel(): lang.ISendable {
  const tjson = TJSON;
  const decoded = tjson.decodeFromString<CrossFileMultiThreadStateV2Model>(
    '{"name":"My Name","age":66,"friend":{"name":"Her Name","age":88}}',
    CrossFileMultiThreadStateV2Model
  );
  return decoded.convertToSendable();
}

@Concurrent
function concurrentEncodePolymorphic(): string {
  const tjson = json({
    serializersModule: serializersModule(builder => {
      builder.polymorphic(MultiThreadValidStateV2Model, ChildMultiThreadStateV2Model);
    })
  });
  const model = new ChildMultiThreadStateV2Model('My Name', 66, 1_000_000n);
  const encoded = tjson.encodeToString(model, MultiThreadValidStateV2Model);
  return encoded;
}

@Concurrent
function concurrentDecodePolymorphic(): lang.ISendable {
  const tjson = json({
    // It is recommended to set this option to `true`
    // when the decoded object needs to be converted to a sendable version.
    // If not enabled, type-mismatched properties in the decoded object
    // will cause an error during sendable conversion.
    // This is because the sendable mechanism strictly prohibits type mismatches for sendable properties,
    // with the specific error being: "Cannot set sendable property with mismatched type."
    verifyDecodingType: true,
    serializersModule: serializersModule(builder => {
      builder.polymorphic(MultiThreadValidStateV2Model, ChildMultiThreadStateV2Model);
    })
  });
  const decoded = tjson.decodeFromString<MultiThreadValidStateV2Model>(
    '{"name":"My Name","age":66,"money":1000000,"polymorphic_type":"turbotransjsontest/ets/model/multithread/ChildMultiThreadStateV2Model.ets/ChildMultiThreadStateV2Model.class"}',
    MultiThreadValidStateV2Model
  );
  return decoded.convertToSendable();
}

@Concurrent
function concurrentEncodeUnionType(): string {
  const tjson = TJSON;
  const model: WillBeSendable | MultiThreadValidStateV2Model = new MultiThreadValidStateV2Model('My Name', 66);
  const encoded = tjson.encodeToString(model, [WillBeSendable, MultiThreadValidStateV2Model]);
  return encoded;
}

@Concurrent
function concurrentDecodeUnionType(): lang.ISendable {
  const tjson = json({
    // It is recommended to set this option to `true`
    // when the decoded object needs to be converted to a sendable version.
    // If not enabled, type-mismatched properties in the decoded object
    // will cause an error during sendable conversion.
    // This is because the sendable mechanism strictly prohibits type mismatches for sendable properties,
    // with the specific error being: "Cannot set sendable property with mismatched type."
    verifyDecodingType: true
  });
  const decoded = tjson.decodeFromString<WillBeSendable | MultiThreadValidStateV2Model>(
    '{"name":"My Name","age":66,"union_type":"turbotransjsontest/ets/model/multithread/MultiThreadStateV2Model.ets/MultiThreadValidStateV2Model.class"}',
    [WillBeSendable, MultiThreadValidStateV2Model]
  );
  return decoded.convertToSendable();
}

export default function MultiThreadTest() {
  describe('MultiThreadTest', () => {

    it('encodeValidModel_success', 0, async () => {
      const tjson = TJSON;
      const model = new MultiThreadValidStateV2Model('My Name', 66);
      const encoded = tjson.encodeToString(model);
      expect(encoded).assertContain('"name":"My Name"');
      expect(encoded).assertContain('"age":66');

      const concurrentEncoded = await taskpool.execute(concurrentEncodeValidModel) as string;
      expect(concurrentEncoded).assertContain('"name":"My Name"');
      expect(concurrentEncoded).assertContain('"age":66');
    });

    it('decodeValidModel_success', 0, async () => {
      const tjson = TJSON;
      const decoded = tjson.decodeFromString<MultiThreadValidStateV2Model>(
        '{"name":"My Name","age":66}', MultiThreadValidStateV2Model);
      expect(decoded.name).assertEqual('My Name');
      expect(decoded.age).assertEqual(66);

      const concurrentDecodedSendable = await taskpool.execute(concurrentDecodeValidModel) as lang.ISendable;
      const concurrentDecoded = tjson.toOrigin<MultiThreadValidStateV2Model>(concurrentDecodedSendable);
      expect(concurrentDecoded.name).assertEqual('My Name');
      expect(concurrentDecoded.age).assertEqual(66);
    });

    it('encodeInvalidModel_throwNotInitializedError', 0, async () => {
      const tjson = TJSON;
      const model = new MultiThreadInvalidStateV2Model('My Name', 66);
      const encoded = tjson.encodeToString(model);
      expect(encoded).assertContain('"name":"My Name"');
      expect(encoded).assertContain('"age":66');

      try {
        const concurrentEncoded = await taskpool.execute(concurrentEncodeInvalidModel) as string;
        expect().assertFail();
      } catch (e) {
        expect(e.constructor.name).assertEqual('Object');
        expect(e.message).assertEqual('ReferenceError: MultiThreadInvalidStateV2Model is not initialized');
      }
    });

    it('decodeInvalidModel_throwNotInitializedError', 0, async () => {
      const tjson = TJSON;
      const decoded = tjson.decodeFromString<MultiThreadInvalidStateV2Model>(
        '{"name":"My Name","age":66}', MultiThreadInvalidStateV2Model);
      expect(decoded.name).assertEqual('My Name');
      expect(decoded.age).assertEqual(66);

      try {
        const concurrentDecodedSendable = await taskpool.execute(concurrentDecodeInvalidModel) as lang.ISendable;
        expect().assertFail();
      } catch (e) {
        expect(e.constructor.name).assertEqual('Object');
        expect(e.message).assertEqual('ReferenceError: MultiThreadInvalidStateV2Model is not initialized');
      }
    });

    it('encodeCrossFileModel_success', 0, async () => {
      const tjson = TJSON;
      const model =
        new CrossFileMultiThreadStateV2Model('My Name', 66, new MultiThreadValidStateV2Model('Her Name', 88));
      const encoded = tjson.encodeToString(model);
      expect(encoded).assertContain('"name":"My Name"');
      expect(encoded).assertContain('"age":66');
      expect(encoded).assertContain('"friend":{"name":"Her Name","age":88}');

      const concurrentEncoded = await taskpool.execute(concurrentEncodeCrossFileModel) as string;
      expect(concurrentEncoded).assertContain('"name":"My Name"');
      expect(concurrentEncoded).assertContain('"age":66');
      expect(concurrentEncoded).assertContain('"friend":{"name":"Her Name","age":88}');
    });

    it('decodeCrossFileModel_success', 0, async () => {
      const tjson = TJSON;
      const decoded = tjson.decodeFromString<CrossFileMultiThreadStateV2Model>(
        '{"name":"My Name","age":66,"friend":{"name":"Her Name","age":88}}',
        CrossFileMultiThreadStateV2Model
      );
      expect(decoded.name).assertEqual('My Name');
      expect(decoded.age).assertEqual(66);
      expect(decoded.friend.name).assertEqual('Her Name');
      expect(decoded.friend.age).assertEqual(88);

      const concurrentDecodedSendable = await taskpool.execute(concurrentDecodeCrossFileModel) as lang.ISendable;
      const concurrentDecoded = tjson.toOrigin<CrossFileMultiThreadStateV2Model>(concurrentDecodedSendable);
      expect(concurrentDecoded.name).assertEqual('My Name');
      expect(concurrentDecoded.age).assertEqual(66);
      expect(concurrentDecoded.friend.name).assertEqual('Her Name');
      expect(concurrentDecoded.friend.age).assertEqual(88);
    });

    it('encodePolymorphic_success', 0, async () => {
      const tjson = json({
        serializersModule: serializersModule(builder => {
          builder.polymorphic(MultiThreadValidStateV2Model, ChildMultiThreadStateV2Model);
        })
      });
      const model = new ChildMultiThreadStateV2Model('My Name', 66, 1_000_000n);
      const encoded = tjson.encodeToString(model, MultiThreadValidStateV2Model);
      expect(encoded).assertContain('"name":"My Name"');
      expect(encoded).assertContain('"age":66');
      expect(encoded).assertContain('"money":1000000');

      const concurrentEncoded = await taskpool.execute(concurrentEncodePolymorphic) as string;
      expect(concurrentEncoded).assertContain('"name":"My Name"');
      expect(concurrentEncoded).assertContain('"age":66');
      expect(concurrentEncoded).assertContain('"money":1000000');
    });

    it('decodePolymorphic_success', 0, async () => {
      const tjson = json({
        // It is recommended to set this option to `true`
        // when the decoded object needs to be converted to a sendable version.
        // If not enabled, type-mismatched properties in the decoded object
        // will cause an error during sendable conversion.
        // This is because the sendable mechanism strictly prohibits type mismatches for sendable properties,
        // with the specific error being: "Cannot set sendable property with mismatched type."
        verifyDecodingType: true,
        serializersModule: serializersModule(builder => {
          builder.polymorphic(MultiThreadValidStateV2Model, ChildMultiThreadStateV2Model);
        })
      });
      const decoded = tjson.decodeFromString<MultiThreadValidStateV2Model>(
        '{"name":"My Name","age":66,"money":1000000,"polymorphic_type":"turbotransjsontest/ets/model/multithread/ChildMultiThreadStateV2Model.ets/ChildMultiThreadStateV2Model.class"}',
        MultiThreadValidStateV2Model
      );
      expect(decoded.constructor === ChildMultiThreadStateV2Model).assertEqual(true);
      const decodedChild = decoded as ChildMultiThreadStateV2Model;
      expect(decodedChild.name).assertEqual('My Name');
      expect(decodedChild.age).assertEqual(66);
      expect(decodedChild.money).assertEqual(1_000_000n);

      const concurrentDecodedSendable = await taskpool.execute(concurrentDecodePolymorphic) as lang.ISendable;
      const concurrentDecoded = tjson.toOrigin<MultiThreadValidStateV2Model>(concurrentDecodedSendable);
      expect(concurrentDecoded.constructor === ChildMultiThreadStateV2Model).assertEqual(true);
      const concurrentDecodedChild = concurrentDecoded as ChildMultiThreadStateV2Model;
      expect(concurrentDecodedChild.name).assertEqual('My Name');
      expect(concurrentDecodedChild.age).assertEqual(66);
      expect(concurrentDecodedChild.money).assertEqual(1_000_000n);
    });

    it('encodeUnionType_success', 0, async () => {
      const tjson = TJSON;
      const model: WillBeSendable | MultiThreadValidStateV2Model = new MultiThreadValidStateV2Model('My Name', 66);
      const encoded = tjson.encodeToString(model, [WillBeSendable, MultiThreadValidStateV2Model]);
      expect(encoded).assertContain('"name":"My Name"');
      expect(encoded).assertContain('"age":66');

      const concurrentEncoded = await taskpool.execute(concurrentEncodeUnionType) as string;
      expect(concurrentEncoded).assertContain('"name":"My Name"');
      expect(concurrentEncoded).assertContain('"age":66');
    });

    it('decodeUnionType_success', 0, async () => {
      const tjson = json({
        // It is recommended to set this option to `true`
        // when the decoded object needs to be converted to a sendable version.
        // If not enabled, type-mismatched properties in the decoded object
        // will cause an error during sendable conversion.
        // This is because the sendable mechanism strictly prohibits type mismatches for sendable properties,
        // with the specific error being: "Cannot set sendable property with mismatched type."
        verifyDecodingType: true
      });
      const decoded = tjson.decodeFromString<WillBeSendable | MultiThreadValidStateV2Model>(
        '{"name":"My Name","age":66,"union_type":"turbotransjsontest/ets/model/multithread/MultiThreadStateV2Model.ets/MultiThreadValidStateV2Model.class"}',
        [WillBeSendable, MultiThreadValidStateV2Model]
      );
      expect(decoded.constructor === MultiThreadValidStateV2Model).assertEqual(true);
      const decodedStateV2Model = decoded as MultiThreadValidStateV2Model;
      expect(decodedStateV2Model.name).assertEqual('My Name');
      expect(decodedStateV2Model.age).assertEqual(66);

      const concurrentDecodedSendable = await taskpool.execute(concurrentDecodeUnionType) as object;
      const concurrentDecodedObject = tjson.toOrigin<object>(concurrentDecodedSendable);
      expect(concurrentDecodedObject.constructor === MultiThreadValidStateV2Model).assertEqual(true);
      const concurrentDecodedStateV2Model = decoded as MultiThreadValidStateV2Model;
      expect(concurrentDecodedStateV2Model.name).assertEqual('My Name');
      expect(concurrentDecodedStateV2Model.age).assertEqual(66);
    });
  });
}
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
import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect } from '@ohos/hypium';
import { RawJsonNode as JsonNode } from '@hadss/turbo-trans-json/src/main/ets/napi/Index'
import { util } from '@kit.ArkTS';
import { BusinessError } from '@kit.BasicServicesKit';

const DOMAIN = 0x0000;

export default function RawJsonNodeTest() {
  describe('ActsRawJsonNodeTest', () => {
    beforeAll(() => {
    })
    beforeEach(() => {
    })
    afterEach(() => {
    })
    afterAll(() => {
    })
    it('nullTest', 0, () => {
      let inputStr: string = 'null';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let nullValue = node.getValue(null);
      if (nullValue instanceof JsonNode) {
        hilog.info(DOMAIN, "testTag", 'object nullValue:%{public}s', nullValue.toString());
      } else {
        hilog.info(DOMAIN, "testTag", 'nullValue:%{public}s', nullValue?.toString());
      }
      expect(nullValue).assertEqual(null);
    })
    it('digitValueTest', 0, () => {
      let inputStr: string = '123';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let digitValue = node.getValue(null);
      hilog.info(DOMAIN, "testTag", 'digitValue:%{public}d', digitValue);
      expect(digitValue == 123).assertEqual(true);
    })
    it('stringValueTest', 0, () => {
      let inputStr: string = '"abc"';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let strValue = node.getValue(null);
      hilog.info(DOMAIN, "testTag", 'strValue:%{public}s', strValue);
      expect(strValue).assertEqual("abc");
    })
    it('arrNullTest', 0, () => {
      let inputStr: string = '[]';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let arrNull = node.getValue(null);
      hilog.info(DOMAIN, "testTag", 'arrNull:%{public}s', arrNull);
      expect(arrNull == "[]").assertEqual(true);
    })
    it('braceTest', 0, () => {
      let inputStr: string = '{}';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let brace = node.getValue(null);
      hilog.info(DOMAIN, "testTag", 'brace:%{public}s', brace);
      expect(brace == "{}").assertEqual(true);
    })
    it('doubleTest', 0, () => {
      let inputStr: string = '5.5';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let dbl = node.getValue(null);
      hilog.info(DOMAIN, "testTag", 'double:%{public}f', dbl);
      expect(dbl == 5.5).assertEqual(true);
    })
    it('jsonTest', 0, () => {
      let inputStr: string =
        '{"array":[1,true,{"numInt":995,"a1":"av1"},{"arr":[6,7,8]}],"boolean":true,"number":123,"double":5.5,"null":null,"object":{"a":"b","e":{"e1":"ev1"}},"string":"Hello World"}';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let hasKey = node.hasKey("boolean");
      expect(hasKey == true).assertEqual(true);

      hasKey = node.hasKey("noExistKey");
      expect(hasKey == false).assertEqual(true);

      let arr2 = node.at('/array/2');
      expect(arr2 instanceof JsonNode).assertEqual(true);
      if (arr2 != null) {
        let str = arr2.toString();
        expect(str == '{"numInt":995,"a1":"av1"}').assertEqual(true);
      }

      let arr = node.getValue("array");
      expect(arr instanceof JsonNode).assertEqual(true);
      if (arr instanceof JsonNode) {
        let str = arr.toString();
        expect(str == '[1,true,{"numInt":995,"a1":"av1"},{"arr":[6,7,8]}]').assertEqual(true);
      }

      let allValue = node.getValue(null);
      expect(allValue instanceof JsonNode).assertEqual(true);
      if (allValue instanceof JsonNode) {
        let str = allValue.toString();
        expect(str ==
          '{"array":[1,true,{"numInt":995,"a1":"av1"},{"arr":[6,7,8]}],"boolean":true,"number":123,"double":5.5,"null":null,"object":{"a":"b","e":{"e1":"ev1"}},"string":"Hello World"}')
          .assertEqual(true);
      }

      let keys = node.keys();
      let values = node.values();
      for (let i = 0; i < keys.length; i++) {
        if (keys[i] == 'array') {
          expect(values[i] instanceof JsonNode).assertEqual(true);
          if (values[i] instanceof JsonNode) {
            let str: string = values[i].toString();
            expect(str == '[1,true,{"numInt":995,"a1":"av1"},{"arr":[6,7,8]}]').assertEqual(true);
          }
        } else if (keys[i] == 'boolean') {
          expect(values[i] == true).assertEqual(true);
        } else if (keys[i] == 'number') {
          expect(values[i] == 123).assertEqual(true);
        } else if (keys[i] == 'double') {
          expect(values[i] == 5.5).assertEqual(true);
        } else if (keys[i] == 'null') {
          expect(values[i] == null).assertEqual(true);
        } else if (keys[i] == 'object') {
          expect(values[i] instanceof JsonNode).assertEqual(true);
          let obj: number | string | bigint | boolean | JsonNode | null = values[i];
          if (obj instanceof JsonNode) {
            let b = obj.getString('a');
            expect(b == 'b').assertEqual(true);
          }
        } else if (keys[i] == 'string') {
          expect(values[i] == "Hello World").assertEqual(true);
        }
      }
    })
    it('jsonTest2', 0, () => {
      let inputStr: string =
        '{"a1":"av1","boolean":true,"null":null,"number":123,"double":5.5,"bigInt":9223372036854775807,"bigInt2":18446744073709551615,"bigInt4":-9223372036854775808,"arr":[6,7],"object":{"obj1":"objVal1","obj2":"objVal2"}}';
      const encoder = util.TextEncoder.create();
      const uint8Array = encoder.encodeInto(inputStr);
      let arrayBuf = uint8Array.buffer;
      let node: JsonNode = new JsonNode(arrayBuf);
      node.decodeFromArrayBuffer();

      let atObj = node.at('/object');
      expect(atObj instanceof JsonNode).assertEqual(true);
      if (atObj != null) {
        if (atObj instanceof JsonNode) {
          let obj1Value = atObj.getString("obj1");
          expect(obj1Value == "objVal1").assertEqual(true);
        }
      }

      let obj = node.getObject('object');
      expect(obj instanceof JsonNode).assertEqual(true);
      if (obj != null) {
        let obj2Value = obj.getString("obj2");
        expect(obj2Value == "objVal2").assertEqual(true);
      }
      expect(obj?.getType() == 7).assertEqual(true);
      expect(obj?.getValueTypeByKey("obj1") == 0).assertEqual(true); // string type

      let arr = node.getArray('arr');
      expect(arr instanceof JsonNode).assertEqual(true);
      if (arr != null) {
        let length = arr.elementCount();
        expect(length != null && length > 0).assertEqual(true);
        if (length != null) {
          for (let i = 0; i < length; i++) {
            let val = arr.getArrayValue(i);
            expect((val == 6) || (val == 7)).assertEqual(true);
          }
        }
      }
      expect(arr?.getType() == 6).assertEqual(true);
      expect(arr?.getValueTypeByIndex(0) == 2).assertEqual(true); // ubigInt type

      let dbl = node.getNumber('double');
      expect(dbl == 5.5).assertEqual(true);

      let bigIntValue: bigint | null | undefined = node.getBigInt('bigInt');
      let bigIntStr = bigIntValue?.toString();
      if (bigIntStr != '9223372036854775807') {
        expect(false).assertEqual(true);
      }
      bigIntValue = node.getBigInt('bigInt2');
      bigIntStr = bigIntValue?.toString();
      if (bigIntStr != '18446744073709551615') {
        expect(false).assertEqual(true);
      }
      bigIntValue = node.getBigInt('bigInt4');
      bigIntStr = bigIntValue?.toString();
      if (bigIntStr != '-9223372036854775808') {
        expect(false).assertEqual(true);
      }

      let bflag = node.getBoolean('boolean');
      expect(bflag == true).assertEqual(true);
    })

    it('jsonTest3', 0, () => {
      let inputStr: string = '{"array":["hello world",1,-2,5.5,true,[6,7,8],{"numInt":995,"a1":"av1"},null]}';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let arr = node.getArray("array");
      expect(arr != null).assertEqual(true);

      if (arr != null) {
        let type = arr.getValueTypeByIndex(0);
        expect(type == 0).assertEqual(true); // string type
        type = arr.getValueTypeByIndex(1);
        expect(type == 2).assertEqual(true); // unsigned big int type
        type = arr.getValueTypeByIndex(2);
        expect(type == 3).assertEqual(true); // big int type
        type = arr.getValueTypeByIndex(3);
        expect(type == 4).assertEqual(true); // double type
        type = arr.getValueTypeByIndex(4);
        expect(type == 5).assertEqual(true); // bool type
        type = arr.getValueTypeByIndex(5);
        expect(type == 6).assertEqual(true); // array type
        type = arr.getValueTypeByIndex(6);
        expect(type == 7).assertEqual(true); // object type
        type = arr.getValueTypeByIndex(7);
        expect(type == 8).assertEqual(true); // null type
      }
    })

    it('jsonTest4', 0, () => {
      let inputStr: string =
        '{"object":{"str":"hello world","ubigint":1,"bigint":-2,"dbl":5.5,"bool":true,"arr":[6,7,8],"obj":{"numInt":995,"a1":"av1"},"nul":null}}';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let obj = node.getObject("object");
      expect(obj != null).assertEqual(true);

      if (obj != null) {
        let type = obj.getValueTypeByKey("str");
        expect(type == 0).assertEqual(true); // string type
        type = obj.getValueTypeByKey("ubigint");
        expect(type == 2).assertEqual(true); // unsigned big int type
        type = obj.getValueTypeByKey("bigint");
        expect(type == 3).assertEqual(true); // big int type
        type = obj.getValueTypeByKey("dbl");
        expect(type == 4).assertEqual(true); // double type
        type = obj.getValueTypeByKey("bool");
        expect(type == 5).assertEqual(true); // bool type
        type = obj.getValueTypeByKey("arr");
        expect(type == 6).assertEqual(true); // array type
        type = obj.getValueTypeByKey("obj");
        expect(type == 7).assertEqual(true); // object type
        type = obj.getValueTypeByKey("nul");
        expect(type == 8).assertEqual(true); // null type
      }
    })

    it('jsonTest5', 0, () => {
      let inputStr: string = '123,456';
      let node: JsonNode = new JsonNode(inputStr);
      try {
        node.decodeFromArrayBuffer();
      } catch (err) {
        let e = err as BusinessError;
        hilog.info(DOMAIN, "testTag", "errorCode:%{public}s,message:%{public}s", e.code.toString(), e.message);
        expect(e.code.toString() == "2030").assertEqual(true); // json invalid
        return;
      }
      expect(false).assertEqual(true);
    })

    it('jsonTest6', 0, () => {
      let inputStr: string = '{123,456}';
      let node: JsonNode = new JsonNode(inputStr);
      try {
        node.decodeFromArrayBuffer();
      } catch (err) {
        let e = err as BusinessError;
        hilog.info(DOMAIN, "testTag", "errorCode:%{public}s,message:%{public}s", e.code.toString(), e.message);
        expect(e.code.toString() == "2030").assertEqual(true); // json invalid
        return;
      }
      expect(false).assertEqual(true);
    })

    it('jsonTest7', 0, () => {
      let inputStr: string = '[123,456]';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();
      expect(node instanceof JsonNode).assertEqual(true);
      if (node != null) {
        let type = node.getValueTypeByIndex(0);
        expect(type == 2).assertEqual(true); // unsigned big int type
        type = node.getValueTypeByIndex(1);
        expect(type == 2).assertEqual(true); // unsigned big int type
        if (node instanceof JsonNode) {
          let val = node.getArrayValue(0);
          expect(val == 123).assertEqual(true);
          val = node.getArrayValue(1);
          expect(val == 456).assertEqual(true);
        }
      }
    })

    it('jsonTest8', 0, () => {
      let inputStr: string = '{"a":null}';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let value = node.getValue(null);
      expect(value instanceof JsonNode).assertEqual(true);
      if (value instanceof JsonNode) {
        expect(value.hasKey('a')).assertEqual(true);
        expect(value.getValue('a') == null).assertEqual(true);
      }
    })

    it('jsonTest9', 0, () => {
      let inputStr: string = '{"a":123}';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let value = node.getValue(null);
      expect(value instanceof JsonNode).assertEqual(true);
      if (value instanceof JsonNode) {
        expect(value.hasKey('a')).assertEqual(true);
        expect(value.getValue('a')?.toString() == "123").assertEqual(true);
      }
    })

    it('jsonTest10', 0, () => {
      let inputStr: string =
        '{"arr":[1,true,5.5,18446744073709551615,[2,null]], "object":{"str":"hello world","ubigint":1,"bigint":-2,"dbl":5.5,"bool":true,"arr":[6,7,8],"obj":{"numInt":995,"a1":"av1"},"nul":null}}';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let value = node.at("/arr");
      expect(value instanceof JsonNode).assertEqual(true);

      value = node.at("/arr/0");
      expect(value?.toString() == "1").assertEqual(true);
      value = node.at("/arr/1");
      expect(value).assertEqual(true);
      value = node.at("/arr/2");
      expect(value == 5.5).assertEqual(true);
      value = node.at("/arr/3");
      expect(value?.toString() == "18446744073709551615").assertEqual(true);
      value = node.at("/arr/4");
      expect(value instanceof JsonNode).assertEqual(true);
      value = node.at("/arr/4/0");
      expect(value?.toString() == "2").assertEqual(true);
      value = node.at("/arr/4/1");
      expect(value == null).assertEqual(true);

      value = node.at("/object");
      expect(value instanceof JsonNode).assertEqual(true);
      value = node.at("/object/str");
      expect(value == "hello world").assertEqual(true);
      value = node.at("/object/bigint");
      expect(value?.toString() == "-2").assertEqual(true);
      value = node.at("/object/bool");
      expect(value).assertEqual(true);
      value = node.at("/object/arr");
      expect(value instanceof JsonNode).assertEqual(true);
      value = node.at("/object/arr/0");
      expect(value?.toString() == "6").assertEqual(true);
    })

    it('jsonTest11', 0, () => {
      let inputStr: string =
        '{"arr":[1,true,5.5,18446744073709551615,[2,null]], "object":{"str":"hello world","ubigint":1,"bigint":-2,"dbl":5.5,"bool":true,"arr":[6,7,8],"obj":{"numInt":995,"a1":"av1"},"nul":null}}';
      let node: JsonNode = new JsonNode(inputStr);
      node.decodeFromArrayBuffer();

      let value = node.at("/arr");
      expect(value instanceof JsonNode).assertEqual(true);
      if (value instanceof JsonNode) {
        let arrObj: ESObject = value.toESObject();
        expect(arrObj[0]).assertEqual(1);
        expect(arrObj[1]).assertTrue();
        expect(arrObj[2]).assertEqual(5.5);
        expect(arrObj[3]).assertEqual(18446744073709551615n);
        expect(arrObj[4] instanceof Array).assertTrue();
      }

      value = node.at("/object");
      expect(value instanceof JsonNode).assertEqual(true);
      if (value instanceof JsonNode) {
        let objectObj: ESObject = value.toESObject();
        expect(objectObj['str']).assertEqual('hello world');
        expect(objectObj['ubigint']).assertEqual(1);
        expect(objectObj['bigint']).assertEqual(-2);
        expect(objectObj['dbl']).assertEqual(5.5);
        expect(objectObj['bool']).assertTrue();
        expect(objectObj['arr'] instanceof Array).assertTrue();
        expect(objectObj['obj'] instanceof Object).assertTrue();
      }
    })

    it('jsonTest12', 0, () => {
      let inputStr: string =
        '{"a1":"av1","boolean":true,"null":null,"number":123,"double":5.5,"bigInt":9223372036854775807,"bigInt2":18446744073709551615,"bigInt4":-9223372036854775808,"arr":[6,7],"object":{"obj1":"objVal1","obj2":"objVal2"}}';
      const encoder = util.TextEncoder.create();
      const uint8Array = encoder.encodeInto(inputStr);
      let arrayBuf = uint8Array.buffer;
      let node: JsonNode = new JsonNode(arrayBuf);
      node.decodeFromArrayBuffer();

      let buf: ArrayBuffer | null | undefined = node.toBuffer();
      if (buf instanceof ArrayBuffer) {
        let uint8ArrayBuf = new Uint8Array(buf);
        expect(uint8ArrayBuf.byteLength == uint8Array.byteLength).assertEqual(true);
        for (let i = 0; i < uint8ArrayBuf.byteLength; i++) {
          expect(uint8ArrayBuf[i] == uint8Array[i]).assertEqual(true);
        }
      }
    });
  })
}
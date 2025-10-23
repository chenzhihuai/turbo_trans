// Auto-generated ArkTS file: required_test_pb2

import { encode, addFileDescriptor, decode } from '@hadss/turbo-trans-protobuf';

let addFileDescriptorSuccess: boolean = false;
let DESC_BASE64: string = 
        "CvgFChdyZXF1aXJlZF90ZXN0X3BiMi5wcm90byI1ChlyZXF1aXJlZF90ZXN0X3BiMl9tZXNzYWdlEhgKB2NvbnRlbnQYASACKAlS" +
        "B2NvbnRlbnQirgQKEXJlcXVpcmVkX3Rlc3RfcGIyEjsKGnJlcXVpcmVkX3N0cmluZ19ub19kZWZhdWx0GAEgAigJUhdyZXF1aXJl" +
        "ZFN0cmluZ05vRGVmYXVsdBJNChtyZXF1aXJlZF9zdHJpbmdfaGFzX2RlZmF1bHQYAiACKAk6DmRlZmF1bHRfc3RyaW5nUhhyZXF1" +
        "aXJlZFN0cmluZ0hhc0RlZmF1bHQSOQoZcmVxdWlyZWRfYnl0ZXNfbm9fZGVmYXVsdBgDIAIoDFIWcmVxdWlyZWRCeXRlc05vRGVm" +
        "YXVsdBJLChpyZXF1aXJlZF9ieXRlc19oYXNfZGVmYXVsdBgEIAIoDDoOZGVmYXVsdF9zdHJpbmdSF3JlcXVpcmVkQnl0ZXNIYXNE" +
        "ZWZhdWx0ElAKGHJlcXVpcmVkX2VudW1fbm9fZGVmYXVsdBgFIAIoDjIXLnJlcXVpcmVkX3Rlc3RfcGIyX2VudW1SFXJlcXVpcmVk" +
        "RW51bU5vRGVmYXVsdBJsChlyZXF1aXJlZF9lbnVtX2hhc19kZWZhdWx0GAYgAigOMhcucmVxdWlyZWRfdGVzdF9wYjJfZW51bToY" +
        "UkVRVUlSRURfVEVTVF9QQjJfQUNUSVZFUhZyZXF1aXJlZEVudW1IYXNEZWZhdWx0EkUKEHJlcXVpcmVkX21lc3NhZ2UYByACKAsy" +
        "Gi5yZXF1aXJlZF90ZXN0X3BiMl9tZXNzYWdlUg9yZXF1aXJlZE1lc3NhZ2UqdQoWcmVxdWlyZWRfdGVzdF9wYjJfZW51bRIdChlS" +
        "RVFVSVJFRF9URVNUX1BCMl9VTktOT1dOEAASHAoYUkVRVUlSRURfVEVTVF9QQjJfQUNUSVZFEAESHgoaUkVRVUlSRURfVEVTVF9Q" +
        "QjJfSU5BQ1RJVkUQAg==";

if (!addFileDescriptorSuccess) {
  addFileDescriptorSuccess = addFileDescriptor(DESC_BASE64);
}

export enum required_test_pb2_enum {
  REQUIRED_TEST_PB2_UNKNOWN = 0,
  REQUIRED_TEST_PB2_ACTIVE = 1,
  REQUIRED_TEST_PB2_INACTIVE = 2
}

export interface Irequired_test_pb2_message {
  content: string;
}

export class required_test_pb2_message implements Irequired_test_pb2_message {
  content: string = "";

  constructor(properties?: Irequired_test_pb2_message) {
    if (properties !== undefined) {
      required_test_pb2_message.checkRequiredFields(properties);
      this.content = properties.content;
    }
  }

  private static checkRequiredFields(obj: ESObject) {
    if (obj['content'] === undefined) {
      throw new Error("Required field 'content' is missing");
    }
  }

  public static create(properties?: Irequired_test_pb2_message): required_test_pb2_message {
    return new required_test_pb2_message(properties);
  }

  public static encode(message: Irequired_test_pb2_message): ArrayBuffer {
    return encode(message, required_test_pb2_message.getTypeUrl());
  }

  public static decode(buffer: ArrayBuffer): required_test_pb2_message {
    const obj: ESObject = decode(buffer, required_test_pb2_message.getTypeUrl());
    required_test_pb2_message.checkRequiredFields(obj);
    return new required_test_pb2_message();
  }

  public static verify(obj: ESObject): string | null {
    if (typeof obj !== 'object' || obj === null) return 'object expected';
    const keys = Object.keys(obj);
    if (!keys.includes('content')) {
      return 'content: missing required field';
    } else {
      if (typeof obj['content'] !== 'string')
        return 'content: string expected';
    }
    return null;
  }

  public static getTypeUrl(typeUrlPrefix?: string): string {
    if (typeUrlPrefix === undefined) {
      typeUrlPrefix = "type.googleapis.com";
    }
    return typeUrlPrefix + "/required_test_pb2_message";
  }

}
export interface Irequired_test_pb2 {
  required_string_no_default: string;
  required_string_has_default: string;
  required_bytes_no_default: Uint8Array;
  required_bytes_has_default: Uint8Array;
  required_enum_no_default: number;
  required_enum_has_default: number;
  required_message: required_test_pb2_message;
}

export class required_test_pb2 implements Irequired_test_pb2 {
  required_string_no_default: string = "";
  required_string_has_default: string = "default_string";
  required_bytes_no_default: Uint8Array = new Uint8Array();
  required_bytes_has_default: Uint8Array = new Uint8Array([100, 101, 102, 97, 117, 108, 116, 95, 115, 116, 114, 105, 110, 103]);
  private _required_enum_no_default: number = 0;
  private _required_enum_has_default: number = 1;
  required_message: required_test_pb2_message = new required_test_pb2_message();

  get required_enum_no_default(): number {
    return this._required_enum_no_default;
  }

  set required_enum_no_default(code: number) {
    if (code !== 0 && code !== 1 && code !== 2) {
      throw new Error('invalid enum code');
    }
    this._required_enum_no_default = code;
  }

  get required_enum_has_default(): number {
    return this._required_enum_has_default;
  }

  set required_enum_has_default(code: number) {
    if (code !== 0 && code !== 1 && code !== 2) {
      throw new Error('invalid enum code');
    }
    this._required_enum_has_default = code;
  }

  constructor(properties?: Irequired_test_pb2) {
    if (properties !== undefined) {
      required_test_pb2.checkRequiredFields(properties);
      this.required_string_no_default = properties.required_string_no_default;
      this.required_string_has_default = properties.required_string_has_default;
      this.required_bytes_no_default = properties.required_bytes_no_default;
      this.required_bytes_has_default = properties.required_bytes_has_default;
      this.required_enum_no_default = properties.required_enum_no_default;
      this.required_enum_has_default = properties.required_enum_has_default;
      this.required_message = properties.required_message;
    }
  }

  private static checkRequiredFields(obj: ESObject) {
    if (obj['required_string_no_default'] === undefined) {
      throw new Error("Required field 'required_string_no_default' is missing");
    }
    if (obj['required_string_has_default'] === undefined) {
      throw new Error("Required field 'required_string_has_default' is missing");
    }
    if (obj['required_bytes_no_default'] === undefined) {
      throw new Error("Required field 'required_bytes_no_default' is missing");
    }
    if (obj['required_bytes_has_default'] === undefined) {
      throw new Error("Required field 'required_bytes_has_default' is missing");
    }
    if (obj['_required_enum_no_default'] === undefined) {
      throw new Error("Required field 'required_enum_no_default' is missing");
    }
    if (obj['_required_enum_has_default'] === undefined) {
      throw new Error("Required field 'required_enum_has_default' is missing");
    }
    if (obj['required_message'] === undefined) {
      throw new Error("Required field 'required_message' is missing");
    }
  }

  public static create(properties?: Irequired_test_pb2): required_test_pb2 {
    return new required_test_pb2(properties);
  }

  public static encode(message: Irequired_test_pb2): ArrayBuffer {
    return encode(message, required_test_pb2.getTypeUrl());
  }

  public static decode(buffer: ArrayBuffer): required_test_pb2 {
    const obj: ESObject = decode(buffer, required_test_pb2.getTypeUrl());
    required_test_pb2.checkRequiredFields(obj);
    return new required_test_pb2();
  }

  public static verify(obj: ESObject): string | null {
    if (typeof obj !== 'object' || obj === null) return 'object expected';
    const keys = Object.keys(obj);
    if (!keys.includes('required_string_no_default')) {
      return 'required_string_no_default: missing required field';
    } else {
      if (typeof obj['required_string_no_default'] !== 'string')
        return 'required_string_no_default: string expected';
    }
    if (!keys.includes('required_string_has_default')) {
      return 'required_string_has_default: missing required field';
    } else {
      if (typeof obj['required_string_has_default'] !== 'string')
        return 'required_string_has_default: string expected';
    }
    if (!keys.includes('required_bytes_no_default')) {
      return 'required_bytes_no_default: missing required field';
    } else {
      if (!(obj['required_bytes_no_default'] instanceof Uint8Array))
        return 'required_bytes_no_default: Uint8Array expected';
    }
    if (!keys.includes('required_bytes_has_default')) {
      return 'required_bytes_has_default: missing required field';
    } else {
      if (!(obj['required_bytes_has_default'] instanceof Uint8Array))
        return 'required_bytes_has_default: Uint8Array expected';
    }
    if (!keys.includes('_required_enum_no_default')) {
      return 'required_enum_no_default: missing required field';
    } else {
      if (typeof obj['_required_enum_no_default'] !== 'number') return 'required_enum_no_default: enum value expected';
      const _vals = Object.values(required_test_pb2_enum).filter(v => typeof v === 'number');
      if (!_vals.includes(obj['_required_enum_no_default'])) return 'required_enum_no_default: invalid enum value';
    }
    if (!keys.includes('_required_enum_has_default')) {
      return 'required_enum_has_default: missing required field';
    } else {
      if (typeof obj['_required_enum_has_default'] !== 'number') return 'required_enum_has_default: enum value expected';
      const _vals = Object.values(required_test_pb2_enum).filter(v => typeof v === 'number');
      if (!_vals.includes(obj['_required_enum_has_default'])) return 'required_enum_has_default: invalid enum value';
    }
    if (!keys.includes('required_message')) {
      return 'required_message: missing required field';
    } else {
      if (typeof obj['required_message'] !== 'object' || obj['required_message'] === null) return 'required_message: object expected';
      const err_required_message = required_test_pb2_message.verify(obj['required_message']);
      if (err_required_message) return 'required_message.' + err_required_message;
    }
    return null;
  }

  public static getTypeUrl(typeUrlPrefix?: string): string {
    if (typeUrlPrefix === undefined) {
      typeUrlPrefix = "type.googleapis.com";
    }
    return typeUrlPrefix + "/required_test_pb2";
  }

}


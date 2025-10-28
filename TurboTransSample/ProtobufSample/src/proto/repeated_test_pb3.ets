// Auto-generated ArkTS file: repeated_test_pb3

import { encode, addFileDescriptor, decode } from '@hadss/turbo-trans-protobuf';

let addFileDescriptorSuccess: boolean = false;
let DESC_BASE64: string = 
        "CroDChdyZXBlYXRlZF90ZXN0X3BiMy5wcm90byI1ChlyZXBlYXRlZF90ZXN0X3BiM19tZXNzYWdlEhgKB2NvbnRlbnQYASABKAlS" +
        "B2NvbnRlbnQi6AEKEXJlcGVhdGVkX3Rlc3RfcGIzEicKD3JlcGVhdGVkX3N0cmluZxgBIAMoCVIOcmVwZWF0ZWRTdHJpbmcSJQoO" +
        "cmVwZWF0ZWRfYnl0ZXMYAiADKAxSDXJlcGVhdGVkQnl0ZXMSPAoNcmVwZWF0ZWRfZW51bRgDIAMoDjIXLnJlcGVhdGVkX3Rlc3Rf" +
        "cGIzX2VudW1SDHJlcGVhdGVkRW51bRJFChByZXBlYXRlZF9tZXNzYWdlGAQgAygLMhoucmVwZWF0ZWRfdGVzdF9wYjNfbWVzc2Fn" +
        "ZVIPcmVwZWF0ZWRNZXNzYWdlKnUKFnJlcGVhdGVkX3Rlc3RfcGIzX2VudW0SHQoZUkVQRUFURURfVEVTVF9QQjNfVU5LTk9XThAA" +
        "EhwKGFJFUEVBVEVEX1RFU1RfUEIzX0FDVElWRRABEh4KGlJFUEVBVEVEX1RFU1RfUEIzX0lOQUNUSVZFEAJiBnByb3RvMw==";

if (!addFileDescriptorSuccess) {
  addFileDescriptorSuccess = addFileDescriptor(DESC_BASE64);
}

export enum repeated_test_pb3_enum {
  REPEATED_TEST_PB3_UNKNOWN = 0,
  REPEATED_TEST_PB3_ACTIVE = 1,
  REPEATED_TEST_PB3_INACTIVE = 2
}

export interface Irepeated_test_pb3_message {
  content?: string| undefined;
}

export class repeated_test_pb3_message implements Irepeated_test_pb3_message {
  content?: string = "";

  constructor(properties?: Irepeated_test_pb3_message) {
    if (properties !== undefined) {
      this.content = properties.content;
    }
  }

  public static create(properties?: Irepeated_test_pb3_message): repeated_test_pb3_message {
    return new repeated_test_pb3_message(properties);
  }

  public static encode(message: Irepeated_test_pb3_message): ArrayBuffer {
    return encode(message, repeated_test_pb3_message.getTypeUrl());
  }

  public static decode(buffer: ArrayBuffer): repeated_test_pb3_message {
    const obj: ESObject = decode(buffer, repeated_test_pb3_message.getTypeUrl());
    return new repeated_test_pb3_message();
  }

  public static verify(obj: ESObject): string | null {
    if (typeof obj !== 'object' || obj === null) return 'object expected';
    const keys = Object.keys(obj);
    if (keys.includes('content')) {
      if (typeof obj['content'] !== 'string') return 'content: string expected';
    }
    return null;
  }

  public static getTypeUrl(typeUrlPrefix?: string): string {
    if (typeUrlPrefix === undefined) {
      typeUrlPrefix = "type.googleapis.com";
    }
    return typeUrlPrefix + "/repeated_test_pb3_message";
  }

}
export interface Irepeated_test_pb3 {
  repeated_string: Array<string>;
  repeated_bytes: Array<Uint8Array>;
  repeated_enum: Array<number>;
  repeated_message: Array<repeated_test_pb3_message>;
}

export class repeated_test_pb3 implements Irepeated_test_pb3 {
  repeated_string: Array<string> = new Array();
  repeated_bytes: Array<Uint8Array> = new Array();
  private _repeated_enum: Array<number> = new Array();
  repeated_message: Array<repeated_test_pb3_message> = new Array();

  get repeated_enum(): Array<number> {
    return this._repeated_enum;
  }

  set repeated_enum(values: Array<number>) {
    if (values !== undefined) {
      for (let code of values) {
        if (code !== 0 && code !== 1 && code !== 2) {
          throw new Error('invalid enum code');
        }
      }
      this._repeated_enum = values;
    }
  }

  constructor(properties?: Irepeated_test_pb3) {
    if (properties !== undefined) {
      this.repeated_string = properties.repeated_string;
      this.repeated_bytes = properties.repeated_bytes;
      this.repeated_enum = properties.repeated_enum;
      this.repeated_message = properties.repeated_message;
    }
  }

  public static create(properties?: Irepeated_test_pb3): repeated_test_pb3 {
    return new repeated_test_pb3(properties);
  }

  public static encode(message: Irepeated_test_pb3): ArrayBuffer {
    return encode(message, repeated_test_pb3.getTypeUrl());
  }

  public static decode(buffer: ArrayBuffer): repeated_test_pb3 {
    const obj: ESObject = decode(buffer, repeated_test_pb3.getTypeUrl());
    return new repeated_test_pb3();
  }

  public static verify(obj: ESObject): string | null {
    if (typeof obj !== 'object' || obj === null) return 'object expected';
    const keys = Object.keys(obj);
    if (keys.includes('repeated_string')) {
      if (!(obj['repeated_string'] instanceof Array)) return 'repeated_string: Array expected';
      for (let i = 0; i < obj['repeated_string'].length; i++) {
        if (typeof obj['repeated_string'][i] !== 'string') return 'repeated_string: string[] expected';
      }
    }
    if (keys.includes('repeated_bytes')) {
      if (!(obj['repeated_bytes'] instanceof Array)) return 'repeated_bytes: Array expected';
      for (let i = 0; i < obj['repeated_bytes'].length; i++) {
        if (!(obj['repeated_bytes'][i] instanceof Uint8Array)) return 'repeated_bytes: Uint8Array expected';
      }
    }
    if (keys.includes('_repeated_enum')) {
      if (!(obj['_repeated_enum'] instanceof Array)) return 'repeated_enum: Array expected';
      const _vals = Object.values(repeated_test_pb3_enum).filter(v => typeof v === 'number');
      for (let i = 0; i < obj['_repeated_enum'].length; i++) {
        if (!_vals.includes(obj['_repeated_enum'][i])) return 'repeated_enum: enum[] expected';
      }
    }
    if (keys.includes('repeated_message')) {
      if (!(obj['repeated_message'] instanceof Array)) return 'repeated_message: Array expected';
      for (let i = 0; i < obj['repeated_message'].length; i++) {
        const err = repeated_test_pb3_message.verify(obj['repeated_message'][i]);
        if (err) return 'repeated_message.' + err;
      }
    }
    return null;
  }

  public static getTypeUrl(typeUrlPrefix?: string): string {
    if (typeUrlPrefix === undefined) {
      typeUrlPrefix = "type.googleapis.com";
    }
    return typeUrlPrefix + "/repeated_test_pb3";
  }

}


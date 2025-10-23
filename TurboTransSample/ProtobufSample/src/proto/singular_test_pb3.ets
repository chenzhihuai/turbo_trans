// Auto-generated ArkTS file: singular_test_pb3

import { encode, addFileDescriptor, decode } from '@hadss/turbo-trans-protobuf';
let addFileDescriptorSuccess: boolean = false;
let DESC_BASE64: string = 
        "CvYDChdzaW5ndWxhcl90ZXN0X3BiMy5wcm90byI1ChlzaW5ndWxhcl90ZXN0X3BiM19tZXNzYWdlEhgKB2NvbnRlbnQYASABKAlS" +
        "B2NvbnRlbnQipAIKEXNpbmd1bGFyX3Rlc3RfcGIzEjsKGnNpbmd1bGFyX3N0cmluZ19ub19kZWZhdWx0GAEgASgJUhdzaW5ndWxh" +
        "clN0cmluZ05vRGVmYXVsdBI5ChlzaW5ndWxhcl9ieXRlc19ub19kZWZhdWx0GAIgASgMUhZzaW5ndWxhckJ5dGVzTm9EZWZhdWx0" +
        "ElAKGHNpbmd1bGFyX2VudW1fbm9fZGVmYXVsdBgDIAEoDjIXLnNpbmd1bGFyX3Rlc3RfcGIzX2VudW1SFXNpbmd1bGFyRW51bU5v" +
        "RGVmYXVsdBJFChBzaW5ndWxhcl9tZXNzYWdlGAQgASgLMhouc2luZ3VsYXJfdGVzdF9wYjNfbWVzc2FnZVIPc2luZ3VsYXJNZXNz" +
        "YWdlKnUKFnNpbmd1bGFyX3Rlc3RfcGIzX2VudW0SHQoZU0lOR1VMQVJfVEVTVF9QQjNfVU5LTk9XThAAEhwKGFNJTkdVTEFSX1RF" +
        "U1RfUEIzX0FDVElWRRABEh4KGlNJTkdVTEFSX1RFU1RfUEIzX0lOQUNUSVZFEAJiBnByb3RvMw==";

if (!addFileDescriptorSuccess) {
  addFileDescriptorSuccess = addFileDescriptor(DESC_BASE64);
}

export enum singular_test_pb3_enum {
  SINGULAR_TEST_PB3_UNKNOWN = 0,
  SINGULAR_TEST_PB3_ACTIVE = 1,
  SINGULAR_TEST_PB3_INACTIVE = 2
}

export interface Isingular_test_pb3_message {
  content?: string| undefined;
}

export class singular_test_pb3_message implements Isingular_test_pb3_message {
  content?: string = "";

  constructor(properties?: Isingular_test_pb3_message) {
    if (properties !== undefined) {
      this.content = properties.content;
    }
  }

  public static create(properties?: Isingular_test_pb3_message): singular_test_pb3_message {
    return new singular_test_pb3_message(properties);
  }

  public static encode(message: Isingular_test_pb3_message): ArrayBuffer {
    return encode(message, singular_test_pb3_message.getTypeUrl());
  }

  public static decode(buffer: ArrayBuffer): singular_test_pb3_message {
    const obj: ESObject = decode(buffer, singular_test_pb3_message.getTypeUrl());
    return new singular_test_pb3_message();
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
    return typeUrlPrefix + "/singular_test_pb3_message";
  }

}
export interface Isingular_test_pb3 {
  singular_string_no_default?: string| undefined;
  singular_bytes_no_default?: Uint8Array| undefined;
  singular_enum_no_default?: number| undefined;
  singular_message?: singular_test_pb3_message| undefined;
}

export class singular_test_pb3 implements Isingular_test_pb3 {
  singular_string_no_default?: string = "";
  singular_bytes_no_default?: Uint8Array = new Uint8Array();
  private _singular_enum_no_default?: number;
  private _singular_message?: singular_test_pb3_message;

  get singular_enum_no_default(): number | undefined {
    return this._singular_enum_no_default === undefined ? 0 : this._singular_enum_no_default;
  }

  set singular_enum_no_default(code: number | undefined) {
    if (code !== undefined && (code !== 0 && code !== 1 && code !== 2)) {
      throw new Error('invalid enum code');
    }
    this._singular_enum_no_default = code;
  }

  get singular_message(): singular_test_pb3_message | undefined {
    return this._singular_message === undefined ? new singular_test_pb3_message() : this._singular_message;
  }

  set singular_message(value: singular_test_pb3_message | undefined) {
    this._singular_message = value;
  }

  public hasSingularMessage(): boolean {
    return this._singular_message !== undefined;
  }

  constructor(properties?: Isingular_test_pb3) {
    if (properties !== undefined) {
      this.singular_string_no_default = properties.singular_string_no_default;
      this.singular_bytes_no_default = properties.singular_bytes_no_default;
      this.singular_enum_no_default = properties.singular_enum_no_default;
      this.singular_message = properties.singular_message;
    }
  }

  public static create(properties?: Isingular_test_pb3): singular_test_pb3 {
    return new singular_test_pb3(properties);
  }

  public static encode(message: Isingular_test_pb3): ArrayBuffer {
    return encode(message, singular_test_pb3.getTypeUrl());
  }

  public static decode(buffer: ArrayBuffer): singular_test_pb3 {
    const obj: ESObject = decode(buffer, singular_test_pb3.getTypeUrl());
    return new singular_test_pb3();
  }

  public static verify(obj: ESObject): string | null {
    if (typeof obj !== 'object' || obj === null) return 'object expected';
    const keys = Object.keys(obj);
    if (keys.includes('singular_string_no_default')) {
      if (typeof obj['singular_string_no_default'] !== 'string') return 'singular_string_no_default: string expected';
    }
    if (keys.includes('singular_bytes_no_default')) {
      if (!(obj['singular_bytes_no_default'] instanceof Uint8Array)) return 'singular_bytes_no_default: Uint8Array expected';
    }
    if (keys.includes('_singular_enum_no_default')) {
      const _vals = Object.values(singular_test_pb3_enum).filter(v => typeof v === 'number');
      if (!_vals.includes(obj['_singular_enum_no_default'])) return 'singular_enum_no_default: enum value expected';
    }
    if (keys.includes('_singular_message')) {
      const err_singular_message = singular_test_pb3_message.verify(obj['_singular_message']);
      if (err_singular_message) return 'singular_message.' + err_singular_message;
    }
    return null;
  }

  public static getTypeUrl(typeUrlPrefix?: string): string {
    if (typeUrlPrefix === undefined) {
      typeUrlPrefix = "type.googleapis.com";
    }
    return typeUrlPrefix + "/singular_test_pb3";
  }

}


import $protobuf from "@ohos/protobufjs"
import Long = require("long");
/** Namespace tutorial. */
export namespace tutorial {

    /** Properties of a Person. */
    interface IPerson {

        /** Person name */
        name?: (string|null);

        /** Person id */
        id?: (number|null);

        /** Person email */
        email?: (string|null);

        /** Person insertTime */
        insertTime?: (string|null);

        /** Person historyCallTime */
        historyCallTime?: (string[]|null);

        /** Person phones */
        phones?: (tutorial.Person.IPhoneNumber[]|null);
    }

    /** Represents a Person. */
    class Person implements IPerson {

        /**
         * Constructs a new Person.
         * @param [properties] Properties to set
         */
        constructor(properties?: tutorial.IPerson);

        /** Person name. */
        public name: string;

        /** Person id. */
        public id: number;

        /** Person email. */
        public email: string;

        /** Person insertTime. */
        public insertTime: string;

        /** Person historyCallTime. */
        public historyCallTime: string[];

        /** Person phones. */
        public phones: tutorial.Person.IPhoneNumber[];

        /**
         * Creates a new Person instance using the specified properties.
         * @param [properties] Properties to set
         * @returns Person instance
         */
        public static create(properties?: tutorial.IPerson): tutorial.Person;

        /**
         * Encodes the specified Person message. Does not implicitly {@link tutorial.Person.verify|verify} messages.
         * @param message Person message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: tutorial.IPerson, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified Person message, length delimited. Does not implicitly {@link tutorial.Person.verify|verify} messages.
         * @param message Person message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: tutorial.IPerson, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes a Person message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns Person
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): tutorial.Person;

        /**
         * Decodes a Person message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns Person
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): tutorial.Person;

        /**
         * Verifies a Person message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates a Person message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns Person
         */
        public static fromObject(object: { [k: string]: any }): tutorial.Person;

        /**
         * Creates a plain object from a Person message. Also converts values to other types if specified.
         * @param message Person
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: tutorial.Person, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this Person to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for Person
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }

    namespace Person {

        /** PhoneType enum. */
        enum PhoneType {
            PHONE_TYPE_UNSPECIFIED = 0,
            PHONE_TYPE_MOBILE = 1,
            PHONE_TYPE_HOME = 2,
            PHONE_TYPE_WORK = 3
        }

        /** Properties of a PhoneNumber. */
        interface IPhoneNumber {

            /** PhoneNumber number */
            number?: (string|null);

            /** PhoneNumber type */
            type?: (tutorial.Person.PhoneType|null);
        }

        /** Represents a PhoneNumber. */
        class PhoneNumber implements IPhoneNumber {

            /**
             * Constructs a new PhoneNumber.
             * @param [properties] Properties to set
             */
            constructor(properties?: tutorial.Person.IPhoneNumber);

            /** PhoneNumber number. */
            public number: string;

            /** PhoneNumber type. */
            public type: tutorial.Person.PhoneType;

            /**
             * Creates a new PhoneNumber instance using the specified properties.
             * @param [properties] Properties to set
             * @returns PhoneNumber instance
             */
            public static create(properties?: tutorial.Person.IPhoneNumber): tutorial.Person.PhoneNumber;

            /**
             * Encodes the specified PhoneNumber message. Does not implicitly {@link tutorial.Person.PhoneNumber.verify|verify} messages.
             * @param message PhoneNumber message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: tutorial.Person.IPhoneNumber, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified PhoneNumber message, length delimited. Does not implicitly {@link tutorial.Person.PhoneNumber.verify|verify} messages.
             * @param message PhoneNumber message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: tutorial.Person.IPhoneNumber, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes a PhoneNumber message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns PhoneNumber
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): tutorial.Person.PhoneNumber;

            /**
             * Decodes a PhoneNumber message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns PhoneNumber
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): tutorial.Person.PhoneNumber;

            /**
             * Verifies a PhoneNumber message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates a PhoneNumber message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns PhoneNumber
             */
            public static fromObject(object: { [k: string]: any }): tutorial.Person.PhoneNumber;

            /**
             * Creates a plain object from a PhoneNumber message. Also converts values to other types if specified.
             * @param message PhoneNumber
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: tutorial.Person.PhoneNumber, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this PhoneNumber to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for PhoneNumber
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }
    }

    /** Properties of an AddressBook. */
    interface IAddressBook {

        /** AddressBook people */
        people?: (tutorial.IPerson[]|null);
    }

    /** Represents an AddressBook. */
    class AddressBook implements IAddressBook {

        /**
         * Constructs a new AddressBook.
         * @param [properties] Properties to set
         */
        constructor(properties?: tutorial.IAddressBook);

        /** AddressBook people. */
        public people: tutorial.IPerson[];

        /**
         * Creates a new AddressBook instance using the specified properties.
         * @param [properties] Properties to set
         * @returns AddressBook instance
         */
        public static create(properties?: tutorial.IAddressBook): tutorial.AddressBook;

        /**
         * Encodes the specified AddressBook message. Does not implicitly {@link tutorial.AddressBook.verify|verify} messages.
         * @param message AddressBook message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: tutorial.IAddressBook, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified AddressBook message, length delimited. Does not implicitly {@link tutorial.AddressBook.verify|verify} messages.
         * @param message AddressBook message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: tutorial.IAddressBook, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes an AddressBook message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns AddressBook
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): tutorial.AddressBook;

        /**
         * Decodes an AddressBook message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns AddressBook
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): tutorial.AddressBook;

        /**
         * Verifies an AddressBook message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates an AddressBook message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns AddressBook
         */
        public static fromObject(object: { [k: string]: any }): tutorial.AddressBook;

        /**
         * Creates a plain object from an AddressBook message. Also converts values to other types if specified.
         * @param message AddressBook
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: tutorial.AddressBook, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this AddressBook to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for AddressBook
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }
}

/** Namespace proto_perf_test. */
export namespace proto_perf_test {

    /** DataType enum. */
    enum DataType {
        DATA_UNKNOWN = 0,
        DATA_USER = 1,
        DATA_ORDER = 2,
        DATA_PRODUCT = 3
    }

    /** Properties of a NestedInfo. */
    interface INestedInfo {

        /** NestedInfo nestedInt32 */
        nestedInt32?: (number|null);

        /** NestedInfo nestedInt64 */
        nestedInt64?: (number|Long|null);

        /** NestedInfo nestedUint32 */
        nestedUint32?: (number|null);

        /** NestedInfo nestedUint64 */
        nestedUint64?: (number|Long|null);

        /** NestedInfo nestedSint32 */
        nestedSint32?: (number|null);

        /** NestedInfo nestedSint64 */
        nestedSint64?: (number|Long|null);

        /** NestedInfo nestedFixed32 */
        nestedFixed32?: (number|null);

        /** NestedInfo nestedFixed64 */
        nestedFixed64?: (number|Long|null);

        /** NestedInfo nestedSfixed32 */
        nestedSfixed32?: (number|null);

        /** NestedInfo nestedSfixed64 */
        nestedSfixed64?: (number|Long|null);

        /** NestedInfo nestedFloat */
        nestedFloat?: (number|null);

        /** NestedInfo nestedDouble */
        nestedDouble?: (number|null);

        /** NestedInfo nestedBool */
        nestedBool?: (boolean|null);

        /** NestedInfo nestedString */
        nestedString?: (string|null);

        /** NestedInfo nestedBytes */
        nestedBytes?: (Uint8Array|null);

        /** NestedInfo nestedEnum */
        nestedEnum?: (proto_perf_test.DataType|null);

        /** NestedInfo nestedRepeatedInt32 */
        nestedRepeatedInt32?: (number[]|null);
    }

    /** Represents a NestedInfo. */
    class NestedInfo implements INestedInfo {

        /**
         * Constructs a new NestedInfo.
         * @param [properties] Properties to set
         */
        constructor(properties?: proto_perf_test.INestedInfo);

        /** NestedInfo nestedInt32. */
        public nestedInt32: number;

        /** NestedInfo nestedInt64. */
        public nestedInt64: (number|Long);

        /** NestedInfo nestedUint32. */
        public nestedUint32: number;

        /** NestedInfo nestedUint64. */
        public nestedUint64: (number|Long);

        /** NestedInfo nestedSint32. */
        public nestedSint32: number;

        /** NestedInfo nestedSint64. */
        public nestedSint64: (number|Long);

        /** NestedInfo nestedFixed32. */
        public nestedFixed32: number;

        /** NestedInfo nestedFixed64. */
        public nestedFixed64: (number|Long);

        /** NestedInfo nestedSfixed32. */
        public nestedSfixed32: number;

        /** NestedInfo nestedSfixed64. */
        public nestedSfixed64: (number|Long);

        /** NestedInfo nestedFloat. */
        public nestedFloat: number;

        /** NestedInfo nestedDouble. */
        public nestedDouble: number;

        /** NestedInfo nestedBool. */
        public nestedBool: boolean;

        /** NestedInfo nestedString. */
        public nestedString: string;

        /** NestedInfo nestedBytes. */
        public nestedBytes: Uint8Array;

        /** NestedInfo nestedEnum. */
        public nestedEnum: proto_perf_test.DataType;

        /** NestedInfo nestedRepeatedInt32. */
        public nestedRepeatedInt32: number[];

        /**
         * Creates a new NestedInfo instance using the specified properties.
         * @param [properties] Properties to set
         * @returns NestedInfo instance
         */
        public static create(properties?: proto_perf_test.INestedInfo): proto_perf_test.NestedInfo;

        /**
         * Encodes the specified NestedInfo message. Does not implicitly {@link proto_perf_test.NestedInfo.verify|verify} messages.
         * @param message NestedInfo message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: proto_perf_test.INestedInfo, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified NestedInfo message, length delimited. Does not implicitly {@link proto_perf_test.NestedInfo.verify|verify} messages.
         * @param message NestedInfo message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: proto_perf_test.INestedInfo, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes a NestedInfo message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns NestedInfo
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): proto_perf_test.NestedInfo;

        /**
         * Decodes a NestedInfo message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns NestedInfo
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): proto_perf_test.NestedInfo;

        /**
         * Verifies a NestedInfo message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates a NestedInfo message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns NestedInfo
         */
        public static fromObject(object: { [k: string]: any }): proto_perf_test.NestedInfo;

        /**
         * Creates a plain object from a NestedInfo message. Also converts values to other types if specified.
         * @param message NestedInfo
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: proto_perf_test.NestedInfo, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this NestedInfo to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for NestedInfo
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }

    /** Properties of a TopLevelMessage. */
    interface ITopLevelMessage {

        /** TopLevelMessage int32Val */
        int32Val?: (number|null);

        /** TopLevelMessage int64Val */
        int64Val?: (number|Long|null);

        /** TopLevelMessage uint32Val */
        uint32Val?: (number|null);

        /** TopLevelMessage uint64Val */
        uint64Val?: (number|Long|null);

        /** TopLevelMessage sint32Val */
        sint32Val?: (number|null);

        /** TopLevelMessage sint64Val */
        sint64Val?: (number|Long|null);

        /** TopLevelMessage fixed32Val */
        fixed32Val?: (number|null);

        /** TopLevelMessage fixed64Val */
        fixed64Val?: (number|Long|null);

        /** TopLevelMessage sfixed32Val */
        sfixed32Val?: (number|null);

        /** TopLevelMessage sfixed64Val */
        sfixed64Val?: (number|Long|null);

        /** TopLevelMessage floatVal */
        floatVal?: (number|null);

        /** TopLevelMessage doubleVal */
        doubleVal?: (number|null);

        /** TopLevelMessage boolVal */
        boolVal?: (boolean|null);

        /** TopLevelMessage stringVal */
        stringVal?: (string|null);

        /** TopLevelMessage bytesVal */
        bytesVal?: (Uint8Array|null);

        /** TopLevelMessage enumVal */
        enumVal?: (proto_perf_test.DataType|null);

        /** TopLevelMessage nestedInfo */
        nestedInfo?: (proto_perf_test.INestedInfo|null);

        /** TopLevelMessage repeatedString */
        repeatedString?: (string[]|null);

        /** TopLevelMessage repeatedDouble */
        repeatedDouble?: (number[]|null);

        /** TopLevelMessage repeatedNested */
        repeatedNested?: (proto_perf_test.INestedInfo[]|null);

        /** TopLevelMessage mapIntStr */
        mapIntStr?: ({ [k: string]: string }|null);

        /** TopLevelMessage mapStrNested */
        mapStrNested?: ({ [k: string]: proto_perf_test.INestedInfo }|null);
    }

    /** Represents a TopLevelMessage. */
    class TopLevelMessage implements ITopLevelMessage {

        /**
         * Constructs a new TopLevelMessage.
         * @param [properties] Properties to set
         */
        constructor(properties?: proto_perf_test.ITopLevelMessage);

        /** TopLevelMessage int32Val. */
        public int32Val: number;

        /** TopLevelMessage int64Val. */
        public int64Val: (number|Long);

        /** TopLevelMessage uint32Val. */
        public uint32Val: number;

        /** TopLevelMessage uint64Val. */
        public uint64Val: (number|Long);

        /** TopLevelMessage sint32Val. */
        public sint32Val: number;

        /** TopLevelMessage sint64Val. */
        public sint64Val: (number|Long);

        /** TopLevelMessage fixed32Val. */
        public fixed32Val: number;

        /** TopLevelMessage fixed64Val. */
        public fixed64Val: (number|Long);

        /** TopLevelMessage sfixed32Val. */
        public sfixed32Val: number;

        /** TopLevelMessage sfixed64Val. */
        public sfixed64Val: (number|Long);

        /** TopLevelMessage floatVal. */
        public floatVal: number;

        /** TopLevelMessage doubleVal. */
        public doubleVal: number;

        /** TopLevelMessage boolVal. */
        public boolVal: boolean;

        /** TopLevelMessage stringVal. */
        public stringVal: string;

        /** TopLevelMessage bytesVal. */
        public bytesVal: Uint8Array;

        /** TopLevelMessage enumVal. */
        public enumVal: proto_perf_test.DataType;

        /** TopLevelMessage nestedInfo. */
        public nestedInfo?: (proto_perf_test.INestedInfo|null);

        /** TopLevelMessage repeatedString. */
        public repeatedString: string[];

        /** TopLevelMessage repeatedDouble. */
        public repeatedDouble: number[];

        /** TopLevelMessage repeatedNested. */
        public repeatedNested: proto_perf_test.INestedInfo[];

        /** TopLevelMessage mapIntStr. */
        public mapIntStr: { [k: string]: string };

        /** TopLevelMessage mapStrNested. */
        public mapStrNested: { [k: string]: proto_perf_test.INestedInfo };

        /**
         * Creates a new TopLevelMessage instance using the specified properties.
         * @param [properties] Properties to set
         * @returns TopLevelMessage instance
         */
        public static create(properties?: proto_perf_test.ITopLevelMessage): proto_perf_test.TopLevelMessage;

        /**
         * Encodes the specified TopLevelMessage message. Does not implicitly {@link proto_perf_test.TopLevelMessage.verify|verify} messages.
         * @param message TopLevelMessage message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: proto_perf_test.ITopLevelMessage, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified TopLevelMessage message, length delimited. Does not implicitly {@link proto_perf_test.TopLevelMessage.verify|verify} messages.
         * @param message TopLevelMessage message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: proto_perf_test.ITopLevelMessage, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes a TopLevelMessage message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns TopLevelMessage
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): proto_perf_test.TopLevelMessage;

        /**
         * Decodes a TopLevelMessage message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns TopLevelMessage
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): proto_perf_test.TopLevelMessage;

        /**
         * Verifies a TopLevelMessage message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates a TopLevelMessage message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns TopLevelMessage
         */
        public static fromObject(object: { [k: string]: any }): proto_perf_test.TopLevelMessage;

        /**
         * Creates a plain object from a TopLevelMessage message. Also converts values to other types if specified.
         * @param message TopLevelMessage
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: proto_perf_test.TopLevelMessage, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this TopLevelMessage to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for TopLevelMessage
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }

    /** Properties of a DataSet. */
    interface IDataSet {

        /** DataSet items */
        items?: (proto_perf_test.ITopLevelMessage[]|null);
    }

    /** Represents a DataSet. */
    class DataSet implements IDataSet {

        /**
         * Constructs a new DataSet.
         * @param [properties] Properties to set
         */
        constructor(properties?: proto_perf_test.IDataSet);

        /** DataSet items. */
        public items: proto_perf_test.ITopLevelMessage[];

        /**
         * Creates a new DataSet instance using the specified properties.
         * @param [properties] Properties to set
         * @returns DataSet instance
         */
        public static create(properties?: proto_perf_test.IDataSet): proto_perf_test.DataSet;

        /**
         * Encodes the specified DataSet message. Does not implicitly {@link proto_perf_test.DataSet.verify|verify} messages.
         * @param message DataSet message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: proto_perf_test.IDataSet, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified DataSet message, length delimited. Does not implicitly {@link proto_perf_test.DataSet.verify|verify} messages.
         * @param message DataSet message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: proto_perf_test.IDataSet, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes a DataSet message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns DataSet
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): proto_perf_test.DataSet;

        /**
         * Decodes a DataSet message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns DataSet
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): proto_perf_test.DataSet;

        /**
         * Verifies a DataSet message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates a DataSet message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns DataSet
         */
        public static fromObject(object: { [k: string]: any }): proto_perf_test.DataSet;

        /**
         * Creates a plain object from a DataSet message. Also converts values to other types if specified.
         * @param message DataSet
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: proto_perf_test.DataSet, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this DataSet to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for DataSet
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }
}

/** Namespace com. */
export namespace com {

    /** Namespace example. */
    namespace example {

        /** Properties of a Resp. */
        interface IResp {

            /** Resp a */
            a?: (number|null);

            /** Resp b */
            b?: (number|null);

            /** Resp c */
            c?: (number|Long|null);

            /** Resp d */
            d?: (com.example.IInfoList|null);
        }

        /** Represents a Resp. */
        class Resp implements IResp {

            /**
             * Constructs a new Resp.
             * @param [properties] Properties to set
             */
            constructor(properties?: com.example.IResp);

            /** Resp a. */
            public a: number;

            /** Resp b. */
            public b: number;

            /** Resp c. */
            public c: (number|Long);

            /** Resp d. */
            public d?: (com.example.IInfoList|null);

            /**
             * Creates a new Resp instance using the specified properties.
             * @param [properties] Properties to set
             * @returns Resp instance
             */
            public static create(properties?: com.example.IResp): com.example.Resp;

            /**
             * Encodes the specified Resp message. Does not implicitly {@link com.example.Resp.verify|verify} messages.
             * @param message Resp message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: com.example.IResp, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified Resp message, length delimited. Does not implicitly {@link com.example.Resp.verify|verify} messages.
             * @param message Resp message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: com.example.IResp, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes a Resp message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns Resp
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): com.example.Resp;

            /**
             * Decodes a Resp message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns Resp
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): com.example.Resp;

            /**
             * Verifies a Resp message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates a Resp message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns Resp
             */
            public static fromObject(object: { [k: string]: any }): com.example.Resp;

            /**
             * Creates a plain object from a Resp message. Also converts values to other types if specified.
             * @param message Resp
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: com.example.Resp, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this Resp to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for Resp
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }

        /** Properties of an InfoList. */
        interface IInfoList {

            /** InfoList a */
            a?: (com.example.IInfo[]|null);
        }

        /** Represents an InfoList. */
        class InfoList implements IInfoList {

            /**
             * Constructs a new InfoList.
             * @param [properties] Properties to set
             */
            constructor(properties?: com.example.IInfoList);

            /** InfoList a. */
            public a: com.example.IInfo[];

            /**
             * Creates a new InfoList instance using the specified properties.
             * @param [properties] Properties to set
             * @returns InfoList instance
             */
            public static create(properties?: com.example.IInfoList): com.example.InfoList;

            /**
             * Encodes the specified InfoList message. Does not implicitly {@link com.example.InfoList.verify|verify} messages.
             * @param message InfoList message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: com.example.IInfoList, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified InfoList message, length delimited. Does not implicitly {@link com.example.InfoList.verify|verify} messages.
             * @param message InfoList message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: com.example.IInfoList, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes an InfoList message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns InfoList
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): com.example.InfoList;

            /**
             * Decodes an InfoList message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns InfoList
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): com.example.InfoList;

            /**
             * Verifies an InfoList message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates an InfoList message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns InfoList
             */
            public static fromObject(object: { [k: string]: any }): com.example.InfoList;

            /**
             * Creates a plain object from an InfoList message. Also converts values to other types if specified.
             * @param message InfoList
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: com.example.InfoList, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this InfoList to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for InfoList
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }

        /** Properties of an Info. */
        interface IInfo {

            /** Info a */
            a?: (number|Long|null);

            /** Info b */
            b?: (number|Long|null);

            /** Info c */
            c?: (number|Long|null);

            /** Info d */
            d?: (number|null);

            /** Info e */
            e?: (number|null);

            /** Info f */
            f?: (number|null);

            /** Info g */
            g?: (number|Long|null);

            /** Info h */
            h?: (number|null);

            /** Info i */
            i?: (com.example.ITInfo|null);

            /** Info j */
            j?: (number|Long|null);

            /** Info k */
            k?: (com.example.ITList|null);

            /** Info l */
            l?: (number|Long|null);

            /** Info m */
            m?: (number|null);

            /** Info n */
            n?: (number|null);

            /** Info o */
            o?: (number|Long|null);
        }

        /** Represents an Info. */
        class Info implements IInfo {

            /**
             * Constructs a new Info.
             * @param [properties] Properties to set
             */
            constructor(properties?: com.example.IInfo);

            /** Info a. */
            public a: (number|Long);

            /** Info b. */
            public b: (number|Long);

            /** Info c. */
            public c: (number|Long);

            /** Info d. */
            public d: number;

            /** Info e. */
            public e: number;

            /** Info f. */
            public f: number;

            /** Info g. */
            public g: (number|Long);

            /** Info h. */
            public h: number;

            /** Info i. */
            public i?: (com.example.ITInfo|null);

            /** Info j. */
            public j: (number|Long);

            /** Info k. */
            public k?: (com.example.ITList|null);

            /** Info l. */
            public l: (number|Long);

            /** Info m. */
            public m: number;

            /** Info n. */
            public n: number;

            /** Info o. */
            public o: (number|Long);

            /**
             * Creates a new Info instance using the specified properties.
             * @param [properties] Properties to set
             * @returns Info instance
             */
            public static create(properties?: com.example.IInfo): com.example.Info;

            /**
             * Encodes the specified Info message. Does not implicitly {@link com.example.Info.verify|verify} messages.
             * @param message Info message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: com.example.IInfo, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified Info message, length delimited. Does not implicitly {@link com.example.Info.verify|verify} messages.
             * @param message Info message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: com.example.IInfo, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes an Info message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns Info
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): com.example.Info;

            /**
             * Decodes an Info message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns Info
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): com.example.Info;

            /**
             * Verifies an Info message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates an Info message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns Info
             */
            public static fromObject(object: { [k: string]: any }): com.example.Info;

            /**
             * Creates a plain object from an Info message. Also converts values to other types if specified.
             * @param message Info
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: com.example.Info, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this Info to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for Info
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }

        /** Properties of a TList. */
        interface ITList {

            /** TList items */
            items?: (com.example.ITInfo[]|null);
        }

        /** Represents a TList. */
        class TList implements ITList {

            /**
             * Constructs a new TList.
             * @param [properties] Properties to set
             */
            constructor(properties?: com.example.ITList);

            /** TList items. */
            public items: com.example.ITInfo[];

            /**
             * Creates a new TList instance using the specified properties.
             * @param [properties] Properties to set
             * @returns TList instance
             */
            public static create(properties?: com.example.ITList): com.example.TList;

            /**
             * Encodes the specified TList message. Does not implicitly {@link com.example.TList.verify|verify} messages.
             * @param message TList message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: com.example.ITList, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified TList message, length delimited. Does not implicitly {@link com.example.TList.verify|verify} messages.
             * @param message TList message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: com.example.ITList, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes a TList message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns TList
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): com.example.TList;

            /**
             * Decodes a TList message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns TList
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): com.example.TList;

            /**
             * Verifies a TList message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates a TList message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns TList
             */
            public static fromObject(object: { [k: string]: any }): com.example.TList;

            /**
             * Creates a plain object from a TList message. Also converts values to other types if specified.
             * @param message TList
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: com.example.TList, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this TList to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for TList
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }

        /** Properties of a TInfo. */
        interface ITInfo {

            /** TInfo a */
            a?: (number|null);

            /** TInfo b */
            b?: (Uint8Array|null);

            /** TInfo c */
            c?: (Uint8Array|null);

            /** TInfo d */
            d?: (Uint8Array[]|null);

            /** TInfo e */
            e?: (Uint8Array|null);

            /** TInfo f */
            f?: (number|Long|null);

            /** TInfo g */
            g?: (number|null);

            /** TInfo h */
            h?: (Uint8Array|null);

            /** TInfo i */
            i?: (Uint8Array|null);

            /** TInfo j */
            j?: (com.example.ILId[]|null);

            /** TInfo k */
            k?: (number|null);

            /** TInfo l */
            l?: (boolean|null);

            /** TInfo m */
            m?: (com.example.ITStatus|null);

            /** TInfo n */
            n?: (com.example.ISInfo|null);

            /** TInfo o */
            o?: (com.example.IFSource|null);
        }

        /** Represents a TInfo. */
        class TInfo implements ITInfo {

            /**
             * Constructs a new TInfo.
             * @param [properties] Properties to set
             */
            constructor(properties?: com.example.ITInfo);

            /** TInfo a. */
            public a: number;

            /** TInfo b. */
            public b: Uint8Array;

            /** TInfo c. */
            public c: Uint8Array;

            /** TInfo d. */
            public d: Uint8Array[];

            /** TInfo e. */
            public e: Uint8Array;

            /** TInfo f. */
            public f: (number|Long);

            /** TInfo g. */
            public g: number;

            /** TInfo h. */
            public h: Uint8Array;

            /** TInfo i. */
            public i: Uint8Array;

            /** TInfo j. */
            public j: com.example.ILId[];

            /** TInfo k. */
            public k: number;

            /** TInfo l. */
            public l: boolean;

            /** TInfo m. */
            public m?: (com.example.ITStatus|null);

            /** TInfo n. */
            public n?: (com.example.ISInfo|null);

            /** TInfo o. */
            public o?: (com.example.IFSource|null);

            /**
             * Creates a new TInfo instance using the specified properties.
             * @param [properties] Properties to set
             * @returns TInfo instance
             */
            public static create(properties?: com.example.ITInfo): com.example.TInfo;

            /**
             * Encodes the specified TInfo message. Does not implicitly {@link com.example.TInfo.verify|verify} messages.
             * @param message TInfo message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: com.example.ITInfo, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified TInfo message, length delimited. Does not implicitly {@link com.example.TInfo.verify|verify} messages.
             * @param message TInfo message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: com.example.ITInfo, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes a TInfo message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns TInfo
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): com.example.TInfo;

            /**
             * Decodes a TInfo message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns TInfo
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): com.example.TInfo;

            /**
             * Verifies a TInfo message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates a TInfo message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns TInfo
             */
            public static fromObject(object: { [k: string]: any }): com.example.TInfo;

            /**
             * Creates a plain object from a TInfo message. Also converts values to other types if specified.
             * @param message TInfo
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: com.example.TInfo, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this TInfo to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for TInfo
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }

        /** Properties of a LId. */
        interface ILId {

            /** LId a */
            a?: (number|Long|null);

            /** LId b */
            b?: (number|Long|null);

            /** LId c */
            c?: (number|Long|null);

            /** LId d */
            d?: (number|null);

            /** LId e */
            e?: (number|Long|null);
        }

        /** Represents a LId. */
        class LId implements ILId {

            /**
             * Constructs a new LId.
             * @param [properties] Properties to set
             */
            constructor(properties?: com.example.ILId);

            /** LId a. */
            public a: (number|Long);

            /** LId b. */
            public b: (number|Long);

            /** LId c. */
            public c: (number|Long);

            /** LId d. */
            public d: number;

            /** LId e. */
            public e: (number|Long);

            /**
             * Creates a new LId instance using the specified properties.
             * @param [properties] Properties to set
             * @returns LId instance
             */
            public static create(properties?: com.example.ILId): com.example.LId;

            /**
             * Encodes the specified LId message. Does not implicitly {@link com.example.LId.verify|verify} messages.
             * @param message LId message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: com.example.ILId, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified LId message, length delimited. Does not implicitly {@link com.example.LId.verify|verify} messages.
             * @param message LId message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: com.example.ILId, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes a LId message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns LId
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): com.example.LId;

            /**
             * Decodes a LId message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns LId
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): com.example.LId;

            /**
             * Verifies a LId message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates a LId message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns LId
             */
            public static fromObject(object: { [k: string]: any }): com.example.LId;

            /**
             * Creates a plain object from a LId message. Also converts values to other types if specified.
             * @param message LId
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: com.example.LId, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this LId to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for LId
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }

        /** Properties of a TStatus. */
        interface ITStatus {

            /** TStatus a */
            a?: (number|null);

            /** TStatus b */
            b?: (number|null);
        }

        /** Represents a TStatus. */
        class TStatus implements ITStatus {

            /**
             * Constructs a new TStatus.
             * @param [properties] Properties to set
             */
            constructor(properties?: com.example.ITStatus);

            /** TStatus a. */
            public a: number;

            /** TStatus b. */
            public b: number;

            /**
             * Creates a new TStatus instance using the specified properties.
             * @param [properties] Properties to set
             * @returns TStatus instance
             */
            public static create(properties?: com.example.ITStatus): com.example.TStatus;

            /**
             * Encodes the specified TStatus message. Does not implicitly {@link com.example.TStatus.verify|verify} messages.
             * @param message TStatus message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: com.example.ITStatus, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified TStatus message, length delimited. Does not implicitly {@link com.example.TStatus.verify|verify} messages.
             * @param message TStatus message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: com.example.ITStatus, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes a TStatus message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns TStatus
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): com.example.TStatus;

            /**
             * Decodes a TStatus message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns TStatus
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): com.example.TStatus;

            /**
             * Verifies a TStatus message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates a TStatus message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns TStatus
             */
            public static fromObject(object: { [k: string]: any }): com.example.TStatus;

            /**
             * Creates a plain object from a TStatus message. Also converts values to other types if specified.
             * @param message TStatus
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: com.example.TStatus, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this TStatus to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for TStatus
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }

        /** Properties of a SInfo. */
        interface ISInfo {

            /** SInfo a */
            a?: (number|null);

            /** SInfo b */
            b?: (number|null);

            /** SInfo c */
            c?: (number|Long|null);

            /** SInfo d */
            d?: (string|null);

            /** SInfo e */
            e?: (number|Long|null);

            /** SInfo f */
            f?: (string|null);
        }

        /** Represents a SInfo. */
        class SInfo implements ISInfo {

            /**
             * Constructs a new SInfo.
             * @param [properties] Properties to set
             */
            constructor(properties?: com.example.ISInfo);

            /** SInfo a. */
            public a: number;

            /** SInfo b. */
            public b: number;

            /** SInfo c. */
            public c: (number|Long);

            /** SInfo d. */
            public d: string;

            /** SInfo e. */
            public e: (number|Long);

            /** SInfo f. */
            public f: string;

            /**
             * Creates a new SInfo instance using the specified properties.
             * @param [properties] Properties to set
             * @returns SInfo instance
             */
            public static create(properties?: com.example.ISInfo): com.example.SInfo;

            /**
             * Encodes the specified SInfo message. Does not implicitly {@link com.example.SInfo.verify|verify} messages.
             * @param message SInfo message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: com.example.ISInfo, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified SInfo message, length delimited. Does not implicitly {@link com.example.SInfo.verify|verify} messages.
             * @param message SInfo message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: com.example.ISInfo, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes a SInfo message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns SInfo
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): com.example.SInfo;

            /**
             * Decodes a SInfo message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns SInfo
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): com.example.SInfo;

            /**
             * Verifies a SInfo message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates a SInfo message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns SInfo
             */
            public static fromObject(object: { [k: string]: any }): com.example.SInfo;

            /**
             * Creates a plain object from a SInfo message. Also converts values to other types if specified.
             * @param message SInfo
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: com.example.SInfo, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this SInfo to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for SInfo
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }

        /** Properties of a FSource. */
        interface IFSource {

            /** FSource a */
            a?: (number|null);

            /** FSource b */
            b?: (number|Long|null);
        }

        /** Represents a FSource. */
        class FSource implements IFSource {

            /**
             * Constructs a new FSource.
             * @param [properties] Properties to set
             */
            constructor(properties?: com.example.IFSource);

            /** FSource a. */
            public a: number;

            /** FSource b. */
            public b: (number|Long);

            /**
             * Creates a new FSource instance using the specified properties.
             * @param [properties] Properties to set
             * @returns FSource instance
             */
            public static create(properties?: com.example.IFSource): com.example.FSource;

            /**
             * Encodes the specified FSource message. Does not implicitly {@link com.example.FSource.verify|verify} messages.
             * @param message FSource message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: com.example.IFSource, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified FSource message, length delimited. Does not implicitly {@link com.example.FSource.verify|verify} messages.
             * @param message FSource message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: com.example.IFSource, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes a FSource message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns FSource
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): com.example.FSource;

            /**
             * Decodes a FSource message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns FSource
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): com.example.FSource;

            /**
             * Verifies a FSource message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates a FSource message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns FSource
             */
            public static fromObject(object: { [k: string]: any }): com.example.FSource;

            /**
             * Creates a plain object from a FSource message. Also converts values to other types if specified.
             * @param message FSource
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: com.example.FSource, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this FSource to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for FSource
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }
    }
}

/** Properties of a DefaultValuesExample. */
export interface IDefaultValuesExample {

    /** DefaultValuesExample defaultInt32 */
    defaultInt32?: (number|null);

    /** DefaultValuesExample defaultSint32 */
    defaultSint32?: (number|null);

    /** DefaultValuesExample defaultSfixed32 */
    defaultSfixed32?: (number|null);

    /** DefaultValuesExample defaultUint32 */
    defaultUint32?: (number|null);

    /** DefaultValuesExample defaultFixed32 */
    defaultFixed32?: (number|null);

    /** DefaultValuesExample defaultInt64 */
    defaultInt64?: (number|Long|null);

    /** DefaultValuesExample defaultSint64 */
    defaultSint64?: (number|Long|null);

    /** DefaultValuesExample defaultSfixed64 */
    defaultSfixed64?: (number|Long|null);

    /** DefaultValuesExample defaultUint64 */
    defaultUint64?: (number|Long|null);

    /** DefaultValuesExample defaultFixed64 */
    defaultFixed64?: (number|Long|null);

    /** DefaultValuesExample defaultFloat */
    defaultFloat?: (number|null);

    /** DefaultValuesExample defaultFloatInf */
    defaultFloatInf?: (number|null);

    /** DefaultValuesExample defaultFloatNegInf */
    defaultFloatNegInf?: (number|null);

    /** DefaultValuesExample defaultFloatNan */
    defaultFloatNan?: (number|null);

    /** DefaultValuesExample defaultDouble */
    defaultDouble?: (number|null);

    /** DefaultValuesExample defaultDoubleInf */
    defaultDoubleInf?: (number|null);

    /** DefaultValuesExample defaultDoubleNegInf */
    defaultDoubleNegInf?: (number|null);

    /** DefaultValuesExample defaultDoubleNan */
    defaultDoubleNan?: (number|null);

    /** DefaultValuesExample defaultBoolTrue */
    defaultBoolTrue?: (boolean|null);

    /** DefaultValuesExample defaultBoolFalse */
    defaultBoolFalse?: (boolean|null);

    /** DefaultValuesExample defaultStringEmpty */
    defaultStringEmpty?: (string|null);

    /** DefaultValuesExample defaultStringText */
    defaultStringText?: (string|null);

    /** DefaultValuesExample defaultStringEscape */
    defaultStringEscape?: (string|null);

    /** DefaultValuesExample defaultBytesEmpty */
    defaultBytesEmpty?: (Uint8Array|null);

    /** DefaultValuesExample defaultBytesAscii */
    defaultBytesAscii?: (Uint8Array|null);

    /** DefaultValuesExample defaultBytesHex */
    defaultBytesHex?: (Uint8Array|null);

    /** DefaultValuesExample defaultEnumExplicit */
    defaultEnumExplicit?: (DefaultValuesExample.Color|null);

    /** DefaultValuesExample defaultEnumImplicit */
    defaultEnumImplicit?: (DefaultValuesExample.Color|null);

    /** DefaultValuesExample defaultMessage */
    defaultMessage?: (DefaultValuesExample.IInner|null);
}

/** Represents a DefaultValuesExample. */
export class DefaultValuesExample implements IDefaultValuesExample {

    /**
     * Constructs a new DefaultValuesExample.
     * @param [properties] Properties to set
     */
    constructor(properties?: IDefaultValuesExample);

    /** DefaultValuesExample defaultInt32. */
    public defaultInt32: number;

    /** DefaultValuesExample defaultSint32. */
    public defaultSint32: number;

    /** DefaultValuesExample defaultSfixed32. */
    public defaultSfixed32: number;

    /** DefaultValuesExample defaultUint32. */
    public defaultUint32: number;

    /** DefaultValuesExample defaultFixed32. */
    public defaultFixed32: number;

    /** DefaultValuesExample defaultInt64. */
    public defaultInt64: (number|Long);

    /** DefaultValuesExample defaultSint64. */
    public defaultSint64: (number|Long);

    /** DefaultValuesExample defaultSfixed64. */
    public defaultSfixed64: (number|Long);

    /** DefaultValuesExample defaultUint64. */
    public defaultUint64: (number|Long);

    /** DefaultValuesExample defaultFixed64. */
    public defaultFixed64: (number|Long);

    /** DefaultValuesExample defaultFloat. */
    public defaultFloat: number;

    /** DefaultValuesExample defaultFloatInf. */
    public defaultFloatInf: number;

    /** DefaultValuesExample defaultFloatNegInf. */
    public defaultFloatNegInf: number;

    /** DefaultValuesExample defaultFloatNan. */
    public defaultFloatNan: number;

    /** DefaultValuesExample defaultDouble. */
    public defaultDouble: number;

    /** DefaultValuesExample defaultDoubleInf. */
    public defaultDoubleInf: number;

    /** DefaultValuesExample defaultDoubleNegInf. */
    public defaultDoubleNegInf: number;

    /** DefaultValuesExample defaultDoubleNan. */
    public defaultDoubleNan: number;

    /** DefaultValuesExample defaultBoolTrue. */
    public defaultBoolTrue: boolean;

    /** DefaultValuesExample defaultBoolFalse. */
    public defaultBoolFalse: boolean;

    /** DefaultValuesExample defaultStringEmpty. */
    public defaultStringEmpty: string;

    /** DefaultValuesExample defaultStringText. */
    public defaultStringText: string;

    /** DefaultValuesExample defaultStringEscape. */
    public defaultStringEscape: string;

    /** DefaultValuesExample defaultBytesEmpty. */
    public defaultBytesEmpty: Uint8Array;

    /** DefaultValuesExample defaultBytesAscii. */
    public defaultBytesAscii: Uint8Array;

    /** DefaultValuesExample defaultBytesHex. */
    public defaultBytesHex: Uint8Array;

    /** DefaultValuesExample defaultEnumExplicit. */
    public defaultEnumExplicit: DefaultValuesExample.Color;

    /** DefaultValuesExample defaultEnumImplicit. */
    public defaultEnumImplicit: DefaultValuesExample.Color;

    /** DefaultValuesExample defaultMessage. */
    public defaultMessage?: (DefaultValuesExample.IInner|null);

    /**
     * Creates a new DefaultValuesExample instance using the specified properties.
     * @param [properties] Properties to set
     * @returns DefaultValuesExample instance
     */
    public static create(properties?: IDefaultValuesExample): DefaultValuesExample;

    /**
     * Encodes the specified DefaultValuesExample message. Does not implicitly {@link DefaultValuesExample.verify|verify} messages.
     * @param message DefaultValuesExample message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: IDefaultValuesExample, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified DefaultValuesExample message, length delimited. Does not implicitly {@link DefaultValuesExample.verify|verify} messages.
     * @param message DefaultValuesExample message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: IDefaultValuesExample, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a DefaultValuesExample message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns DefaultValuesExample
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): DefaultValuesExample;

    /**
     * Decodes a DefaultValuesExample message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns DefaultValuesExample
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): DefaultValuesExample;

    /**
     * Verifies a DefaultValuesExample message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a DefaultValuesExample message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns DefaultValuesExample
     */
    public static fromObject(object: { [k: string]: any }): DefaultValuesExample;

    /**
     * Creates a plain object from a DefaultValuesExample message. Also converts values to other types if specified.
     * @param message DefaultValuesExample
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: DefaultValuesExample, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this DefaultValuesExample to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for DefaultValuesExample
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

export namespace DefaultValuesExample {

    /** Color enum. */
    enum Color {
        RED = 0,
        GREEN = 1,
        BLUE = 2,
        MAGENTA = 3
    }

    /** Properties of an Inner. */
    interface IInner {

        /** Inner note */
        note?: (string|null);

        /** Inner value */
        value?: (number|null);
    }

    /** Represents an Inner. */
    class Inner implements IInner {

        /**
         * Constructs a new Inner.
         * @param [properties] Properties to set
         */
        constructor(properties?: DefaultValuesExample.IInner);

        /** Inner note. */
        public note: string;

        /** Inner value. */
        public value: number;

        /**
         * Creates a new Inner instance using the specified properties.
         * @param [properties] Properties to set
         * @returns Inner instance
         */
        public static create(properties?: DefaultValuesExample.IInner): DefaultValuesExample.Inner;

        /**
         * Encodes the specified Inner message. Does not implicitly {@link DefaultValuesExample.Inner.verify|verify} messages.
         * @param message Inner message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: DefaultValuesExample.IInner, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified Inner message, length delimited. Does not implicitly {@link DefaultValuesExample.Inner.verify|verify} messages.
         * @param message Inner message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: DefaultValuesExample.IInner, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes an Inner message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns Inner
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): DefaultValuesExample.Inner;

        /**
         * Decodes an Inner message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns Inner
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): DefaultValuesExample.Inner;

        /**
         * Verifies an Inner message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates an Inner message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns Inner
         */
        public static fromObject(object: { [k: string]: any }): DefaultValuesExample.Inner;

        /**
         * Creates a plain object from an Inner message. Also converts values to other types if specified.
         * @param message Inner
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: DefaultValuesExample.Inner, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this Inner to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for Inner
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }
}

/** enum_test_pb2_enum enum. */
export enum enum_test_pb2_enum {
    ENUM_TEST_PB2_UNKNOWN = 0,
    ENUM_TEST_PB2_ACTIVE = 1,
    ENUM_TEST_PB2_INACTIVE = 2
}

/** Represents an enum_test_pb2. */
export class enum_test_pb2 implements Ienum_test_pb2 {

    /**
     * Constructs a new enum_test_pb2.
     * @param [properties] Properties to set
     */
    constructor(properties?: Ienum_test_pb2);

    /** enum_test_pb2 requiredIntegerEnum. */
    public requiredIntegerEnum: enum_test_pb2_enum;

    /**
     * Creates a new enum_test_pb2 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns enum_test_pb2 instance
     */
    public static create(properties?: Ienum_test_pb2): enum_test_pb2;

    /**
     * Encodes the specified enum_test_pb2 message. Does not implicitly {@link enum_test_pb2.verify|verify} messages.
     * @param message enum_test_pb2 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Ienum_test_pb2, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified enum_test_pb2 message, length delimited. Does not implicitly {@link enum_test_pb2.verify|verify} messages.
     * @param message enum_test_pb2 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Ienum_test_pb2, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes an enum_test_pb2 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns enum_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): enum_test_pb2;

    /**
     * Decodes an enum_test_pb2 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns enum_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): enum_test_pb2;

    /**
     * Verifies an enum_test_pb2 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates an enum_test_pb2 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns enum_test_pb2
     */
    public static fromObject(object: { [k: string]: any }): enum_test_pb2;

    /**
     * Creates a plain object from an enum_test_pb2 message. Also converts values to other types if specified.
     * @param message enum_test_pb2
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: enum_test_pb2, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this enum_test_pb2 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for enum_test_pb2
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** enum_test_pb3_enum enum. */
export enum enum_test_pb3_enum {
    ENUM_TEST_PB3_UNKNOWN = 0,
    ENUM_TEST_PB3_ACTIVE = 1,
    ENUM_TEST_PB3_INACTIVE = 2
}

/** Represents an enum_test_pb3. */
export class enum_test_pb3 implements Ienum_test_pb3 {

    /**
     * Constructs a new enum_test_pb3.
     * @param [properties] Properties to set
     */
    constructor(properties?: Ienum_test_pb3);

    /** enum_test_pb3 singularIntegerEnum. */
    public singularIntegerEnum: enum_test_pb3_enum;

    /** enum_test_pb3 optionalIntegerEnum. */
    public optionalIntegerEnum?: (enum_test_pb3_enum|null);

    /** enum_test_pb3 repeatedIntegerEnum. */
    public repeatedIntegerEnum: enum_test_pb3_enum[];

    /** enum_test_pb3 innerEnum_. */
    public innerEnum_: enum_test_pb3.inner_enum;

    /** enum_test_pb3 _optionalIntegerEnum. */
    public _optionalIntegerEnum?: "optionalIntegerEnum";

    /**
     * Creates a new enum_test_pb3 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns enum_test_pb3 instance
     */
    public static create(properties?: Ienum_test_pb3): enum_test_pb3;

    /**
     * Encodes the specified enum_test_pb3 message. Does not implicitly {@link enum_test_pb3.verify|verify} messages.
     * @param message enum_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Ienum_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified enum_test_pb3 message, length delimited. Does not implicitly {@link enum_test_pb3.verify|verify} messages.
     * @param message enum_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Ienum_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes an enum_test_pb3 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns enum_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): enum_test_pb3;

    /**
     * Decodes an enum_test_pb3 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns enum_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): enum_test_pb3;

    /**
     * Verifies an enum_test_pb3 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates an enum_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns enum_test_pb3
     */
    public static fromObject(object: { [k: string]: any }): enum_test_pb3;

    /**
     * Creates a plain object from an enum_test_pb3 message. Also converts values to other types if specified.
     * @param message enum_test_pb3
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: enum_test_pb3, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this enum_test_pb3 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for enum_test_pb3
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

export namespace enum_test_pb3 {

    /** inner_enum enum. */
    enum inner_enum {
        inner_enum_UNKNOWN = 0,
        inner_enum_ACTIVE = 1,
        inner_enum_INACTIVE = 2,
        inner_enum_INACTIVE2 = 3
    }
}

/** Namespace string. */
export namespace string {

    /** Properties of a keywords_test_pb3_outer_message. */
    interface Ikeywords_test_pb3_outer_message {

        /** keywords_test_pb3_outer_message content */
        content?: (string|null);
    }

    /** Represents a keywords_test_pb3_outer_message. */
    class keywords_test_pb3_outer_message implements Ikeywords_test_pb3_outer_message {

        /**
         * Constructs a new keywords_test_pb3_outer_message.
         * @param [properties] Properties to set
         */
        constructor(properties?: string.Ikeywords_test_pb3_outer_message);

        /** keywords_test_pb3_outer_message content. */
        public content: string;

        /**
         * Creates a new keywords_test_pb3_outer_message instance using the specified properties.
         * @param [properties] Properties to set
         * @returns keywords_test_pb3_outer_message instance
         */
        public static create(properties?: string.Ikeywords_test_pb3_outer_message): string.keywords_test_pb3_outer_message;

        /**
         * Encodes the specified keywords_test_pb3_outer_message message. Does not implicitly {@link string.keywords_test_pb3_outer_message.verify|verify} messages.
         * @param message keywords_test_pb3_outer_message message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: string.Ikeywords_test_pb3_outer_message, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified keywords_test_pb3_outer_message message, length delimited. Does not implicitly {@link string.keywords_test_pb3_outer_message.verify|verify} messages.
         * @param message keywords_test_pb3_outer_message message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: string.Ikeywords_test_pb3_outer_message, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes a keywords_test_pb3_outer_message message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns keywords_test_pb3_outer_message
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): string.keywords_test_pb3_outer_message;

        /**
         * Decodes a keywords_test_pb3_outer_message message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns keywords_test_pb3_outer_message
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): string.keywords_test_pb3_outer_message;

        /**
         * Verifies a keywords_test_pb3_outer_message message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates a keywords_test_pb3_outer_message message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns keywords_test_pb3_outer_message
         */
        public static fromObject(object: { [k: string]: any }): string.keywords_test_pb3_outer_message;

        /**
         * Creates a plain object from a keywords_test_pb3_outer_message message. Also converts values to other types if specified.
         * @param message keywords_test_pb3_outer_message
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: string.keywords_test_pb3_outer_message, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this keywords_test_pb3_outer_message to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for keywords_test_pb3_outer_message
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }

    /** Properties of a keywords_test_pb3. */
    interface Ikeywords_test_pb3 {

        /** keywords_test_pb3 string */
        string?: (string|null);
    }

    /** Represents a keywords_test_pb3. */
    class keywords_test_pb3 implements Ikeywords_test_pb3 {

        /**
         * Constructs a new keywords_test_pb3.
         * @param [properties] Properties to set
         */
        constructor(properties?: string.Ikeywords_test_pb3);

        /** keywords_test_pb3 string. */
        public string: string;

        /**
         * Creates a new keywords_test_pb3 instance using the specified properties.
         * @param [properties] Properties to set
         * @returns keywords_test_pb3 instance
         */
        public static create(properties?: string.Ikeywords_test_pb3): string.keywords_test_pb3;

        /**
         * Encodes the specified keywords_test_pb3 message. Does not implicitly {@link string.keywords_test_pb3.verify|verify} messages.
         * @param message keywords_test_pb3 message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: string.Ikeywords_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified keywords_test_pb3 message, length delimited. Does not implicitly {@link string.keywords_test_pb3.verify|verify} messages.
         * @param message keywords_test_pb3 message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: string.Ikeywords_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes a keywords_test_pb3 message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns keywords_test_pb3
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): string.keywords_test_pb3;

        /**
         * Decodes a keywords_test_pb3 message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns keywords_test_pb3
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): string.keywords_test_pb3;

        /**
         * Verifies a keywords_test_pb3 message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates a keywords_test_pb3 message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns keywords_test_pb3
         */
        public static fromObject(object: { [k: string]: any }): string.keywords_test_pb3;

        /**
         * Creates a plain object from a keywords_test_pb3 message. Also converts values to other types if specified.
         * @param message keywords_test_pb3
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: string.keywords_test_pb3, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this keywords_test_pb3 to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for keywords_test_pb3
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }

    /** Properties of a string. */
    interface Istring {

        /** string string */
        string?: (string|null);

        /** string outerMessage */
        outerMessage?: (string.Ikeywords_test_pb3_outer_message|null);

        /** string innerMessage */
        innerMessage?: (string.string.Ikeywords_test_pb3_inner_message|null);
    }

    /** Represents a string. */
    class string implements Istring {

        /**
         * Constructs a new string.
         * @param [properties] Properties to set
         */
        constructor(properties?: string.Istring);

        /** string string. */
        public string: string;

        /** string outerMessage. */
        public outerMessage?: (string.Ikeywords_test_pb3_outer_message|null);

        /** string innerMessage. */
        public innerMessage?: (string.string.Ikeywords_test_pb3_inner_message|null);

        /**
         * Creates a new string instance using the specified properties.
         * @param [properties] Properties to set
         * @returns string instance
         */
        public static create(properties?: string.Istring): string.string;

        /**
         * Encodes the specified string message. Does not implicitly {@link string.string.verify|verify} messages.
         * @param message string message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: string.Istring, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified string message, length delimited. Does not implicitly {@link string.string.verify|verify} messages.
         * @param message string message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: string.Istring, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes a string message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns string
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): string.string;

        /**
         * Decodes a string message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns string
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): string.string;

        /**
         * Verifies a string message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates a string message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns string
         */
        public static fromObject(object: { [k: string]: any }): string.string;

        /**
         * Creates a plain object from a string message. Also converts values to other types if specified.
         * @param message string
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: string.string, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this string to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for string
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }

    namespace string {

        /** Properties of a keywords_test_pb3_inner_message. */
        interface Ikeywords_test_pb3_inner_message {

            /** keywords_test_pb3_inner_message content */
            content?: (string|null);
        }

        /** Represents a keywords_test_pb3_inner_message. */
        class keywords_test_pb3_inner_message implements Ikeywords_test_pb3_inner_message {

            /**
             * Constructs a new keywords_test_pb3_inner_message.
             * @param [properties] Properties to set
             */
            constructor(properties?: string.string.Ikeywords_test_pb3_inner_message);

            /** keywords_test_pb3_inner_message content. */
            public content: string;

            /**
             * Creates a new keywords_test_pb3_inner_message instance using the specified properties.
             * @param [properties] Properties to set
             * @returns keywords_test_pb3_inner_message instance
             */
            public static create(properties?: string.string.Ikeywords_test_pb3_inner_message): string.string.keywords_test_pb3_inner_message;

            /**
             * Encodes the specified keywords_test_pb3_inner_message message. Does not implicitly {@link string.string.keywords_test_pb3_inner_message.verify|verify} messages.
             * @param message keywords_test_pb3_inner_message message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: string.string.Ikeywords_test_pb3_inner_message, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified keywords_test_pb3_inner_message message, length delimited. Does not implicitly {@link string.string.keywords_test_pb3_inner_message.verify|verify} messages.
             * @param message keywords_test_pb3_inner_message message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: string.string.Ikeywords_test_pb3_inner_message, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes a keywords_test_pb3_inner_message message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns keywords_test_pb3_inner_message
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): string.string.keywords_test_pb3_inner_message;

            /**
             * Decodes a keywords_test_pb3_inner_message message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns keywords_test_pb3_inner_message
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): string.string.keywords_test_pb3_inner_message;

            /**
             * Verifies a keywords_test_pb3_inner_message message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates a keywords_test_pb3_inner_message message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns keywords_test_pb3_inner_message
             */
            public static fromObject(object: { [k: string]: any }): string.string.keywords_test_pb3_inner_message;

            /**
             * Creates a plain object from a keywords_test_pb3_inner_message message. Also converts values to other types if specified.
             * @param message keywords_test_pb3_inner_message
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: string.string.keywords_test_pb3_inner_message, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this keywords_test_pb3_inner_message to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for keywords_test_pb3_inner_message
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }
    }

    /** Properties of a PB_string. */
    interface IPB_string {

        /** PB_string string */
        string?: (string|null);
    }

    /** Represents a PB_string. */
    class PB_string implements IPB_string {

        /**
         * Constructs a new PB_string.
         * @param [properties] Properties to set
         */
        constructor(properties?: string.IPB_string);

        /** PB_string string. */
        public string: string;

        /**
         * Creates a new PB_string instance using the specified properties.
         * @param [properties] Properties to set
         * @returns PB_string instance
         */
        public static create(properties?: string.IPB_string): string.PB_string;

        /**
         * Encodes the specified PB_string message. Does not implicitly {@link string.PB_string.verify|verify} messages.
         * @param message PB_string message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: string.IPB_string, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified PB_string message, length delimited. Does not implicitly {@link string.PB_string.verify|verify} messages.
         * @param message PB_string message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: string.IPB_string, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes a PB_string message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns PB_string
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): string.PB_string;

        /**
         * Decodes a PB_string message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns PB_string
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): string.PB_string;

        /**
         * Verifies a PB_string message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates a PB_string message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns PB_string
         */
        public static fromObject(object: { [k: string]: any }): string.PB_string;

        /**
         * Creates a plain object from a PB_string message. Also converts values to other types if specified.
         * @param message PB_string
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: string.PB_string, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this PB_string to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for PB_string
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }
}

/** Represents a map_test_pb3_inner. */
export class map_test_pb3_inner implements Imap_test_pb3_inner {

    /**
     * Constructs a new map_test_pb3_inner.
     * @param [properties] Properties to set
     */
    constructor(properties?: Imap_test_pb3_inner);

    /** map_test_pb3_inner content. */
    public content: string;

    /**
     * Creates a new map_test_pb3_inner instance using the specified properties.
     * @param [properties] Properties to set
     * @returns map_test_pb3_inner instance
     */
    public static create(properties?: Imap_test_pb3_inner): map_test_pb3_inner;

    /**
     * Encodes the specified map_test_pb3_inner message. Does not implicitly {@link map_test_pb3_inner.verify|verify} messages.
     * @param message map_test_pb3_inner message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Imap_test_pb3_inner, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified map_test_pb3_inner message, length delimited. Does not implicitly {@link map_test_pb3_inner.verify|verify} messages.
     * @param message map_test_pb3_inner message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Imap_test_pb3_inner, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a map_test_pb3_inner message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns map_test_pb3_inner
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): map_test_pb3_inner;

    /**
     * Decodes a map_test_pb3_inner message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns map_test_pb3_inner
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): map_test_pb3_inner;

    /**
     * Verifies a map_test_pb3_inner message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a map_test_pb3_inner message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns map_test_pb3_inner
     */
    public static fromObject(object: { [k: string]: any }): map_test_pb3_inner;

    /**
     * Creates a plain object from a map_test_pb3_inner message. Also converts values to other types if specified.
     * @param message map_test_pb3_inner
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: map_test_pb3_inner, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this map_test_pb3_inner to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for map_test_pb3_inner
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** map_test_pb3_enum enum. */
export enum map_test_pb3_enum {
    UNKNOWN = 0,
    ACTIVE = 1,
    INACTIVE = 2
}

/** Represents a map_test_pb3. */
export class map_test_pb3 implements Imap_test_pb3 {

    /**
     * Constructs a new map_test_pb3.
     * @param [properties] Properties to set
     */
    constructor(properties?: Imap_test_pb3);

    /** map_test_pb3 mapInt32Int32. */
    public mapInt32Int32: { [k: string]: number };

    /** map_test_pb3 mapInt64Int64. */
    public mapInt64Int64: { [k: string]: (number|Long) };

    /** map_test_pb3 mapUint32Uint32. */
    public mapUint32Uint32: { [k: string]: number };

    /** map_test_pb3 mapUint64Uint64. */
    public mapUint64Uint64: { [k: string]: (number|Long) };

    /** map_test_pb3 mapSint32Sint32. */
    public mapSint32Sint32: { [k: string]: number };

    /** map_test_pb3 mapSint64Sint64. */
    public mapSint64Sint64: { [k: string]: (number|Long) };

    /** map_test_pb3 mapFixed32Fixed32. */
    public mapFixed32Fixed32: { [k: string]: number };

    /** map_test_pb3 mapFixed64Fixed64. */
    public mapFixed64Fixed64: { [k: string]: (number|Long) };

    /** map_test_pb3 mapSfixed32Sfixed32. */
    public mapSfixed32Sfixed32: { [k: string]: number };

    /** map_test_pb3 mapSfixed64Sfixed64. */
    public mapSfixed64Sfixed64: { [k: string]: (number|Long) };

    /** map_test_pb3 mapBoolBool. */
    public mapBoolBool: { [k: string]: boolean };

    /** map_test_pb3 mapStringString. */
    public mapStringString: { [k: string]: string };

    /** map_test_pb3 mapStringFloat. */
    public mapStringFloat: { [k: string]: number };

    /** map_test_pb3 mapStringDouble. */
    public mapStringDouble: { [k: string]: number };

    /** map_test_pb3 mapStringBytes. */
    public mapStringBytes: { [k: string]: Uint8Array };

    /** map_test_pb3 mapStringEnum. */
    public mapStringEnum: { [k: string]: map_test_pb3_enum };

    /** map_test_pb3 mapStringMessage. */
    public mapStringMessage: { [k: string]: Imap_test_pb3_inner };

    /**
     * Creates a new map_test_pb3 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns map_test_pb3 instance
     */
    public static create(properties?: Imap_test_pb3): map_test_pb3;

    /**
     * Encodes the specified map_test_pb3 message. Does not implicitly {@link map_test_pb3.verify|verify} messages.
     * @param message map_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Imap_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified map_test_pb3 message, length delimited. Does not implicitly {@link map_test_pb3.verify|verify} messages.
     * @param message map_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Imap_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a map_test_pb3 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns map_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): map_test_pb3;

    /**
     * Decodes a map_test_pb3 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns map_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): map_test_pb3;

    /**
     * Verifies a map_test_pb3 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a map_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns map_test_pb3
     */
    public static fromObject(object: { [k: string]: any }): map_test_pb3;

    /**
     * Creates a plain object from a map_test_pb3 message. Also converts values to other types if specified.
     * @param message map_test_pb3
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: map_test_pb3, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this map_test_pb3 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for map_test_pb3
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** Represents a nested_test_pb3. */
export class nested_test_pb3 implements Inested_test_pb3 {

    /**
     * Constructs a new nested_test_pb3.
     * @param [properties] Properties to set
     */
    constructor(properties?: Inested_test_pb3);

    /** nested_test_pb3 nestedMessage. */
    public nestedMessage?: (nested_test_pb3.Inested_test_pb3_message|null);

    /** nested_test_pb3 nestedEnum. */
    public nestedEnum: nested_test_pb3.nested_test_pb3_enum;

    /**
     * Creates a new nested_test_pb3 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns nested_test_pb3 instance
     */
    public static create(properties?: Inested_test_pb3): nested_test_pb3;

    /**
     * Encodes the specified nested_test_pb3 message. Does not implicitly {@link nested_test_pb3.verify|verify} messages.
     * @param message nested_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Inested_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified nested_test_pb3 message, length delimited. Does not implicitly {@link nested_test_pb3.verify|verify} messages.
     * @param message nested_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Inested_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a nested_test_pb3 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns nested_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): nested_test_pb3;

    /**
     * Decodes a nested_test_pb3 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns nested_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): nested_test_pb3;

    /**
     * Verifies a nested_test_pb3 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a nested_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns nested_test_pb3
     */
    public static fromObject(object: { [k: string]: any }): nested_test_pb3;

    /**
     * Creates a plain object from a nested_test_pb3 message. Also converts values to other types if specified.
     * @param message nested_test_pb3
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: nested_test_pb3, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this nested_test_pb3 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for nested_test_pb3
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

export namespace nested_test_pb3 {

    /** Properties of a nested_test_pb3_message. */
    interface Inested_test_pb3_message {

        /** nested_test_pb3_message content */
        content?: (string|null);
    }

    /** Represents a nested_test_pb3_message. */
    class nested_test_pb3_message implements Inested_test_pb3_message {

        /**
         * Constructs a new nested_test_pb3_message.
         * @param [properties] Properties to set
         */
        constructor(properties?: nested_test_pb3.Inested_test_pb3_message);

        /** nested_test_pb3_message content. */
        public content: string;

        /**
         * Creates a new nested_test_pb3_message instance using the specified properties.
         * @param [properties] Properties to set
         * @returns nested_test_pb3_message instance
         */
        public static create(properties?: nested_test_pb3.Inested_test_pb3_message): nested_test_pb3.nested_test_pb3_message;

        /**
         * Encodes the specified nested_test_pb3_message message. Does not implicitly {@link nested_test_pb3.nested_test_pb3_message.verify|verify} messages.
         * @param message nested_test_pb3_message message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: nested_test_pb3.Inested_test_pb3_message, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified nested_test_pb3_message message, length delimited. Does not implicitly {@link nested_test_pb3.nested_test_pb3_message.verify|verify} messages.
         * @param message nested_test_pb3_message message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: nested_test_pb3.Inested_test_pb3_message, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes a nested_test_pb3_message message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns nested_test_pb3_message
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): nested_test_pb3.nested_test_pb3_message;

        /**
         * Decodes a nested_test_pb3_message message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns nested_test_pb3_message
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): nested_test_pb3.nested_test_pb3_message;

        /**
         * Verifies a nested_test_pb3_message message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates a nested_test_pb3_message message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns nested_test_pb3_message
         */
        public static fromObject(object: { [k: string]: any }): nested_test_pb3.nested_test_pb3_message;

        /**
         * Creates a plain object from a nested_test_pb3_message message. Also converts values to other types if specified.
         * @param message nested_test_pb3_message
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: nested_test_pb3.nested_test_pb3_message, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this nested_test_pb3_message to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for nested_test_pb3_message
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }

    /** nested_test_pb3_enum enum. */
    enum nested_test_pb3_enum {
        UNKNOWN = 0,
        ACTIVE = 1,
        INACTIVE = 2
    }
}

/** oneof_test_pb3_enum enum. */
export enum oneof_test_pb3_enum {
    ONEOF_TEST_PB3_UNKNOWN = 0,
    ONEOF_TEST_PB3_ACTIVE = 1,
    ONEOF_TEST_PB3_INACTIVE = 2
}

/** Represents an oneof_test_pb3_message. */
export class oneof_test_pb3_message implements Ioneof_test_pb3_message {

    /**
     * Constructs a new oneof_test_pb3_message.
     * @param [properties] Properties to set
     */
    constructor(properties?: Ioneof_test_pb3_message);

    /** oneof_test_pb3_message content. */
    public content: string;

    /**
     * Creates a new oneof_test_pb3_message instance using the specified properties.
     * @param [properties] Properties to set
     * @returns oneof_test_pb3_message instance
     */
    public static create(properties?: Ioneof_test_pb3_message): oneof_test_pb3_message;

    /**
     * Encodes the specified oneof_test_pb3_message message. Does not implicitly {@link oneof_test_pb3_message.verify|verify} messages.
     * @param message oneof_test_pb3_message message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Ioneof_test_pb3_message, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified oneof_test_pb3_message message, length delimited. Does not implicitly {@link oneof_test_pb3_message.verify|verify} messages.
     * @param message oneof_test_pb3_message message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Ioneof_test_pb3_message, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes an oneof_test_pb3_message message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns oneof_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): oneof_test_pb3_message;

    /**
     * Decodes an oneof_test_pb3_message message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns oneof_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): oneof_test_pb3_message;

    /**
     * Verifies an oneof_test_pb3_message message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates an oneof_test_pb3_message message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns oneof_test_pb3_message
     */
    public static fromObject(object: { [k: string]: any }): oneof_test_pb3_message;

    /**
     * Creates a plain object from an oneof_test_pb3_message message. Also converts values to other types if specified.
     * @param message oneof_test_pb3_message
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: oneof_test_pb3_message, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this oneof_test_pb3_message to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for oneof_test_pb3_message
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** Represents an oneof_test_pb3. */
export class oneof_test_pb3 implements Ioneof_test_pb3 {

    /**
     * Constructs a new oneof_test_pb3.
     * @param [properties] Properties to set
     */
    constructor(properties?: Ioneof_test_pb3);

    /** oneof_test_pb3 stringInt32_0. */
    public stringInt32_0?: (string|null);

    /** oneof_test_pb3 stringInt32_1. */
    public stringInt32_1?: (number|null);

    /** oneof_test_pb3 stringEnum_0. */
    public stringEnum_0?: (string|null);

    /** oneof_test_pb3 stringEnum_1. */
    public stringEnum_1?: (oneof_test_pb3_enum|null);

    /** oneof_test_pb3 stringMessage_0. */
    public stringMessage_0?: (string|null);

    /** oneof_test_pb3 stringMessage_1. */
    public stringMessage_1?: (Ioneof_test_pb3_message|null);

    /** oneof_test_pb3 onlyone_0. */
    public onlyone_0?: (string|null);

    /** oneof_test_pb3 stringInt32. */
    public stringInt32?: ("stringInt32_0"|"stringInt32_1");

    /** oneof_test_pb3 stringEnum. */
    public stringEnum?: ("stringEnum_0"|"stringEnum_1");

    /** oneof_test_pb3 stringMessage. */
    public stringMessage?: ("stringMessage_0"|"stringMessage_1");

    /** oneof_test_pb3 onlyone. */
    public onlyone?: "onlyone_0";

    /**
     * Creates a new oneof_test_pb3 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns oneof_test_pb3 instance
     */
    public static create(properties?: Ioneof_test_pb3): oneof_test_pb3;

    /**
     * Encodes the specified oneof_test_pb3 message. Does not implicitly {@link oneof_test_pb3.verify|verify} messages.
     * @param message oneof_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Ioneof_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified oneof_test_pb3 message, length delimited. Does not implicitly {@link oneof_test_pb3.verify|verify} messages.
     * @param message oneof_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Ioneof_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes an oneof_test_pb3 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns oneof_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): oneof_test_pb3;

    /**
     * Decodes an oneof_test_pb3 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns oneof_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): oneof_test_pb3;

    /**
     * Verifies an oneof_test_pb3 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates an oneof_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns oneof_test_pb3
     */
    public static fromObject(object: { [k: string]: any }): oneof_test_pb3;

    /**
     * Creates a plain object from an oneof_test_pb3 message. Also converts values to other types if specified.
     * @param message oneof_test_pb3
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: oneof_test_pb3, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this oneof_test_pb3 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for oneof_test_pb3
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** optional_test_pb2_enum enum. */
export enum optional_test_pb2_enum {
    OPTIONAL_TEST_PB2_UNKNOWN = 0,
    OPTIONAL_TEST_PB2_ACTIVE = 1,
    OPTIONAL_TEST_PB2_INACTIVE = 2
}

/** Represents an optional_test_pb2_message. */
export class optional_test_pb2_message implements Ioptional_test_pb2_message {

    /**
     * Constructs a new optional_test_pb2_message.
     * @param [properties] Properties to set
     */
    constructor(properties?: Ioptional_test_pb2_message);

    /** optional_test_pb2_message content. */
    public content: string;

    /**
     * Creates a new optional_test_pb2_message instance using the specified properties.
     * @param [properties] Properties to set
     * @returns optional_test_pb2_message instance
     */
    public static create(properties?: Ioptional_test_pb2_message): optional_test_pb2_message;

    /**
     * Encodes the specified optional_test_pb2_message message. Does not implicitly {@link optional_test_pb2_message.verify|verify} messages.
     * @param message optional_test_pb2_message message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Ioptional_test_pb2_message, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified optional_test_pb2_message message, length delimited. Does not implicitly {@link optional_test_pb2_message.verify|verify} messages.
     * @param message optional_test_pb2_message message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Ioptional_test_pb2_message, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes an optional_test_pb2_message message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns optional_test_pb2_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): optional_test_pb2_message;

    /**
     * Decodes an optional_test_pb2_message message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns optional_test_pb2_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): optional_test_pb2_message;

    /**
     * Verifies an optional_test_pb2_message message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates an optional_test_pb2_message message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns optional_test_pb2_message
     */
    public static fromObject(object: { [k: string]: any }): optional_test_pb2_message;

    /**
     * Creates a plain object from an optional_test_pb2_message message. Also converts values to other types if specified.
     * @param message optional_test_pb2_message
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: optional_test_pb2_message, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this optional_test_pb2_message to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for optional_test_pb2_message
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** Represents an optional_test_pb2. */
export class optional_test_pb2 implements Ioptional_test_pb2 {

    /**
     * Constructs a new optional_test_pb2.
     * @param [properties] Properties to set
     */
    constructor(properties?: Ioptional_test_pb2);

    /** optional_test_pb2 optionalStringNoDefault. */
    public optionalStringNoDefault: string;

    /** optional_test_pb2 optionalStringHasDefault. */
    public optionalStringHasDefault: string;

    /** optional_test_pb2 optionalEnumNoDefault. */
    public optionalEnumNoDefault: optional_test_pb2_enum;

    /** optional_test_pb2 optionalEnumHasDefault. */
    public optionalEnumHasDefault: optional_test_pb2_enum;

    /** optional_test_pb2 optionalMessage. */
    public optionalMessage?: (Ioptional_test_pb2_message|null);

    /** optional_test_pb2 optionalInt64NoDefault. */
    public optionalInt64NoDefault: (number|Long);

    /** optional_test_pb2 optionalInt64HasDefault. */
    public optionalInt64HasDefault: (number|Long);

    /**
     * Creates a new optional_test_pb2 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns optional_test_pb2 instance
     */
    public static create(properties?: Ioptional_test_pb2): optional_test_pb2;

    /**
     * Encodes the specified optional_test_pb2 message. Does not implicitly {@link optional_test_pb2.verify|verify} messages.
     * @param message optional_test_pb2 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Ioptional_test_pb2, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified optional_test_pb2 message, length delimited. Does not implicitly {@link optional_test_pb2.verify|verify} messages.
     * @param message optional_test_pb2 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Ioptional_test_pb2, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes an optional_test_pb2 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns optional_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): optional_test_pb2;

    /**
     * Decodes an optional_test_pb2 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns optional_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): optional_test_pb2;

    /**
     * Verifies an optional_test_pb2 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates an optional_test_pb2 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns optional_test_pb2
     */
    public static fromObject(object: { [k: string]: any }): optional_test_pb2;

    /**
     * Creates a plain object from an optional_test_pb2 message. Also converts values to other types if specified.
     * @param message optional_test_pb2
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: optional_test_pb2, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this optional_test_pb2 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for optional_test_pb2
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** optional_test_pb3_enum enum. */
export enum optional_test_pb3_enum {
    OPTIONAL_TEST_PB3_UNKNOWN = 0,
    OPTIONAL_TEST_PB3_ACTIVE = 1,
    OPTIONAL_TEST_PB3_INACTIVE = 2
}

/** Represents an optional_test_pb3_message. */
export class optional_test_pb3_message implements Ioptional_test_pb3_message {

    /**
     * Constructs a new optional_test_pb3_message.
     * @param [properties] Properties to set
     */
    constructor(properties?: Ioptional_test_pb3_message);

    /** optional_test_pb3_message content. */
    public content: string;

    /**
     * Creates a new optional_test_pb3_message instance using the specified properties.
     * @param [properties] Properties to set
     * @returns optional_test_pb3_message instance
     */
    public static create(properties?: Ioptional_test_pb3_message): optional_test_pb3_message;

    /**
     * Encodes the specified optional_test_pb3_message message. Does not implicitly {@link optional_test_pb3_message.verify|verify} messages.
     * @param message optional_test_pb3_message message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Ioptional_test_pb3_message, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified optional_test_pb3_message message, length delimited. Does not implicitly {@link optional_test_pb3_message.verify|verify} messages.
     * @param message optional_test_pb3_message message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Ioptional_test_pb3_message, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes an optional_test_pb3_message message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns optional_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): optional_test_pb3_message;

    /**
     * Decodes an optional_test_pb3_message message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns optional_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): optional_test_pb3_message;

    /**
     * Verifies an optional_test_pb3_message message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates an optional_test_pb3_message message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns optional_test_pb3_message
     */
    public static fromObject(object: { [k: string]: any }): optional_test_pb3_message;

    /**
     * Creates a plain object from an optional_test_pb3_message message. Also converts values to other types if specified.
     * @param message optional_test_pb3_message
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: optional_test_pb3_message, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this optional_test_pb3_message to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for optional_test_pb3_message
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** Represents an optional_test_pb3. */
export class optional_test_pb3 implements Ioptional_test_pb3 {

    /**
     * Constructs a new optional_test_pb3.
     * @param [properties] Properties to set
     */
    constructor(properties?: Ioptional_test_pb3);

    /** optional_test_pb3 optionalString. */
    public optionalString?: (string|null);

    /** optional_test_pb3 optionalEnum. */
    public optionalEnum?: (optional_test_pb3_enum|null);

    /** optional_test_pb3 optionalMessage. */
    public optionalMessage?: (Ioptional_test_pb3_message|null);

    /** optional_test_pb3 _optionalString. */
    public _optionalString?: "optionalString";

    /** optional_test_pb3 _optionalEnum. */
    public _optionalEnum?: "optionalEnum";

    /** optional_test_pb3 _optionalMessage. */
    public _optionalMessage?: "optionalMessage";

    /**
     * Creates a new optional_test_pb3 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns optional_test_pb3 instance
     */
    public static create(properties?: Ioptional_test_pb3): optional_test_pb3;

    /**
     * Encodes the specified optional_test_pb3 message. Does not implicitly {@link optional_test_pb3.verify|verify} messages.
     * @param message optional_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Ioptional_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified optional_test_pb3 message, length delimited. Does not implicitly {@link optional_test_pb3.verify|verify} messages.
     * @param message optional_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Ioptional_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes an optional_test_pb3 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns optional_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): optional_test_pb3;

    /**
     * Decodes an optional_test_pb3 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns optional_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): optional_test_pb3;

    /**
     * Verifies an optional_test_pb3 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates an optional_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns optional_test_pb3
     */
    public static fromObject(object: { [k: string]: any }): optional_test_pb3;

    /**
     * Creates a plain object from an optional_test_pb3 message. Also converts values to other types if specified.
     * @param message optional_test_pb3
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: optional_test_pb3, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this optional_test_pb3 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for optional_test_pb3
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** Namespace hmprotobuf. */
export namespace hmprotobuf {

    /** Status enum. */
    enum Status {
        UNKNOWN = 0,
        ACTIVE = 1,
        INACTIVE = 2
    }

    /** Properties of an other_person. */
    interface Iother_person {

        /** other_person content */
        content?: (string|null);
    }

    /** Represents an other_person. */
    class other_person implements Iother_person {

        /**
         * Constructs a new other_person.
         * @param [properties] Properties to set
         */
        constructor(properties?: hmprotobuf.Iother_person);

        /** other_person content. */
        public content: string;

        /**
         * Creates a new other_person instance using the specified properties.
         * @param [properties] Properties to set
         * @returns other_person instance
         */
        public static create(properties?: hmprotobuf.Iother_person): hmprotobuf.other_person;

        /**
         * Encodes the specified other_person message. Does not implicitly {@link hmprotobuf.other_person.verify|verify} messages.
         * @param message other_person message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: hmprotobuf.Iother_person, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified other_person message, length delimited. Does not implicitly {@link hmprotobuf.other_person.verify|verify} messages.
         * @param message other_person message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: hmprotobuf.Iother_person, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes an other_person message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns other_person
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): hmprotobuf.other_person;

        /**
         * Decodes an other_person message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns other_person
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): hmprotobuf.other_person;

        /**
         * Verifies an other_person message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates an other_person message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns other_person
         */
        public static fromObject(object: { [k: string]: any }): hmprotobuf.other_person;

        /**
         * Creates a plain object from an other_person message. Also converts values to other types if specified.
         * @param message other_person
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: hmprotobuf.other_person, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this other_person to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for other_person
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }

    /** Properties of a person. */
    interface Iperson {

        /** person singularInt32NoDefault */
        singularInt32NoDefault?: (number|null);

        /** person singularInt64NoDefault */
        singularInt64NoDefault?: (number|Long|null);

        /** person singularSint32NoDefault */
        singularSint32NoDefault?: (number|null);

        /** person singularSint64NoDefault */
        singularSint64NoDefault?: (number|Long|null);

        /** person singularUint32NoDefault */
        singularUint32NoDefault?: (number|null);

        /** person singularUint64NoDefault */
        singularUint64NoDefault?: (number|Long|null);

        /** person singularFixed32NoDefault */
        singularFixed32NoDefault?: (number|null);

        /** person singularFixed64NoDefault */
        singularFixed64NoDefault?: (number|Long|null);

        /** person singularSfixed32NoDefault */
        singularSfixed32NoDefault?: (number|null);

        /** person singularSfixed64NoDefault */
        singularSfixed64NoDefault?: (number|Long|null);

        /** person singularFloatNoDefault */
        singularFloatNoDefault?: (number|null);

        /** person singularDoubleNoDefault */
        singularDoubleNoDefault?: (number|null);

        /** person singularBoolNoDefault */
        singularBoolNoDefault?: (boolean|null);

        /** person singularStringNoDefault */
        singularStringNoDefault?: (string|null);

        /** person singularBytesNoDefault */
        singularBytesNoDefault?: (Uint8Array|null);

        /** person singularEnum */
        singularEnum?: (hmprotobuf.Status|null);

        /** person singularMessage */
        singularMessage?: (pkg1.pkg2.Iuser|null);

        /** person singularMapNoDefault */
        singularMapNoDefault?: ({ [k: string]: number }|null);

        /** person singularAny */
        singularAny?: (google.protobuf.IAny|null);

        /** person singularOneof0_1 */
        singularOneof0_1?: (string|null);

        /** person singularOneof0_2 */
        singularOneof0_2?: (number|null);

        /** person singularOneof1_1 */
        singularOneof1_1?: (number|null);

        /** person singularOneof1_2 */
        singularOneof1_2?: (number|null);

        /** person singularOneof1_3 */
        singularOneof1_3?: (number|null);

        /** person otherPerson_ */
        otherPerson_?: (hmprotobuf.Iother_person|null);

        /** person optionalStringNoDefault */
        optionalStringNoDefault?: (string|null);

        /** person optionalEnum */
        optionalEnum?: (hmprotobuf.Status|null);

        /** person optionalMessage */
        optionalMessage?: (pkg1.pkg2.Iuser|null);

        /** person repeatedStringNoDefault */
        repeatedStringNoDefault?: (string[]|null);

        /** person repeatedEnum */
        repeatedEnum?: (hmprotobuf.Status[]|null);

        /** person repeatedMessage */
        repeatedMessage?: (pkg1.pkg2.Iuser[]|null);
    }

    /** Represents a person. */
    class person implements Iperson {

        /**
         * Constructs a new person.
         * @param [properties] Properties to set
         */
        constructor(properties?: hmprotobuf.Iperson);

        /** person singularInt32NoDefault. */
        public singularInt32NoDefault: number;

        /** person singularInt64NoDefault. */
        public singularInt64NoDefault: (number|Long);

        /** person singularSint32NoDefault. */
        public singularSint32NoDefault: number;

        /** person singularSint64NoDefault. */
        public singularSint64NoDefault: (number|Long);

        /** person singularUint32NoDefault. */
        public singularUint32NoDefault: number;

        /** person singularUint64NoDefault. */
        public singularUint64NoDefault: (number|Long);

        /** person singularFixed32NoDefault. */
        public singularFixed32NoDefault: number;

        /** person singularFixed64NoDefault. */
        public singularFixed64NoDefault: (number|Long);

        /** person singularSfixed32NoDefault. */
        public singularSfixed32NoDefault: number;

        /** person singularSfixed64NoDefault. */
        public singularSfixed64NoDefault: (number|Long);

        /** person singularFloatNoDefault. */
        public singularFloatNoDefault: number;

        /** person singularDoubleNoDefault. */
        public singularDoubleNoDefault: number;

        /** person singularBoolNoDefault. */
        public singularBoolNoDefault: boolean;

        /** person singularStringNoDefault. */
        public singularStringNoDefault: string;

        /** person singularBytesNoDefault. */
        public singularBytesNoDefault: Uint8Array;

        /** person singularEnum. */
        public singularEnum: hmprotobuf.Status;

        /** person singularMessage. */
        public singularMessage?: (pkg1.pkg2.Iuser|null);

        /** person singularMapNoDefault. */
        public singularMapNoDefault: { [k: string]: number };

        /** person singularAny. */
        public singularAny?: (google.protobuf.IAny|null);

        /** person singularOneof0_1. */
        public singularOneof0_1?: (string|null);

        /** person singularOneof0_2. */
        public singularOneof0_2?: (number|null);

        /** person singularOneof1_1. */
        public singularOneof1_1?: (number|null);

        /** person singularOneof1_2. */
        public singularOneof1_2?: (number|null);

        /** person singularOneof1_3. */
        public singularOneof1_3?: (number|null);

        /** person otherPerson_. */
        public otherPerson_?: (hmprotobuf.Iother_person|null);

        /** person optionalStringNoDefault. */
        public optionalStringNoDefault?: (string|null);

        /** person optionalEnum. */
        public optionalEnum?: (hmprotobuf.Status|null);

        /** person optionalMessage. */
        public optionalMessage?: (pkg1.pkg2.Iuser|null);

        /** person repeatedStringNoDefault. */
        public repeatedStringNoDefault: string[];

        /** person repeatedEnum. */
        public repeatedEnum: hmprotobuf.Status[];

        /** person repeatedMessage. */
        public repeatedMessage: pkg1.pkg2.Iuser[];

        /** person result. */
        public result?: ("singularOneof0_1"|"singularOneof0_2");

        /** person pagination. */
        public pagination?: ("singularOneof1_1"|"singularOneof1_2"|"singularOneof1_3");

        /** person _optionalStringNoDefault. */
        public _optionalStringNoDefault?: "optionalStringNoDefault";

        /** person _optionalEnum. */
        public _optionalEnum?: "optionalEnum";

        /** person _optionalMessage. */
        public _optionalMessage?: "optionalMessage";

        /**
         * Creates a new person instance using the specified properties.
         * @param [properties] Properties to set
         * @returns person instance
         */
        public static create(properties?: hmprotobuf.Iperson): hmprotobuf.person;

        /**
         * Encodes the specified person message. Does not implicitly {@link hmprotobuf.person.verify|verify} messages.
         * @param message person message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encode(message: hmprotobuf.Iperson, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Encodes the specified person message, length delimited. Does not implicitly {@link hmprotobuf.person.verify|verify} messages.
         * @param message person message or plain object to encode
         * @param [writer] Writer to encode to
         * @returns Writer
         */
        public static encodeDelimited(message: hmprotobuf.Iperson, writer?: $protobuf.Writer): $protobuf.Writer;

        /**
         * Decodes a person message from the specified reader or buffer.
         * @param reader Reader or buffer to decode from
         * @param [length] Message length if known beforehand
         * @returns person
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): hmprotobuf.person;

        /**
         * Decodes a person message from the specified reader or buffer, length delimited.
         * @param reader Reader or buffer to decode from
         * @returns person
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): hmprotobuf.person;

        /**
         * Verifies a person message.
         * @param message Plain object to verify
         * @returns `null` if valid, otherwise the reason why it is not
         */
        public static verify(message: { [k: string]: any }): (string|null);

        /**
         * Creates a person message from a plain object. Also converts values to their respective internal types.
         * @param object Plain object
         * @returns person
         */
        public static fromObject(object: { [k: string]: any }): hmprotobuf.person;

        /**
         * Creates a plain object from a person message. Also converts values to other types if specified.
         * @param message person
         * @param [options] Conversion options
         * @returns Plain object
         */
        public static toObject(message: hmprotobuf.person, options?: $protobuf.IConversionOptions): { [k: string]: any };

        /**
         * Converts this person to JSON.
         * @returns JSON object
         */
        public toJSON(): { [k: string]: any };

        /**
         * Gets the default type url for person
         * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns The default type url
         */
        public static getTypeUrl(typeUrlPrefix?: string): string;
    }
}

/** Namespace pkg1. */
export namespace pkg1 {

    /** Namespace pkg2. */
    namespace pkg2 {

        /** Status enum. */
        enum Status {
            UNKNOWN = 0,
            ACTIVE = 1,
            INACTIVE = 2
        }

        /** Properties of a user. */
        interface Iuser {

            /** user optionalStringNoDefault */
            optionalStringNoDefault?: (string|null);

            /** user optionalStringDefault */
            optionalStringDefault?: (string|null);

            /** user requiredStringNoDefault */
            requiredStringNoDefault: string;

            /** user requiredStringDefault */
            requiredStringDefault: string;

            /** user repeatedStringNoDefault */
            repeatedStringNoDefault?: (string[]|null);

            /** user .pkg1.pkg2.extraInfo */
            ".pkg1.pkg2.extraInfo"?: (string|null);
        }

        /** Represents a user. */
        class user implements Iuser {

            /**
             * Constructs a new user.
             * @param [properties] Properties to set
             */
            constructor(properties?: pkg1.pkg2.Iuser);

            /** user optionalStringNoDefault. */
            public optionalStringNoDefault: string;

            /** user optionalStringDefault. */
            public optionalStringDefault: string;

            /** user requiredStringNoDefault. */
            public requiredStringNoDefault: string;

            /** user requiredStringDefault. */
            public requiredStringDefault: string;

            /** user repeatedStringNoDefault. */
            public repeatedStringNoDefault: string[];

            /**
             * Creates a new user instance using the specified properties.
             * @param [properties] Properties to set
             * @returns user instance
             */
            public static create(properties?: pkg1.pkg2.Iuser): pkg1.pkg2.user;

            /**
             * Encodes the specified user message. Does not implicitly {@link pkg1.pkg2.user.verify|verify} messages.
             * @param message user message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: pkg1.pkg2.Iuser, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified user message, length delimited. Does not implicitly {@link pkg1.pkg2.user.verify|verify} messages.
             * @param message user message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: pkg1.pkg2.Iuser, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes a user message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns user
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): pkg1.pkg2.user;

            /**
             * Decodes a user message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns user
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): pkg1.pkg2.user;

            /**
             * Verifies a user message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates a user message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns user
             */
            public static fromObject(object: { [k: string]: any }): pkg1.pkg2.user;

            /**
             * Creates a plain object from a user message. Also converts values to other types if specified.
             * @param message user
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: pkg1.pkg2.user, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this user to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for user
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }
    }
}

/** Namespace google. */
export namespace google {

    /** Namespace protobuf. */
    namespace protobuf {

        /** Properties of an Any. */
        interface IAny {

            /** Any type_url */
            type_url?: (string|null);

            /** Any value */
            value?: (Uint8Array|null);
        }

        /** Represents an Any. */
        class Any implements IAny {

            /**
             * Constructs a new Any.
             * @param [properties] Properties to set
             */
            constructor(properties?: google.protobuf.IAny);

            /** Any type_url. */
            public type_url: string;

            /** Any value. */
            public value: Uint8Array;

            /**
             * Creates a new Any instance using the specified properties.
             * @param [properties] Properties to set
             * @returns Any instance
             */
            public static create(properties?: google.protobuf.IAny): google.protobuf.Any;

            /**
             * Encodes the specified Any message. Does not implicitly {@link google.protobuf.Any.verify|verify} messages.
             * @param message Any message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encode(message: google.protobuf.IAny, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Encodes the specified Any message, length delimited. Does not implicitly {@link google.protobuf.Any.verify|verify} messages.
             * @param message Any message or plain object to encode
             * @param [writer] Writer to encode to
             * @returns Writer
             */
            public static encodeDelimited(message: google.protobuf.IAny, writer?: $protobuf.Writer): $protobuf.Writer;

            /**
             * Decodes an Any message from the specified reader or buffer.
             * @param reader Reader or buffer to decode from
             * @param [length] Message length if known beforehand
             * @returns Any
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): google.protobuf.Any;

            /**
             * Decodes an Any message from the specified reader or buffer, length delimited.
             * @param reader Reader or buffer to decode from
             * @returns Any
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): google.protobuf.Any;

            /**
             * Verifies an Any message.
             * @param message Plain object to verify
             * @returns `null` if valid, otherwise the reason why it is not
             */
            public static verify(message: { [k: string]: any }): (string|null);

            /**
             * Creates an Any message from a plain object. Also converts values to their respective internal types.
             * @param object Plain object
             * @returns Any
             */
            public static fromObject(object: { [k: string]: any }): google.protobuf.Any;

            /**
             * Creates a plain object from an Any message. Also converts values to other types if specified.
             * @param message Any
             * @param [options] Conversion options
             * @returns Plain object
             */
            public static toObject(message: google.protobuf.Any, options?: $protobuf.IConversionOptions): { [k: string]: any };

            /**
             * Converts this Any to JSON.
             * @returns JSON object
             */
            public toJSON(): { [k: string]: any };

            /**
             * Gets the default type url for Any
             * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns The default type url
             */
            public static getTypeUrl(typeUrlPrefix?: string): string;
        }
    }
}

/** Represents a person2. */
export class person2 implements Iperson2 {

    /**
     * Constructs a new person2.
     * @param [properties] Properties to set
     */
    constructor(properties?: Iperson2);

    /** person2 user_. */
    public user_?: (pkg1.pkg2.Iuser|null);

    /** person2 user2_. */
    public user2_?: (Iuser2|null);

    /** person2 user3_. */
    public user3_?: (Iuser3|null);

    /**
     * Creates a new person2 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns person2 instance
     */
    public static create(properties?: Iperson2): person2;

    /**
     * Encodes the specified person2 message. Does not implicitly {@link person2.verify|verify} messages.
     * @param message person2 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Iperson2, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified person2 message, length delimited. Does not implicitly {@link person2.verify|verify} messages.
     * @param message person2 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Iperson2, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a person2 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns person2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): person2;

    /**
     * Decodes a person2 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns person2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): person2;

    /**
     * Verifies a person2 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a person2 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns person2
     */
    public static fromObject(object: { [k: string]: any }): person2;

    /**
     * Creates a plain object from a person2 message. Also converts values to other types if specified.
     * @param message person2
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: person2, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this person2 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for person2
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** Represents a user2. */
export class user2 implements Iuser2 {

    /**
     * Constructs a new user2.
     * @param [properties] Properties to set
     */
    constructor(properties?: Iuser2);

    /** user2 optionalStringNoDefault. */
    public optionalStringNoDefault: string;

    /**
     * Creates a new user2 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns user2 instance
     */
    public static create(properties?: Iuser2): user2;

    /**
     * Encodes the specified user2 message. Does not implicitly {@link user2.verify|verify} messages.
     * @param message user2 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Iuser2, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified user2 message, length delimited. Does not implicitly {@link user2.verify|verify} messages.
     * @param message user2 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Iuser2, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a user2 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns user2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): user2;

    /**
     * Decodes a user2 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns user2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): user2;

    /**
     * Verifies a user2 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a user2 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns user2
     */
    public static fromObject(object: { [k: string]: any }): user2;

    /**
     * Creates a plain object from a user2 message. Also converts values to other types if specified.
     * @param message user2
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: user2, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this user2 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for user2
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** Represents a user3. */
export class user3 implements Iuser3 {

    /**
     * Constructs a new user3.
     * @param [properties] Properties to set
     */
    constructor(properties?: Iuser3);

    /** user3 optionalStringNoDefault. */
    public optionalStringNoDefault: string;

    /**
     * Creates a new user3 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns user3 instance
     */
    public static create(properties?: Iuser3): user3;

    /**
     * Encodes the specified user3 message. Does not implicitly {@link user3.verify|verify} messages.
     * @param message user3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Iuser3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified user3 message, length delimited. Does not implicitly {@link user3.verify|verify} messages.
     * @param message user3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Iuser3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a user3 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns user3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): user3;

    /**
     * Decodes a user3 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns user3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): user3;

    /**
     * Verifies a user3 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a user3 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns user3
     */
    public static fromObject(object: { [k: string]: any }): user3;

    /**
     * Creates a plain object from a user3 message. Also converts values to other types if specified.
     * @param message user3
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: user3, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this user3 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for user3
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** repeated_test_pb3_enum enum. */
export enum repeated_test_pb3_enum {
    REPEATED_TEST_PB3_UNKNOWN = 0,
    REPEATED_TEST_PB3_ACTIVE = 1,
    REPEATED_TEST_PB3_INACTIVE = 2
}

/** Represents a repeated_test_pb3_message. */
export class repeated_test_pb3_message implements Irepeated_test_pb3_message {

    /**
     * Constructs a new repeated_test_pb3_message.
     * @param [properties] Properties to set
     */
    constructor(properties?: Irepeated_test_pb3_message);

    /** repeated_test_pb3_message content. */
    public content: string;

    /**
     * Creates a new repeated_test_pb3_message instance using the specified properties.
     * @param [properties] Properties to set
     * @returns repeated_test_pb3_message instance
     */
    public static create(properties?: Irepeated_test_pb3_message): repeated_test_pb3_message;

    /**
     * Encodes the specified repeated_test_pb3_message message. Does not implicitly {@link repeated_test_pb3_message.verify|verify} messages.
     * @param message repeated_test_pb3_message message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Irepeated_test_pb3_message, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified repeated_test_pb3_message message, length delimited. Does not implicitly {@link repeated_test_pb3_message.verify|verify} messages.
     * @param message repeated_test_pb3_message message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Irepeated_test_pb3_message, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a repeated_test_pb3_message message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns repeated_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): repeated_test_pb3_message;

    /**
     * Decodes a repeated_test_pb3_message message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns repeated_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): repeated_test_pb3_message;

    /**
     * Verifies a repeated_test_pb3_message message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a repeated_test_pb3_message message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns repeated_test_pb3_message
     */
    public static fromObject(object: { [k: string]: any }): repeated_test_pb3_message;

    /**
     * Creates a plain object from a repeated_test_pb3_message message. Also converts values to other types if specified.
     * @param message repeated_test_pb3_message
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: repeated_test_pb3_message, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this repeated_test_pb3_message to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for repeated_test_pb3_message
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** Represents a repeated_test_pb3. */
export class repeated_test_pb3 implements Irepeated_test_pb3 {

    /**
     * Constructs a new repeated_test_pb3.
     * @param [properties] Properties to set
     */
    constructor(properties?: Irepeated_test_pb3);

    /** repeated_test_pb3 repeatedString. */
    public repeatedString: string[];

    /** repeated_test_pb3 repeatedBytes. */
    public repeatedBytes: Uint8Array[];

    /** repeated_test_pb3 repeatedEnum. */
    public repeatedEnum: repeated_test_pb3_enum[];

    /** repeated_test_pb3 repeatedMessage. */
    public repeatedMessage: Irepeated_test_pb3_message[];

    /** repeated_test_pb3 repeatedInt64. */
    public repeatedInt64: (number|Long)[];

    /**
     * Creates a new repeated_test_pb3 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns repeated_test_pb3 instance
     */
    public static create(properties?: Irepeated_test_pb3): repeated_test_pb3;

    /**
     * Encodes the specified repeated_test_pb3 message. Does not implicitly {@link repeated_test_pb3.verify|verify} messages.
     * @param message repeated_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Irepeated_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified repeated_test_pb3 message, length delimited. Does not implicitly {@link repeated_test_pb3.verify|verify} messages.
     * @param message repeated_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Irepeated_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a repeated_test_pb3 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns repeated_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): repeated_test_pb3;

    /**
     * Decodes a repeated_test_pb3 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns repeated_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): repeated_test_pb3;

    /**
     * Verifies a repeated_test_pb3 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a repeated_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns repeated_test_pb3
     */
    public static fromObject(object: { [k: string]: any }): repeated_test_pb3;

    /**
     * Creates a plain object from a repeated_test_pb3 message. Also converts values to other types if specified.
     * @param message repeated_test_pb3
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: repeated_test_pb3, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this repeated_test_pb3 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for repeated_test_pb3
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** required_test_pb2_enum enum. */
export enum required_test_pb2_enum {
    REQUIRED_TEST_PB2_UNKNOWN = 0,
    REQUIRED_TEST_PB2_ACTIVE = 1,
    REQUIRED_TEST_PB2_INACTIVE = 2
}

/** Represents a required_test_pb2_message. */
export class required_test_pb2_message implements Irequired_test_pb2_message {

    /**
     * Constructs a new required_test_pb2_message.
     * @param [properties] Properties to set
     */
    constructor(properties?: Irequired_test_pb2_message);

    /** required_test_pb2_message content. */
    public content: string;

    /**
     * Creates a new required_test_pb2_message instance using the specified properties.
     * @param [properties] Properties to set
     * @returns required_test_pb2_message instance
     */
    public static create(properties?: Irequired_test_pb2_message): required_test_pb2_message;

    /**
     * Encodes the specified required_test_pb2_message message. Does not implicitly {@link required_test_pb2_message.verify|verify} messages.
     * @param message required_test_pb2_message message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Irequired_test_pb2_message, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified required_test_pb2_message message, length delimited. Does not implicitly {@link required_test_pb2_message.verify|verify} messages.
     * @param message required_test_pb2_message message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Irequired_test_pb2_message, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a required_test_pb2_message message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns required_test_pb2_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): required_test_pb2_message;

    /**
     * Decodes a required_test_pb2_message message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns required_test_pb2_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): required_test_pb2_message;

    /**
     * Verifies a required_test_pb2_message message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a required_test_pb2_message message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns required_test_pb2_message
     */
    public static fromObject(object: { [k: string]: any }): required_test_pb2_message;

    /**
     * Creates a plain object from a required_test_pb2_message message. Also converts values to other types if specified.
     * @param message required_test_pb2_message
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: required_test_pb2_message, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this required_test_pb2_message to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for required_test_pb2_message
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** Represents a required_test_pb2. */
export class required_test_pb2 implements Irequired_test_pb2 {

    /**
     * Constructs a new required_test_pb2.
     * @param [properties] Properties to set
     */
    constructor(properties?: Irequired_test_pb2);

    /** required_test_pb2 requiredStringNoDefault. */
    public requiredStringNoDefault: string;

    /** required_test_pb2 requiredStringHasDefault. */
    public requiredStringHasDefault: string;

    /** required_test_pb2 requiredBytesNoDefault. */
    public requiredBytesNoDefault: Uint8Array;

    /** required_test_pb2 requiredBytesHasDefault. */
    public requiredBytesHasDefault: Uint8Array;

    /** required_test_pb2 requiredEnumNoDefault. */
    public requiredEnumNoDefault: required_test_pb2_enum;

    /** required_test_pb2 requiredEnumHasDefault. */
    public requiredEnumHasDefault: required_test_pb2_enum;

    /** required_test_pb2 requiredMessage. */
    public requiredMessage: Irequired_test_pb2_message;

    /** required_test_pb2 requiredInt64NoDefault. */
    public requiredInt64NoDefault: (number|Long);

    /** required_test_pb2 requiredInt64HasDefault. */
    public requiredInt64HasDefault: (number|Long);

    /**
     * Creates a new required_test_pb2 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns required_test_pb2 instance
     */
    public static create(properties?: Irequired_test_pb2): required_test_pb2;

    /**
     * Encodes the specified required_test_pb2 message. Does not implicitly {@link required_test_pb2.verify|verify} messages.
     * @param message required_test_pb2 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Irequired_test_pb2, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified required_test_pb2 message, length delimited. Does not implicitly {@link required_test_pb2.verify|verify} messages.
     * @param message required_test_pb2 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Irequired_test_pb2, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a required_test_pb2 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns required_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): required_test_pb2;

    /**
     * Decodes a required_test_pb2 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns required_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): required_test_pb2;

    /**
     * Verifies a required_test_pb2 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a required_test_pb2 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns required_test_pb2
     */
    public static fromObject(object: { [k: string]: any }): required_test_pb2;

    /**
     * Creates a plain object from a required_test_pb2 message. Also converts values to other types if specified.
     * @param message required_test_pb2
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: required_test_pb2, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this required_test_pb2 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for required_test_pb2
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** Represents a simple_test_pb2. */
export class simple_test_pb2 implements Isimple_test_pb2 {

    /**
     * Constructs a new simple_test_pb2.
     * @param [properties] Properties to set
     */
    constructor(properties?: Isimple_test_pb2);

    /** simple_test_pb2 singularInt32. */
    public singularInt32: number;

    /** simple_test_pb2 optionalInt32. */
    public optionalInt32: number;

    /** simple_test_pb2 repeatedInt32. */
    public repeatedInt32: number[];

    /** simple_test_pb2 singularInt64. */
    public singularInt64: (number|Long);

    /** simple_test_pb2 optionalInt64. */
    public optionalInt64: (number|Long);

    /** simple_test_pb2 repeatedInt64. */
    public repeatedInt64: (number|Long)[];

    /** simple_test_pb2 singularUint32. */
    public singularUint32: number;

    /** simple_test_pb2 optionalUint32. */
    public optionalUint32: number;

    /** simple_test_pb2 repeatedUint32. */
    public repeatedUint32: number[];

    /** simple_test_pb2 singularUint64. */
    public singularUint64: (number|Long);

    /** simple_test_pb2 optionalUint64. */
    public optionalUint64: (number|Long);

    /** simple_test_pb2 repeatedUint64. */
    public repeatedUint64: (number|Long)[];

    /** simple_test_pb2 singularSint32. */
    public singularSint32: number;

    /** simple_test_pb2 optionalSint32. */
    public optionalSint32: number;

    /** simple_test_pb2 repeatedSint32. */
    public repeatedSint32: number[];

    /** simple_test_pb2 singularSint64. */
    public singularSint64: (number|Long);

    /** simple_test_pb2 optionalSint64. */
    public optionalSint64: (number|Long);

    /** simple_test_pb2 repeatedSint64. */
    public repeatedSint64: (number|Long)[];

    /** simple_test_pb2 singularFixed32. */
    public singularFixed32: number;

    /** simple_test_pb2 optionalFixed32. */
    public optionalFixed32: number;

    /** simple_test_pb2 repeatedFixed32. */
    public repeatedFixed32: number[];

    /** simple_test_pb2 singularFixed64. */
    public singularFixed64: (number|Long);

    /** simple_test_pb2 optionalFixed64. */
    public optionalFixed64: (number|Long);

    /** simple_test_pb2 repeatedFixed64. */
    public repeatedFixed64: (number|Long)[];

    /** simple_test_pb2 singularSfixed32. */
    public singularSfixed32: number;

    /** simple_test_pb2 optionalSfixed32. */
    public optionalSfixed32: number;

    /** simple_test_pb2 repeatedSfixed32. */
    public repeatedSfixed32: number[];

    /** simple_test_pb2 singularSfixed64. */
    public singularSfixed64: (number|Long);

    /** simple_test_pb2 optionalSfixed64. */
    public optionalSfixed64: (number|Long);

    /** simple_test_pb2 repeatedSfixed64. */
    public repeatedSfixed64: (number|Long)[];

    /** simple_test_pb2 singularFloat. */
    public singularFloat: number;

    /** simple_test_pb2 optionalFloat. */
    public optionalFloat: number;

    /** simple_test_pb2 repeatedFloat. */
    public repeatedFloat: number[];

    /** simple_test_pb2 singularDouble. */
    public singularDouble: number;

    /** simple_test_pb2 optionalDouble. */
    public optionalDouble: number;

    /** simple_test_pb2 repeatedDouble. */
    public repeatedDouble: number[];

    /** simple_test_pb2 singularBool. */
    public singularBool: boolean;

    /** simple_test_pb2 optionalBool. */
    public optionalBool: boolean;

    /** simple_test_pb2 repeatedBool. */
    public repeatedBool: boolean[];

    /** simple_test_pb2 singularString. */
    public singularString: string;

    /** simple_test_pb2 optionalString. */
    public optionalString: string;

    /** simple_test_pb2 repeatedString. */
    public repeatedString: string[];

    /** simple_test_pb2 singularBytes. */
    public singularBytes: Uint8Array;

    /** simple_test_pb2 optionalBytes. */
    public optionalBytes: Uint8Array;

    /** simple_test_pb2 repeatedBytes. */
    public repeatedBytes: Uint8Array[];

    /**
     * Creates a new simple_test_pb2 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns simple_test_pb2 instance
     */
    public static create(properties?: Isimple_test_pb2): simple_test_pb2;

    /**
     * Encodes the specified simple_test_pb2 message. Does not implicitly {@link simple_test_pb2.verify|verify} messages.
     * @param message simple_test_pb2 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Isimple_test_pb2, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified simple_test_pb2 message, length delimited. Does not implicitly {@link simple_test_pb2.verify|verify} messages.
     * @param message simple_test_pb2 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Isimple_test_pb2, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a simple_test_pb2 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns simple_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): simple_test_pb2;

    /**
     * Decodes a simple_test_pb2 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns simple_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): simple_test_pb2;

    /**
     * Verifies a simple_test_pb2 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a simple_test_pb2 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns simple_test_pb2
     */
    public static fromObject(object: { [k: string]: any }): simple_test_pb2;

    /**
     * Creates a plain object from a simple_test_pb2 message. Also converts values to other types if specified.
     * @param message simple_test_pb2
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: simple_test_pb2, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this simple_test_pb2 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for simple_test_pb2
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** Represents a simple_test_pb3. */
export class simple_test_pb3 implements Isimple_test_pb3 {

    /**
     * Constructs a new simple_test_pb3.
     * @param [properties] Properties to set
     */
    constructor(properties?: Isimple_test_pb3);

    /** simple_test_pb3 singularInt32. */
    public singularInt32: number;

    /** simple_test_pb3 optionalInt32. */
    public optionalInt32?: (number|null);

    /** simple_test_pb3 repeatedInt32. */
    public repeatedInt32: number[];

    /** simple_test_pb3 singularInt64. */
    public singularInt64: (number|Long);

    /** simple_test_pb3 optionalInt64. */
    public optionalInt64?: (number|Long|null);

    /** simple_test_pb3 repeatedInt64. */
    public repeatedInt64: (number|Long)[];

    /** simple_test_pb3 singularUint32. */
    public singularUint32: number;

    /** simple_test_pb3 optionalUint32. */
    public optionalUint32?: (number|null);

    /** simple_test_pb3 repeatedUint32. */
    public repeatedUint32: number[];

    /** simple_test_pb3 singularUint64. */
    public singularUint64: (number|Long);

    /** simple_test_pb3 optionalUint64. */
    public optionalUint64?: (number|Long|null);

    /** simple_test_pb3 repeatedUint64. */
    public repeatedUint64: (number|Long)[];

    /** simple_test_pb3 singularSint32. */
    public singularSint32: number;

    /** simple_test_pb3 optionalSint32. */
    public optionalSint32?: (number|null);

    /** simple_test_pb3 repeatedSint32. */
    public repeatedSint32: number[];

    /** simple_test_pb3 singularSint64. */
    public singularSint64: (number|Long);

    /** simple_test_pb3 optionalSint64. */
    public optionalSint64?: (number|Long|null);

    /** simple_test_pb3 repeatedSint64. */
    public repeatedSint64: (number|Long)[];

    /** simple_test_pb3 singularFixed32. */
    public singularFixed32: number;

    /** simple_test_pb3 optionalFixed32. */
    public optionalFixed32?: (number|null);

    /** simple_test_pb3 repeatedFixed32. */
    public repeatedFixed32: number[];

    /** simple_test_pb3 singularFixed64. */
    public singularFixed64: (number|Long);

    /** simple_test_pb3 optionalFixed64. */
    public optionalFixed64?: (number|Long|null);

    /** simple_test_pb3 repeatedFixed64. */
    public repeatedFixed64: (number|Long)[];

    /** simple_test_pb3 singularSfixed32. */
    public singularSfixed32: number;

    /** simple_test_pb3 optionalSfixed32. */
    public optionalSfixed32?: (number|null);

    /** simple_test_pb3 repeatedSfixed32. */
    public repeatedSfixed32: number[];

    /** simple_test_pb3 singularSfixed64. */
    public singularSfixed64: (number|Long);

    /** simple_test_pb3 optionalSfixed64. */
    public optionalSfixed64?: (number|Long|null);

    /** simple_test_pb3 repeatedSfixed64. */
    public repeatedSfixed64: (number|Long)[];

    /** simple_test_pb3 singularFloat. */
    public singularFloat: number;

    /** simple_test_pb3 optionalFloat. */
    public optionalFloat?: (number|null);

    /** simple_test_pb3 repeatedFloat. */
    public repeatedFloat: number[];

    /** simple_test_pb3 singularDouble. */
    public singularDouble: number;

    /** simple_test_pb3 optionalDouble. */
    public optionalDouble?: (number|null);

    /** simple_test_pb3 repeatedDouble. */
    public repeatedDouble: number[];

    /** simple_test_pb3 singularBool. */
    public singularBool: boolean;

    /** simple_test_pb3 optionalBool. */
    public optionalBool?: (boolean|null);

    /** simple_test_pb3 repeatedBool. */
    public repeatedBool: boolean[];

    /** simple_test_pb3 singularString. */
    public singularString: string;

    /** simple_test_pb3 optionalString. */
    public optionalString?: (string|null);

    /** simple_test_pb3 repeatedString. */
    public repeatedString: string[];

    /** simple_test_pb3 singularBytes. */
    public singularBytes: Uint8Array;

    /** simple_test_pb3 optionalBytes. */
    public optionalBytes?: (Uint8Array|null);

    /** simple_test_pb3 repeatedBytes. */
    public repeatedBytes: Uint8Array[];

    /** simple_test_pb3 _optionalInt32. */
    public _optionalInt32?: "optionalInt32";

    /** simple_test_pb3 _optionalInt64. */
    public _optionalInt64?: "optionalInt64";

    /** simple_test_pb3 _optionalUint32. */
    public _optionalUint32?: "optionalUint32";

    /** simple_test_pb3 _optionalUint64. */
    public _optionalUint64?: "optionalUint64";

    /** simple_test_pb3 _optionalSint32. */
    public _optionalSint32?: "optionalSint32";

    /** simple_test_pb3 _optionalSint64. */
    public _optionalSint64?: "optionalSint64";

    /** simple_test_pb3 _optionalFixed32. */
    public _optionalFixed32?: "optionalFixed32";

    /** simple_test_pb3 _optionalFixed64. */
    public _optionalFixed64?: "optionalFixed64";

    /** simple_test_pb3 _optionalSfixed32. */
    public _optionalSfixed32?: "optionalSfixed32";

    /** simple_test_pb3 _optionalSfixed64. */
    public _optionalSfixed64?: "optionalSfixed64";

    /** simple_test_pb3 _optionalFloat. */
    public _optionalFloat?: "optionalFloat";

    /** simple_test_pb3 _optionalDouble. */
    public _optionalDouble?: "optionalDouble";

    /** simple_test_pb3 _optionalBool. */
    public _optionalBool?: "optionalBool";

    /** simple_test_pb3 _optionalString. */
    public _optionalString?: "optionalString";

    /** simple_test_pb3 _optionalBytes. */
    public _optionalBytes?: "optionalBytes";

    /**
     * Creates a new simple_test_pb3 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns simple_test_pb3 instance
     */
    public static create(properties?: Isimple_test_pb3): simple_test_pb3;

    /**
     * Encodes the specified simple_test_pb3 message. Does not implicitly {@link simple_test_pb3.verify|verify} messages.
     * @param message simple_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Isimple_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified simple_test_pb3 message, length delimited. Does not implicitly {@link simple_test_pb3.verify|verify} messages.
     * @param message simple_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Isimple_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a simple_test_pb3 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns simple_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): simple_test_pb3;

    /**
     * Decodes a simple_test_pb3 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns simple_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): simple_test_pb3;

    /**
     * Verifies a simple_test_pb3 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a simple_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns simple_test_pb3
     */
    public static fromObject(object: { [k: string]: any }): simple_test_pb3;

    /**
     * Creates a plain object from a simple_test_pb3 message. Also converts values to other types if specified.
     * @param message simple_test_pb3
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: simple_test_pb3, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this simple_test_pb3 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for simple_test_pb3
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** singular_test_pb3_enum enum. */
export enum singular_test_pb3_enum {
    SINGULAR_TEST_PB3_UNKNOWN = 0,
    SINGULAR_TEST_PB3_ACTIVE = 1,
    SINGULAR_TEST_PB3_INACTIVE = 2
}

/** Represents a singular_test_pb3_message. */
export class singular_test_pb3_message implements Isingular_test_pb3_message {

    /**
     * Constructs a new singular_test_pb3_message.
     * @param [properties] Properties to set
     */
    constructor(properties?: Isingular_test_pb3_message);

    /** singular_test_pb3_message content. */
    public content: string;

    /**
     * Creates a new singular_test_pb3_message instance using the specified properties.
     * @param [properties] Properties to set
     * @returns singular_test_pb3_message instance
     */
    public static create(properties?: Isingular_test_pb3_message): singular_test_pb3_message;

    /**
     * Encodes the specified singular_test_pb3_message message. Does not implicitly {@link singular_test_pb3_message.verify|verify} messages.
     * @param message singular_test_pb3_message message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Isingular_test_pb3_message, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified singular_test_pb3_message message, length delimited. Does not implicitly {@link singular_test_pb3_message.verify|verify} messages.
     * @param message singular_test_pb3_message message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Isingular_test_pb3_message, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a singular_test_pb3_message message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns singular_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): singular_test_pb3_message;

    /**
     * Decodes a singular_test_pb3_message message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns singular_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): singular_test_pb3_message;

    /**
     * Verifies a singular_test_pb3_message message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a singular_test_pb3_message message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns singular_test_pb3_message
     */
    public static fromObject(object: { [k: string]: any }): singular_test_pb3_message;

    /**
     * Creates a plain object from a singular_test_pb3_message message. Also converts values to other types if specified.
     * @param message singular_test_pb3_message
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: singular_test_pb3_message, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this singular_test_pb3_message to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for singular_test_pb3_message
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

/** Represents a singular_test_pb3. */
export class singular_test_pb3 implements Isingular_test_pb3 {

    /**
     * Constructs a new singular_test_pb3.
     * @param [properties] Properties to set
     */
    constructor(properties?: Isingular_test_pb3);

    /** singular_test_pb3 singularStringNoDefault. */
    public singularStringNoDefault: string;

    /** singular_test_pb3 singularBytesNoDefault. */
    public singularBytesNoDefault: Uint8Array;

    /** singular_test_pb3 singularEnumNoDefault. */
    public singularEnumNoDefault: singular_test_pb3_enum;

    /** singular_test_pb3 singularMessage. */
    public singularMessage?: (Isingular_test_pb3_message|null);

    /** singular_test_pb3 singularInt64NoDefault. */
    public singularInt64NoDefault: (number|Long);

    /**
     * Creates a new singular_test_pb3 instance using the specified properties.
     * @param [properties] Properties to set
     * @returns singular_test_pb3 instance
     */
    public static create(properties?: Isingular_test_pb3): singular_test_pb3;

    /**
     * Encodes the specified singular_test_pb3 message. Does not implicitly {@link singular_test_pb3.verify|verify} messages.
     * @param message singular_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encode(message: Isingular_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Encodes the specified singular_test_pb3 message, length delimited. Does not implicitly {@link singular_test_pb3.verify|verify} messages.
     * @param message singular_test_pb3 message or plain object to encode
     * @param [writer] Writer to encode to
     * @returns Writer
     */
    public static encodeDelimited(message: Isingular_test_pb3, writer?: $protobuf.Writer): $protobuf.Writer;

    /**
     * Decodes a singular_test_pb3 message from the specified reader or buffer.
     * @param reader Reader or buffer to decode from
     * @param [length] Message length if known beforehand
     * @returns singular_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decode(reader: ($protobuf.Reader|Uint8Array), length?: number): singular_test_pb3;

    /**
     * Decodes a singular_test_pb3 message from the specified reader or buffer, length delimited.
     * @param reader Reader or buffer to decode from
     * @returns singular_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    public static decodeDelimited(reader: ($protobuf.Reader|Uint8Array)): singular_test_pb3;

    /**
     * Verifies a singular_test_pb3 message.
     * @param message Plain object to verify
     * @returns `null` if valid, otherwise the reason why it is not
     */
    public static verify(message: { [k: string]: any }): (string|null);

    /**
     * Creates a singular_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @param object Plain object
     * @returns singular_test_pb3
     */
    public static fromObject(object: { [k: string]: any }): singular_test_pb3;

    /**
     * Creates a plain object from a singular_test_pb3 message. Also converts values to other types if specified.
     * @param message singular_test_pb3
     * @param [options] Conversion options
     * @returns Plain object
     */
    public static toObject(message: singular_test_pb3, options?: $protobuf.IConversionOptions): { [k: string]: any };

    /**
     * Converts this singular_test_pb3 to JSON.
     * @returns JSON object
     */
    public toJSON(): { [k: string]: any };

    /**
     * Gets the default type url for singular_test_pb3
     * @param [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns The default type url
     */
    public static getTypeUrl(typeUrlPrefix?: string): string;
}

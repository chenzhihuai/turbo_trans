/*eslint-disable block-scoped-var, id-length, no-control-regex, no-magic-numbers, no-prototype-builtins, no-redeclare, no-shadow, no-var, sort-vars*/
import $protobuf from "@ohos/protobufjs";
import Long from 'long';
$protobuf.util.Long=Long
$protobuf.configure()

// Common aliases
const $Reader = $protobuf.Reader, $Writer = $protobuf.Writer, $util = $protobuf.util;

// Exported root namespace
const $root = $protobuf.roots["default"] || ($protobuf.roots["default"] = {});

export const proto_perf_test = $root.proto_perf_test = (() => {

    /**
     * Namespace proto_perf_test.
     * @exports proto_perf_test
     * @namespace
     */
    const proto_perf_test = {};

    /**
     * DataType enum.
     * @name proto_perf_test.DataType
     * @enum {number}
     * @property {number} DATA_UNKNOWN=0 DATA_UNKNOWN value
     * @property {number} DATA_USER=1 DATA_USER value
     * @property {number} DATA_ORDER=2 DATA_ORDER value
     * @property {number} DATA_PRODUCT=3 DATA_PRODUCT value
     */
    proto_perf_test.DataType = (function() {
        const valuesById = {}, values = Object.create(valuesById);
        values[valuesById[0] = "DATA_UNKNOWN"] = 0;
        values[valuesById[1] = "DATA_USER"] = 1;
        values[valuesById[2] = "DATA_ORDER"] = 2;
        values[valuesById[3] = "DATA_PRODUCT"] = 3;
        return values;
    })();

    proto_perf_test.NestedInfo = (function() {

        /**
         * Properties of a NestedInfo.
         * @memberof proto_perf_test
         * @interface INestedInfo
         * @property {number|null} [nestedInt32] NestedInfo nestedInt32
         * @property {number|Long|null} [nestedInt64] NestedInfo nestedInt64
         * @property {number|null} [nestedUint32] NestedInfo nestedUint32
         * @property {number|Long|null} [nestedUint64] NestedInfo nestedUint64
         * @property {number|null} [nestedSint32] NestedInfo nestedSint32
         * @property {number|Long|null} [nestedSint64] NestedInfo nestedSint64
         * @property {number|null} [nestedFixed32] NestedInfo nestedFixed32
         * @property {number|Long|null} [nestedFixed64] NestedInfo nestedFixed64
         * @property {number|null} [nestedSfixed32] NestedInfo nestedSfixed32
         * @property {number|Long|null} [nestedSfixed64] NestedInfo nestedSfixed64
         * @property {number|null} [nestedFloat] NestedInfo nestedFloat
         * @property {number|null} [nestedDouble] NestedInfo nestedDouble
         * @property {boolean|null} [nestedBool] NestedInfo nestedBool
         * @property {string|null} [nestedString] NestedInfo nestedString
         * @property {Uint8Array|null} [nestedBytes] NestedInfo nestedBytes
         * @property {proto_perf_test.DataType|null} [nestedEnum] NestedInfo nestedEnum
         * @property {Array.<number>|null} [nestedRepeatedInt32] NestedInfo nestedRepeatedInt32
         */

        /**
         * Constructs a new NestedInfo.
         * @memberof proto_perf_test
         * @classdesc Represents a NestedInfo.
         * @implements INestedInfo
         * @constructor
         * @param {proto_perf_test.INestedInfo=} [properties] Properties to set
         */
        function NestedInfo(properties) {
            this.nestedRepeatedInt32 = [];
            if (properties)
                for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                    if (properties[keys[i]] != null)
                        this[keys[i]] = properties[keys[i]];
        }

        /**
         * NestedInfo nestedInt32.
         * @member {number} nestedInt32
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedInt32 = 0;

        /**
         * NestedInfo nestedInt64.
         * @member {number|Long} nestedInt64
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedInt64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

        /**
         * NestedInfo nestedUint32.
         * @member {number} nestedUint32
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedUint32 = 0;

        /**
         * NestedInfo nestedUint64.
         * @member {number|Long} nestedUint64
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedUint64 = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

        /**
         * NestedInfo nestedSint32.
         * @member {number} nestedSint32
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedSint32 = 0;

        /**
         * NestedInfo nestedSint64.
         * @member {number|Long} nestedSint64
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedSint64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

        /**
         * NestedInfo nestedFixed32.
         * @member {number} nestedFixed32
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedFixed32 = 0;

        /**
         * NestedInfo nestedFixed64.
         * @member {number|Long} nestedFixed64
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedFixed64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

        /**
         * NestedInfo nestedSfixed32.
         * @member {number} nestedSfixed32
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedSfixed32 = 0;

        /**
         * NestedInfo nestedSfixed64.
         * @member {number|Long} nestedSfixed64
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedSfixed64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

        /**
         * NestedInfo nestedFloat.
         * @member {number} nestedFloat
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedFloat = 0;

        /**
         * NestedInfo nestedDouble.
         * @member {number} nestedDouble
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedDouble = 0;

        /**
         * NestedInfo nestedBool.
         * @member {boolean} nestedBool
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedBool = false;

        /**
         * NestedInfo nestedString.
         * @member {string} nestedString
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedString = "";

        /**
         * NestedInfo nestedBytes.
         * @member {Uint8Array} nestedBytes
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedBytes = $util.newBuffer([]);

        /**
         * NestedInfo nestedEnum.
         * @member {proto_perf_test.DataType} nestedEnum
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedEnum = 0;

        /**
         * NestedInfo nestedRepeatedInt32.
         * @member {Array.<number>} nestedRepeatedInt32
         * @memberof proto_perf_test.NestedInfo
         * @instance
         */
        NestedInfo.prototype.nestedRepeatedInt32 = $util.emptyArray;

        /**
         * Creates a new NestedInfo instance using the specified properties.
         * @function create
         * @memberof proto_perf_test.NestedInfo
         * @static
         * @param {proto_perf_test.INestedInfo=} [properties] Properties to set
         * @returns {proto_perf_test.NestedInfo} NestedInfo instance
         */
        NestedInfo.create = function create(properties) {
            return new NestedInfo(properties);
        };

        /**
         * Encodes the specified NestedInfo message. Does not implicitly {@link proto_perf_test.NestedInfo.verify|verify} messages.
         * @function encode
         * @memberof proto_perf_test.NestedInfo
         * @static
         * @param {proto_perf_test.INestedInfo} message NestedInfo message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        NestedInfo.encode = function encode(message, writer) {
            if (!writer)
                writer = $Writer.create();
            if (message.nestedInt32 != null && Object.hasOwnProperty.call(message, "nestedInt32"))
                writer.uint32(/* id 1, wireType 0 =*/8).int32(message.nestedInt32);
            if (message.nestedInt64 != null && Object.hasOwnProperty.call(message, "nestedInt64"))
                writer.uint32(/* id 2, wireType 0 =*/16).int64(message.nestedInt64);
            if (message.nestedUint32 != null && Object.hasOwnProperty.call(message, "nestedUint32"))
                writer.uint32(/* id 3, wireType 0 =*/24).uint32(message.nestedUint32);
            if (message.nestedUint64 != null && Object.hasOwnProperty.call(message, "nestedUint64"))
                writer.uint32(/* id 4, wireType 0 =*/32).uint64(message.nestedUint64);
            if (message.nestedSint32 != null && Object.hasOwnProperty.call(message, "nestedSint32"))
                writer.uint32(/* id 5, wireType 0 =*/40).sint32(message.nestedSint32);
            if (message.nestedSint64 != null && Object.hasOwnProperty.call(message, "nestedSint64"))
                writer.uint32(/* id 6, wireType 0 =*/48).sint64(message.nestedSint64);
            if (message.nestedFixed32 != null && Object.hasOwnProperty.call(message, "nestedFixed32"))
                writer.uint32(/* id 7, wireType 5 =*/61).fixed32(message.nestedFixed32);
            if (message.nestedFixed64 != null && Object.hasOwnProperty.call(message, "nestedFixed64"))
                writer.uint32(/* id 8, wireType 1 =*/65).fixed64(message.nestedFixed64);
            if (message.nestedSfixed32 != null && Object.hasOwnProperty.call(message, "nestedSfixed32"))
                writer.uint32(/* id 9, wireType 5 =*/77).sfixed32(message.nestedSfixed32);
            if (message.nestedSfixed64 != null && Object.hasOwnProperty.call(message, "nestedSfixed64"))
                writer.uint32(/* id 10, wireType 1 =*/81).sfixed64(message.nestedSfixed64);
            if (message.nestedFloat != null && Object.hasOwnProperty.call(message, "nestedFloat"))
                writer.uint32(/* id 11, wireType 5 =*/93).float(message.nestedFloat);
            if (message.nestedDouble != null && Object.hasOwnProperty.call(message, "nestedDouble"))
                writer.uint32(/* id 12, wireType 1 =*/97).double(message.nestedDouble);
            if (message.nestedBool != null && Object.hasOwnProperty.call(message, "nestedBool"))
                writer.uint32(/* id 13, wireType 0 =*/104).bool(message.nestedBool);
            if (message.nestedString != null && Object.hasOwnProperty.call(message, "nestedString"))
                writer.uint32(/* id 14, wireType 2 =*/114).string(message.nestedString);
            if (message.nestedBytes != null && Object.hasOwnProperty.call(message, "nestedBytes"))
                writer.uint32(/* id 15, wireType 2 =*/122).bytes(message.nestedBytes);
            if (message.nestedEnum != null && Object.hasOwnProperty.call(message, "nestedEnum"))
                writer.uint32(/* id 16, wireType 0 =*/128).int32(message.nestedEnum);
            if (message.nestedRepeatedInt32 != null && message.nestedRepeatedInt32.length) {
                writer.uint32(/* id 17, wireType 2 =*/138).fork();
                for (let i = 0; i < message.nestedRepeatedInt32.length; ++i)
                    writer.int32(message.nestedRepeatedInt32[i]);
                writer.ldelim();
            }
            return writer;
        };

        /**
         * Encodes the specified NestedInfo message, length delimited. Does not implicitly {@link proto_perf_test.NestedInfo.verify|verify} messages.
         * @function encodeDelimited
         * @memberof proto_perf_test.NestedInfo
         * @static
         * @param {proto_perf_test.INestedInfo} message NestedInfo message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        NestedInfo.encodeDelimited = function encodeDelimited(message, writer) {
            return this.encode(message, writer).ldelim();
        };

        /**
         * Decodes a NestedInfo message from the specified reader or buffer.
         * @function decode
         * @memberof proto_perf_test.NestedInfo
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @param {number} [length] Message length if known beforehand
         * @returns {proto_perf_test.NestedInfo} NestedInfo
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        NestedInfo.decode = function decode(reader, length, error) {
            if (!(reader instanceof $Reader))
                reader = $Reader.create(reader);
            let end = length === undefined ? reader.len : reader.pos + length, message = new $root.proto_perf_test.NestedInfo();
            while (reader.pos < end) {
                let tag = reader.uint32();
                if (tag === error)
                    break;
                switch (tag >>> 3) {
                case 1: {
                        message.nestedInt32 = reader.int32();
                        break;
                    }
                case 2: {
                        message.nestedInt64 = reader.int64();
                        break;
                    }
                case 3: {
                        message.nestedUint32 = reader.uint32();
                        break;
                    }
                case 4: {
                        message.nestedUint64 = reader.uint64();
                        break;
                    }
                case 5: {
                        message.nestedSint32 = reader.sint32();
                        break;
                    }
                case 6: {
                        message.nestedSint64 = reader.sint64();
                        break;
                    }
                case 7: {
                        message.nestedFixed32 = reader.fixed32();
                        break;
                    }
                case 8: {
                        message.nestedFixed64 = reader.fixed64();
                        break;
                    }
                case 9: {
                        message.nestedSfixed32 = reader.sfixed32();
                        break;
                    }
                case 10: {
                        message.nestedSfixed64 = reader.sfixed64();
                        break;
                    }
                case 11: {
                        message.nestedFloat = reader.float();
                        break;
                    }
                case 12: {
                        message.nestedDouble = reader.double();
                        break;
                    }
                case 13: {
                        message.nestedBool = reader.bool();
                        break;
                    }
                case 14: {
                        message.nestedString = reader.string();
                        break;
                    }
                case 15: {
                        message.nestedBytes = reader.bytes();
                        break;
                    }
                case 16: {
                        message.nestedEnum = reader.int32();
                        break;
                    }
                case 17: {
                        if (!(message.nestedRepeatedInt32 && message.nestedRepeatedInt32.length))
                            message.nestedRepeatedInt32 = [];
                        if ((tag & 7) === 2) {
                            let end2 = reader.uint32() + reader.pos;
                            while (reader.pos < end2)
                                message.nestedRepeatedInt32.push(reader.int32());
                        } else
                            message.nestedRepeatedInt32.push(reader.int32());
                        break;
                    }
                default:
                    reader.skipType(tag & 7);
                    break;
                }
            }
            return message;
        };

        /**
         * Decodes a NestedInfo message from the specified reader or buffer, length delimited.
         * @function decodeDelimited
         * @memberof proto_perf_test.NestedInfo
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @returns {proto_perf_test.NestedInfo} NestedInfo
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        NestedInfo.decodeDelimited = function decodeDelimited(reader) {
            if (!(reader instanceof $Reader))
                reader = new $Reader(reader);
            return this.decode(reader, reader.uint32());
        };

        /**
         * Verifies a NestedInfo message.
         * @function verify
         * @memberof proto_perf_test.NestedInfo
         * @static
         * @param {Object.<string,*>} message Plain object to verify
         * @returns {string|null} `null` if valid, otherwise the reason why it is not
         */
        NestedInfo.verify = function verify(message) {
            if (typeof message !== "object" || message === null)
                return "object expected";
            if (message.nestedInt32 != null && message.hasOwnProperty("nestedInt32"))
                if (!$util.isInteger(message.nestedInt32))
                    return "nestedInt32: integer expected";
            if (message.nestedInt64 != null && message.hasOwnProperty("nestedInt64"))
                if (!$util.isInteger(message.nestedInt64) && !(message.nestedInt64 && $util.isInteger(message.nestedInt64.low) && $util.isInteger(message.nestedInt64.high)))
                    return "nestedInt64: integer|Long expected";
            if (message.nestedUint32 != null && message.hasOwnProperty("nestedUint32"))
                if (!$util.isInteger(message.nestedUint32))
                    return "nestedUint32: integer expected";
            if (message.nestedUint64 != null && message.hasOwnProperty("nestedUint64"))
                if (!$util.isInteger(message.nestedUint64) && !(message.nestedUint64 && $util.isInteger(message.nestedUint64.low) && $util.isInteger(message.nestedUint64.high)))
                    return "nestedUint64: integer|Long expected";
            if (message.nestedSint32 != null && message.hasOwnProperty("nestedSint32"))
                if (!$util.isInteger(message.nestedSint32))
                    return "nestedSint32: integer expected";
            if (message.nestedSint64 != null && message.hasOwnProperty("nestedSint64"))
                if (!$util.isInteger(message.nestedSint64) && !(message.nestedSint64 && $util.isInteger(message.nestedSint64.low) && $util.isInteger(message.nestedSint64.high)))
                    return "nestedSint64: integer|Long expected";
            if (message.nestedFixed32 != null && message.hasOwnProperty("nestedFixed32"))
                if (!$util.isInteger(message.nestedFixed32))
                    return "nestedFixed32: integer expected";
            if (message.nestedFixed64 != null && message.hasOwnProperty("nestedFixed64"))
                if (!$util.isInteger(message.nestedFixed64) && !(message.nestedFixed64 && $util.isInteger(message.nestedFixed64.low) && $util.isInteger(message.nestedFixed64.high)))
                    return "nestedFixed64: integer|Long expected";
            if (message.nestedSfixed32 != null && message.hasOwnProperty("nestedSfixed32"))
                if (!$util.isInteger(message.nestedSfixed32))
                    return "nestedSfixed32: integer expected";
            if (message.nestedSfixed64 != null && message.hasOwnProperty("nestedSfixed64"))
                if (!$util.isInteger(message.nestedSfixed64) && !(message.nestedSfixed64 && $util.isInteger(message.nestedSfixed64.low) && $util.isInteger(message.nestedSfixed64.high)))
                    return "nestedSfixed64: integer|Long expected";
            if (message.nestedFloat != null && message.hasOwnProperty("nestedFloat"))
                if (typeof message.nestedFloat !== "number")
                    return "nestedFloat: number expected";
            if (message.nestedDouble != null && message.hasOwnProperty("nestedDouble"))
                if (typeof message.nestedDouble !== "number")
                    return "nestedDouble: number expected";
            if (message.nestedBool != null && message.hasOwnProperty("nestedBool"))
                if (typeof message.nestedBool !== "boolean")
                    return "nestedBool: boolean expected";
            if (message.nestedString != null && message.hasOwnProperty("nestedString"))
                if (!$util.isString(message.nestedString))
                    return "nestedString: string expected";
            if (message.nestedBytes != null && message.hasOwnProperty("nestedBytes"))
                if (!(message.nestedBytes && typeof message.nestedBytes.length === "number" || $util.isString(message.nestedBytes)))
                    return "nestedBytes: buffer expected";
            if (message.nestedEnum != null && message.hasOwnProperty("nestedEnum"))
                switch (message.nestedEnum) {
                default:
                    return "nestedEnum: enum value expected";
                case 0:
                case 1:
                case 2:
                case 3:
                    break;
                }
            if (message.nestedRepeatedInt32 != null && message.hasOwnProperty("nestedRepeatedInt32")) {
                if (!Array.isArray(message.nestedRepeatedInt32))
                    return "nestedRepeatedInt32: array expected";
                for (let i = 0; i < message.nestedRepeatedInt32.length; ++i)
                    if (!$util.isInteger(message.nestedRepeatedInt32[i]))
                        return "nestedRepeatedInt32: integer[] expected";
            }
            return null;
        };

        /**
         * Creates a NestedInfo message from a plain object. Also converts values to their respective internal types.
         * @function fromObject
         * @memberof proto_perf_test.NestedInfo
         * @static
         * @param {Object.<string,*>} object Plain object
         * @returns {proto_perf_test.NestedInfo} NestedInfo
         */
        NestedInfo.fromObject = function fromObject(object) {
            if (object instanceof $root.proto_perf_test.NestedInfo)
                return object;
            let message = new $root.proto_perf_test.NestedInfo();
            if (object.nestedInt32 != null)
                message.nestedInt32 = object.nestedInt32 | 0;
            if (object.nestedInt64 != null)
                if ($util.Long)
                    (message.nestedInt64 = $util.Long.fromValue(object.nestedInt64)).unsigned = false;
                else if (typeof object.nestedInt64 === "string")
                    message.nestedInt64 = parseInt(object.nestedInt64, 10);
                else if (typeof object.nestedInt64 === "number")
                    message.nestedInt64 = object.nestedInt64;
                else if (typeof object.nestedInt64 === "object")
                    message.nestedInt64 = new $util.LongBits(object.nestedInt64.low >>> 0, object.nestedInt64.high >>> 0).toNumber();
            if (object.nestedUint32 != null)
                message.nestedUint32 = object.nestedUint32 >>> 0;
            if (object.nestedUint64 != null)
                if ($util.Long)
                    (message.nestedUint64 = $util.Long.fromValue(object.nestedUint64)).unsigned = true;
                else if (typeof object.nestedUint64 === "string")
                    message.nestedUint64 = parseInt(object.nestedUint64, 10);
                else if (typeof object.nestedUint64 === "number")
                    message.nestedUint64 = object.nestedUint64;
                else if (typeof object.nestedUint64 === "object")
                    message.nestedUint64 = new $util.LongBits(object.nestedUint64.low >>> 0, object.nestedUint64.high >>> 0).toNumber(true);
            if (object.nestedSint32 != null)
                message.nestedSint32 = object.nestedSint32 | 0;
            if (object.nestedSint64 != null)
                if ($util.Long)
                    (message.nestedSint64 = $util.Long.fromValue(object.nestedSint64)).unsigned = false;
                else if (typeof object.nestedSint64 === "string")
                    message.nestedSint64 = parseInt(object.nestedSint64, 10);
                else if (typeof object.nestedSint64 === "number")
                    message.nestedSint64 = object.nestedSint64;
                else if (typeof object.nestedSint64 === "object")
                    message.nestedSint64 = new $util.LongBits(object.nestedSint64.low >>> 0, object.nestedSint64.high >>> 0).toNumber();
            if (object.nestedFixed32 != null)
                message.nestedFixed32 = object.nestedFixed32 >>> 0;
            if (object.nestedFixed64 != null)
                if ($util.Long)
                    (message.nestedFixed64 = $util.Long.fromValue(object.nestedFixed64)).unsigned = false;
                else if (typeof object.nestedFixed64 === "string")
                    message.nestedFixed64 = parseInt(object.nestedFixed64, 10);
                else if (typeof object.nestedFixed64 === "number")
                    message.nestedFixed64 = object.nestedFixed64;
                else if (typeof object.nestedFixed64 === "object")
                    message.nestedFixed64 = new $util.LongBits(object.nestedFixed64.low >>> 0, object.nestedFixed64.high >>> 0).toNumber();
            if (object.nestedSfixed32 != null)
                message.nestedSfixed32 = object.nestedSfixed32 | 0;
            if (object.nestedSfixed64 != null)
                if ($util.Long)
                    (message.nestedSfixed64 = $util.Long.fromValue(object.nestedSfixed64)).unsigned = false;
                else if (typeof object.nestedSfixed64 === "string")
                    message.nestedSfixed64 = parseInt(object.nestedSfixed64, 10);
                else if (typeof object.nestedSfixed64 === "number")
                    message.nestedSfixed64 = object.nestedSfixed64;
                else if (typeof object.nestedSfixed64 === "object")
                    message.nestedSfixed64 = new $util.LongBits(object.nestedSfixed64.low >>> 0, object.nestedSfixed64.high >>> 0).toNumber();
            if (object.nestedFloat != null)
                message.nestedFloat = Number(object.nestedFloat);
            if (object.nestedDouble != null)
                message.nestedDouble = Number(object.nestedDouble);
            if (object.nestedBool != null)
                message.nestedBool = Boolean(object.nestedBool);
            if (object.nestedString != null)
                message.nestedString = String(object.nestedString);
            if (object.nestedBytes != null)
                if (typeof object.nestedBytes === "string")
                    $util.base64.decode(object.nestedBytes, message.nestedBytes = $util.newBuffer($util.base64.length(object.nestedBytes)), 0);
                else if (object.nestedBytes.length >= 0)
                    message.nestedBytes = object.nestedBytes;
            switch (object.nestedEnum) {
            default:
                if (typeof object.nestedEnum === "number") {
                    message.nestedEnum = object.nestedEnum;
                    break;
                }
                break;
            case "DATA_UNKNOWN":
            case 0:
                message.nestedEnum = 0;
                break;
            case "DATA_USER":
            case 1:
                message.nestedEnum = 1;
                break;
            case "DATA_ORDER":
            case 2:
                message.nestedEnum = 2;
                break;
            case "DATA_PRODUCT":
            case 3:
                message.nestedEnum = 3;
                break;
            }
            if (object.nestedRepeatedInt32) {
                if (!Array.isArray(object.nestedRepeatedInt32))
                    throw TypeError(".proto_perf_test.NestedInfo.nestedRepeatedInt32: array expected");
                message.nestedRepeatedInt32 = [];
                for (let i = 0; i < object.nestedRepeatedInt32.length; ++i)
                    message.nestedRepeatedInt32[i] = object.nestedRepeatedInt32[i] | 0;
            }
            return message;
        };

        /**
         * Creates a plain object from a NestedInfo message. Also converts values to other types if specified.
         * @function toObject
         * @memberof proto_perf_test.NestedInfo
         * @static
         * @param {proto_perf_test.NestedInfo} message NestedInfo
         * @param {$protobuf.IConversionOptions} [options] Conversion options
         * @returns {Object.<string,*>} Plain object
         */
        NestedInfo.toObject = function toObject(message, options) {
            if (!options)
                options = {};
            let object = {};
            if (options.arrays || options.defaults)
                object.nestedRepeatedInt32 = [];
            if (options.defaults) {
                object.nestedInt32 = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, false);
                    object.nestedInt64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.nestedInt64 = options.longs === String ? "0" : 0;
                object.nestedUint32 = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, true);
                    object.nestedUint64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.nestedUint64 = options.longs === String ? "0" : 0;
                object.nestedSint32 = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, false);
                    object.nestedSint64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.nestedSint64 = options.longs === String ? "0" : 0;
                object.nestedFixed32 = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, false);
                    object.nestedFixed64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.nestedFixed64 = options.longs === String ? "0" : 0;
                object.nestedSfixed32 = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, false);
                    object.nestedSfixed64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.nestedSfixed64 = options.longs === String ? "0" : 0;
                object.nestedFloat = 0;
                object.nestedDouble = 0;
                object.nestedBool = false;
                object.nestedString = "";
                if (options.bytes === String)
                    object.nestedBytes = "";
                else {
                    object.nestedBytes = [];
                    if (options.bytes !== Array)
                        object.nestedBytes = $util.newBuffer(object.nestedBytes);
                }
                object.nestedEnum = options.enums === String ? "DATA_UNKNOWN" : 0;
            }
            if (message.nestedInt32 != null && message.hasOwnProperty("nestedInt32"))
                object.nestedInt32 = message.nestedInt32;
            if (message.nestedInt64 != null && message.hasOwnProperty("nestedInt64"))
                if (typeof message.nestedInt64 === "number")
                    object.nestedInt64 = options.longs === String ? String(message.nestedInt64) : message.nestedInt64;
                else
                    object.nestedInt64 = options.longs === String ? $util.Long.prototype.toString.call(message.nestedInt64) : options.longs === Number ? new $util.LongBits(message.nestedInt64.low >>> 0, message.nestedInt64.high >>> 0).toNumber() : message.nestedInt64;
            if (message.nestedUint32 != null && message.hasOwnProperty("nestedUint32"))
                object.nestedUint32 = message.nestedUint32;
            if (message.nestedUint64 != null && message.hasOwnProperty("nestedUint64"))
                if (typeof message.nestedUint64 === "number")
                    object.nestedUint64 = options.longs === String ? String(message.nestedUint64) : message.nestedUint64;
                else
                    object.nestedUint64 = options.longs === String ? $util.Long.prototype.toString.call(message.nestedUint64) : options.longs === Number ? new $util.LongBits(message.nestedUint64.low >>> 0, message.nestedUint64.high >>> 0).toNumber(true) : message.nestedUint64;
            if (message.nestedSint32 != null && message.hasOwnProperty("nestedSint32"))
                object.nestedSint32 = message.nestedSint32;
            if (message.nestedSint64 != null && message.hasOwnProperty("nestedSint64"))
                if (typeof message.nestedSint64 === "number")
                    object.nestedSint64 = options.longs === String ? String(message.nestedSint64) : message.nestedSint64;
                else
                    object.nestedSint64 = options.longs === String ? $util.Long.prototype.toString.call(message.nestedSint64) : options.longs === Number ? new $util.LongBits(message.nestedSint64.low >>> 0, message.nestedSint64.high >>> 0).toNumber() : message.nestedSint64;
            if (message.nestedFixed32 != null && message.hasOwnProperty("nestedFixed32"))
                object.nestedFixed32 = message.nestedFixed32;
            if (message.nestedFixed64 != null && message.hasOwnProperty("nestedFixed64"))
                if (typeof message.nestedFixed64 === "number")
                    object.nestedFixed64 = options.longs === String ? String(message.nestedFixed64) : message.nestedFixed64;
                else
                    object.nestedFixed64 = options.longs === String ? $util.Long.prototype.toString.call(message.nestedFixed64) : options.longs === Number ? new $util.LongBits(message.nestedFixed64.low >>> 0, message.nestedFixed64.high >>> 0).toNumber() : message.nestedFixed64;
            if (message.nestedSfixed32 != null && message.hasOwnProperty("nestedSfixed32"))
                object.nestedSfixed32 = message.nestedSfixed32;
            if (message.nestedSfixed64 != null && message.hasOwnProperty("nestedSfixed64"))
                if (typeof message.nestedSfixed64 === "number")
                    object.nestedSfixed64 = options.longs === String ? String(message.nestedSfixed64) : message.nestedSfixed64;
                else
                    object.nestedSfixed64 = options.longs === String ? $util.Long.prototype.toString.call(message.nestedSfixed64) : options.longs === Number ? new $util.LongBits(message.nestedSfixed64.low >>> 0, message.nestedSfixed64.high >>> 0).toNumber() : message.nestedSfixed64;
            if (message.nestedFloat != null && message.hasOwnProperty("nestedFloat"))
                object.nestedFloat = options.json && !isFinite(message.nestedFloat) ? String(message.nestedFloat) : message.nestedFloat;
            if (message.nestedDouble != null && message.hasOwnProperty("nestedDouble"))
                object.nestedDouble = options.json && !isFinite(message.nestedDouble) ? String(message.nestedDouble) : message.nestedDouble;
            if (message.nestedBool != null && message.hasOwnProperty("nestedBool"))
                object.nestedBool = message.nestedBool;
            if (message.nestedString != null && message.hasOwnProperty("nestedString"))
                object.nestedString = message.nestedString;
            if (message.nestedBytes != null && message.hasOwnProperty("nestedBytes"))
                object.nestedBytes = options.bytes === String ? $util.base64.encode(message.nestedBytes, 0, message.nestedBytes.length) : options.bytes === Array ? Array.prototype.slice.call(message.nestedBytes) : message.nestedBytes;
            if (message.nestedEnum != null && message.hasOwnProperty("nestedEnum"))
                object.nestedEnum = options.enums === String ? $root.proto_perf_test.DataType[message.nestedEnum] === undefined ? message.nestedEnum : $root.proto_perf_test.DataType[message.nestedEnum] : message.nestedEnum;
            if (message.nestedRepeatedInt32 && message.nestedRepeatedInt32.length) {
                object.nestedRepeatedInt32 = [];
                for (let j = 0; j < message.nestedRepeatedInt32.length; ++j)
                    object.nestedRepeatedInt32[j] = message.nestedRepeatedInt32[j];
            }
            return object;
        };

        /**
         * Converts this NestedInfo to JSON.
         * @function toJSON
         * @memberof proto_perf_test.NestedInfo
         * @instance
         * @returns {Object.<string,*>} JSON object
         */
        NestedInfo.prototype.toJSON = function toJSON() {
            return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
        };

        /**
         * Gets the default type url for NestedInfo
         * @function getTypeUrl
         * @memberof proto_perf_test.NestedInfo
         * @static
         * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns {string} The default type url
         */
        NestedInfo.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
            if (typeUrlPrefix === undefined) {
                typeUrlPrefix = "type.googleapis.com";
            }
            return typeUrlPrefix + "/proto_perf_test.NestedInfo";
        };

        return NestedInfo;
    })();

    proto_perf_test.TopLevelMessage = (function() {

        /**
         * Properties of a TopLevelMessage.
         * @memberof proto_perf_test
         * @interface ITopLevelMessage
         * @property {number|null} [int32Val] TopLevelMessage int32Val
         * @property {number|Long|null} [int64Val] TopLevelMessage int64Val
         * @property {number|null} [uint32Val] TopLevelMessage uint32Val
         * @property {number|Long|null} [uint64Val] TopLevelMessage uint64Val
         * @property {number|null} [sint32Val] TopLevelMessage sint32Val
         * @property {number|Long|null} [sint64Val] TopLevelMessage sint64Val
         * @property {number|null} [fixed32Val] TopLevelMessage fixed32Val
         * @property {number|Long|null} [fixed64Val] TopLevelMessage fixed64Val
         * @property {number|null} [sfixed32Val] TopLevelMessage sfixed32Val
         * @property {number|Long|null} [sfixed64Val] TopLevelMessage sfixed64Val
         * @property {number|null} [floatVal] TopLevelMessage floatVal
         * @property {number|null} [doubleVal] TopLevelMessage doubleVal
         * @property {boolean|null} [boolVal] TopLevelMessage boolVal
         * @property {string|null} [stringVal] TopLevelMessage stringVal
         * @property {Uint8Array|null} [bytesVal] TopLevelMessage bytesVal
         * @property {proto_perf_test.DataType|null} [enumVal] TopLevelMessage enumVal
         * @property {proto_perf_test.INestedInfo|null} [nestedInfo] TopLevelMessage nestedInfo
         * @property {Array.<string>|null} [repeatedString] TopLevelMessage repeatedString
         * @property {Array.<number>|null} [repeatedDouble] TopLevelMessage repeatedDouble
         * @property {Array.<proto_perf_test.INestedInfo>|null} [repeatedNested] TopLevelMessage repeatedNested
         * @property {Object.<string,string>|null} [mapIntStr] TopLevelMessage mapIntStr
         * @property {Object.<string,proto_perf_test.INestedInfo>|null} [mapStrNested] TopLevelMessage mapStrNested
         */

        /**
         * Constructs a new TopLevelMessage.
         * @memberof proto_perf_test
         * @classdesc Represents a TopLevelMessage.
         * @implements ITopLevelMessage
         * @constructor
         * @param {proto_perf_test.ITopLevelMessage=} [properties] Properties to set
         */
        function TopLevelMessage(properties) {
            this.repeatedString = [];
            this.repeatedDouble = [];
            this.repeatedNested = [];
            this.mapIntStr = {};
            this.mapStrNested = {};
            if (properties)
                for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                    if (properties[keys[i]] != null)
                        this[keys[i]] = properties[keys[i]];
        }

        /**
         * TopLevelMessage int32Val.
         * @member {number} int32Val
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.int32Val = 0;

        /**
         * TopLevelMessage int64Val.
         * @member {number|Long} int64Val
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.int64Val = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

        /**
         * TopLevelMessage uint32Val.
         * @member {number} uint32Val
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.uint32Val = 0;

        /**
         * TopLevelMessage uint64Val.
         * @member {number|Long} uint64Val
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.uint64Val = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

        /**
         * TopLevelMessage sint32Val.
         * @member {number} sint32Val
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.sint32Val = 0;

        /**
         * TopLevelMessage sint64Val.
         * @member {number|Long} sint64Val
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.sint64Val = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

        /**
         * TopLevelMessage fixed32Val.
         * @member {number} fixed32Val
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.fixed32Val = 0;

        /**
         * TopLevelMessage fixed64Val.
         * @member {number|Long} fixed64Val
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.fixed64Val = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

        /**
         * TopLevelMessage sfixed32Val.
         * @member {number} sfixed32Val
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.sfixed32Val = 0;

        /**
         * TopLevelMessage sfixed64Val.
         * @member {number|Long} sfixed64Val
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.sfixed64Val = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

        /**
         * TopLevelMessage floatVal.
         * @member {number} floatVal
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.floatVal = 0;

        /**
         * TopLevelMessage doubleVal.
         * @member {number} doubleVal
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.doubleVal = 0;

        /**
         * TopLevelMessage boolVal.
         * @member {boolean} boolVal
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.boolVal = false;

        /**
         * TopLevelMessage stringVal.
         * @member {string} stringVal
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.stringVal = "";

        /**
         * TopLevelMessage bytesVal.
         * @member {Uint8Array} bytesVal
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.bytesVal = $util.newBuffer([]);

        /**
         * TopLevelMessage enumVal.
         * @member {proto_perf_test.DataType} enumVal
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.enumVal = 0;

        /**
         * TopLevelMessage nestedInfo.
         * @member {proto_perf_test.INestedInfo|null|undefined} nestedInfo
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.nestedInfo = null;

        /**
         * TopLevelMessage repeatedString.
         * @member {Array.<string>} repeatedString
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.repeatedString = $util.emptyArray;

        /**
         * TopLevelMessage repeatedDouble.
         * @member {Array.<number>} repeatedDouble
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.repeatedDouble = $util.emptyArray;

        /**
         * TopLevelMessage repeatedNested.
         * @member {Array.<proto_perf_test.INestedInfo>} repeatedNested
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.repeatedNested = $util.emptyArray;

        /**
         * TopLevelMessage mapIntStr.
         * @member {Object.<string,string>} mapIntStr
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.mapIntStr = $util.emptyObject;

        /**
         * TopLevelMessage mapStrNested.
         * @member {Object.<string,proto_perf_test.INestedInfo>} mapStrNested
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         */
        TopLevelMessage.prototype.mapStrNested = $util.emptyObject;

        /**
         * Creates a new TopLevelMessage instance using the specified properties.
         * @function create
         * @memberof proto_perf_test.TopLevelMessage
         * @static
         * @param {proto_perf_test.ITopLevelMessage=} [properties] Properties to set
         * @returns {proto_perf_test.TopLevelMessage} TopLevelMessage instance
         */
        TopLevelMessage.create = function create(properties) {
            return new TopLevelMessage(properties);
        };

        /**
         * Encodes the specified TopLevelMessage message. Does not implicitly {@link proto_perf_test.TopLevelMessage.verify|verify} messages.
         * @function encode
         * @memberof proto_perf_test.TopLevelMessage
         * @static
         * @param {proto_perf_test.ITopLevelMessage} message TopLevelMessage message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        TopLevelMessage.encode = function encode(message, writer) {
            if (!writer)
                writer = $Writer.create();
            if (message.int32Val != null && Object.hasOwnProperty.call(message, "int32Val"))
                writer.uint32(/* id 1, wireType 0 =*/8).int32(message.int32Val);
            if (message.int64Val != null && Object.hasOwnProperty.call(message, "int64Val"))
                writer.uint32(/* id 2, wireType 0 =*/16).int64(message.int64Val);
            if (message.uint32Val != null && Object.hasOwnProperty.call(message, "uint32Val"))
                writer.uint32(/* id 3, wireType 0 =*/24).uint32(message.uint32Val);
            if (message.uint64Val != null && Object.hasOwnProperty.call(message, "uint64Val"))
                writer.uint32(/* id 4, wireType 0 =*/32).uint64(message.uint64Val);
            if (message.sint32Val != null && Object.hasOwnProperty.call(message, "sint32Val"))
                writer.uint32(/* id 5, wireType 0 =*/40).sint32(message.sint32Val);
            if (message.sint64Val != null && Object.hasOwnProperty.call(message, "sint64Val"))
                writer.uint32(/* id 6, wireType 0 =*/48).sint64(message.sint64Val);
            if (message.fixed32Val != null && Object.hasOwnProperty.call(message, "fixed32Val"))
                writer.uint32(/* id 7, wireType 5 =*/61).fixed32(message.fixed32Val);
            if (message.fixed64Val != null && Object.hasOwnProperty.call(message, "fixed64Val"))
                writer.uint32(/* id 8, wireType 1 =*/65).fixed64(message.fixed64Val);
            if (message.sfixed32Val != null && Object.hasOwnProperty.call(message, "sfixed32Val"))
                writer.uint32(/* id 9, wireType 5 =*/77).sfixed32(message.sfixed32Val);
            if (message.sfixed64Val != null && Object.hasOwnProperty.call(message, "sfixed64Val"))
                writer.uint32(/* id 10, wireType 1 =*/81).sfixed64(message.sfixed64Val);
            if (message.floatVal != null && Object.hasOwnProperty.call(message, "floatVal"))
                writer.uint32(/* id 11, wireType 5 =*/93).float(message.floatVal);
            if (message.doubleVal != null && Object.hasOwnProperty.call(message, "doubleVal"))
                writer.uint32(/* id 12, wireType 1 =*/97).double(message.doubleVal);
            if (message.boolVal != null && Object.hasOwnProperty.call(message, "boolVal"))
                writer.uint32(/* id 13, wireType 0 =*/104).bool(message.boolVal);
            if (message.stringVal != null && Object.hasOwnProperty.call(message, "stringVal"))
                writer.uint32(/* id 14, wireType 2 =*/114).string(message.stringVal);
            if (message.bytesVal != null && Object.hasOwnProperty.call(message, "bytesVal"))
                writer.uint32(/* id 15, wireType 2 =*/122).bytes(message.bytesVal);
            if (message.enumVal != null && Object.hasOwnProperty.call(message, "enumVal"))
                writer.uint32(/* id 16, wireType 0 =*/128).int32(message.enumVal);
            if (message.nestedInfo != null && Object.hasOwnProperty.call(message, "nestedInfo"))
                $root.proto_perf_test.NestedInfo.encode(message.nestedInfo, writer.uint32(/* id 17, wireType 2 =*/138).fork()).ldelim();
            if (message.repeatedString != null && message.repeatedString.length)
                for (let i = 0; i < message.repeatedString.length; ++i)
                    writer.uint32(/* id 18, wireType 2 =*/146).string(message.repeatedString[i]);
            if (message.repeatedDouble != null && message.repeatedDouble.length) {
                writer.uint32(/* id 19, wireType 2 =*/154).fork();
                for (let i = 0; i < message.repeatedDouble.length; ++i)
                    writer.double(message.repeatedDouble[i]);
                writer.ldelim();
            }
            if (message.repeatedNested != null && message.repeatedNested.length)
                for (let i = 0; i < message.repeatedNested.length; ++i)
                    $root.proto_perf_test.NestedInfo.encode(message.repeatedNested[i], writer.uint32(/* id 20, wireType 2 =*/162).fork()).ldelim();
            if (message.mapIntStr != null && Object.hasOwnProperty.call(message, "mapIntStr"))
                for (let keys = Object.keys(message.mapIntStr), i = 0; i < keys.length; ++i)
                    writer.uint32(/* id 21, wireType 2 =*/170).fork().uint32(/* id 1, wireType 0 =*/8).int32(keys[i]).uint32(/* id 2, wireType 2 =*/18).string(message.mapIntStr[keys[i]]).ldelim();
            if (message.mapStrNested != null && Object.hasOwnProperty.call(message, "mapStrNested"))
                for (let keys = Object.keys(message.mapStrNested), i = 0; i < keys.length; ++i) {
                    writer.uint32(/* id 22, wireType 2 =*/178).fork().uint32(/* id 1, wireType 2 =*/10).string(keys[i]);
                    $root.proto_perf_test.NestedInfo.encode(message.mapStrNested[keys[i]], writer.uint32(/* id 2, wireType 2 =*/18).fork()).ldelim().ldelim();
                }
            return writer;
        };

        /**
         * Encodes the specified TopLevelMessage message, length delimited. Does not implicitly {@link proto_perf_test.TopLevelMessage.verify|verify} messages.
         * @function encodeDelimited
         * @memberof proto_perf_test.TopLevelMessage
         * @static
         * @param {proto_perf_test.ITopLevelMessage} message TopLevelMessage message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        TopLevelMessage.encodeDelimited = function encodeDelimited(message, writer) {
            return this.encode(message, writer).ldelim();
        };

        /**
         * Decodes a TopLevelMessage message from the specified reader or buffer.
         * @function decode
         * @memberof proto_perf_test.TopLevelMessage
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @param {number} [length] Message length if known beforehand
         * @returns {proto_perf_test.TopLevelMessage} TopLevelMessage
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        TopLevelMessage.decode = function decode(reader, length, error) {
            if (!(reader instanceof $Reader))
                reader = $Reader.create(reader);
            let end = length === undefined ? reader.len : reader.pos + length, message = new $root.proto_perf_test.TopLevelMessage(), key, value;
            while (reader.pos < end) {
                let tag = reader.uint32();
                if (tag === error)
                    break;
                switch (tag >>> 3) {
                case 1: {
                        message.int32Val = reader.int32();
                        break;
                    }
                case 2: {
                        message.int64Val = reader.int64();
                        break;
                    }
                case 3: {
                        message.uint32Val = reader.uint32();
                        break;
                    }
                case 4: {
                        message.uint64Val = reader.uint64();
                        break;
                    }
                case 5: {
                        message.sint32Val = reader.sint32();
                        break;
                    }
                case 6: {
                        message.sint64Val = reader.sint64();
                        break;
                    }
                case 7: {
                        message.fixed32Val = reader.fixed32();
                        break;
                    }
                case 8: {
                        message.fixed64Val = reader.fixed64();
                        break;
                    }
                case 9: {
                        message.sfixed32Val = reader.sfixed32();
                        break;
                    }
                case 10: {
                        message.sfixed64Val = reader.sfixed64();
                        break;
                    }
                case 11: {
                        message.floatVal = reader.float();
                        break;
                    }
                case 12: {
                        message.doubleVal = reader.double();
                        break;
                    }
                case 13: {
                        message.boolVal = reader.bool();
                        break;
                    }
                case 14: {
                        message.stringVal = reader.string();
                        break;
                    }
                case 15: {
                        message.bytesVal = reader.bytes();
                        break;
                    }
                case 16: {
                        message.enumVal = reader.int32();
                        break;
                    }
                case 17: {
                        message.nestedInfo = $root.proto_perf_test.NestedInfo.decode(reader, reader.uint32());
                        break;
                    }
                case 18: {
                        if (!(message.repeatedString && message.repeatedString.length))
                            message.repeatedString = [];
                        message.repeatedString.push(reader.string());
                        break;
                    }
                case 19: {
                        if (!(message.repeatedDouble && message.repeatedDouble.length))
                            message.repeatedDouble = [];
                        if ((tag & 7) === 2) {
                            let end2 = reader.uint32() + reader.pos;
                            while (reader.pos < end2)
                                message.repeatedDouble.push(reader.double());
                        } else
                            message.repeatedDouble.push(reader.double());
                        break;
                    }
                case 20: {
                        if (!(message.repeatedNested && message.repeatedNested.length))
                            message.repeatedNested = [];
                        message.repeatedNested.push($root.proto_perf_test.NestedInfo.decode(reader, reader.uint32()));
                        break;
                    }
                case 21: {
                        if (message.mapIntStr === $util.emptyObject)
                            message.mapIntStr = {};
                        let end2 = reader.uint32() + reader.pos;
                        key = 0;
                        value = "";
                        while (reader.pos < end2) {
                            let tag2 = reader.uint32();
                            switch (tag2 >>> 3) {
                            case 1:
                                key = reader.int32();
                                break;
                            case 2:
                                value = reader.string();
                                break;
                            default:
                                reader.skipType(tag2 & 7);
                                break;
                            }
                        }
                        message.mapIntStr[key] = value;
                        break;
                    }
                case 22: {
                        if (message.mapStrNested === $util.emptyObject)
                            message.mapStrNested = {};
                        let end2 = reader.uint32() + reader.pos;
                        key = "";
                        value = null;
                        while (reader.pos < end2) {
                            let tag2 = reader.uint32();
                            switch (tag2 >>> 3) {
                            case 1:
                                key = reader.string();
                                break;
                            case 2:
                                value = $root.proto_perf_test.NestedInfo.decode(reader, reader.uint32());
                                break;
                            default:
                                reader.skipType(tag2 & 7);
                                break;
                            }
                        }
                        message.mapStrNested[key] = value;
                        break;
                    }
                default:
                    reader.skipType(tag & 7);
                    break;
                }
            }
            return message;
        };

        /**
         * Decodes a TopLevelMessage message from the specified reader or buffer, length delimited.
         * @function decodeDelimited
         * @memberof proto_perf_test.TopLevelMessage
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @returns {proto_perf_test.TopLevelMessage} TopLevelMessage
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        TopLevelMessage.decodeDelimited = function decodeDelimited(reader) {
            if (!(reader instanceof $Reader))
                reader = new $Reader(reader);
            return this.decode(reader, reader.uint32());
        };

        /**
         * Verifies a TopLevelMessage message.
         * @function verify
         * @memberof proto_perf_test.TopLevelMessage
         * @static
         * @param {Object.<string,*>} message Plain object to verify
         * @returns {string|null} `null` if valid, otherwise the reason why it is not
         */
        TopLevelMessage.verify = function verify(message) {
            if (typeof message !== "object" || message === null)
                return "object expected";
            if (message.int32Val != null && message.hasOwnProperty("int32Val"))
                if (!$util.isInteger(message.int32Val))
                    return "int32Val: integer expected";
            if (message.int64Val != null && message.hasOwnProperty("int64Val"))
                if (!$util.isInteger(message.int64Val) && !(message.int64Val && $util.isInteger(message.int64Val.low) && $util.isInteger(message.int64Val.high)))
                    return "int64Val: integer|Long expected";
            if (message.uint32Val != null && message.hasOwnProperty("uint32Val"))
                if (!$util.isInteger(message.uint32Val))
                    return "uint32Val: integer expected";
            if (message.uint64Val != null && message.hasOwnProperty("uint64Val"))
                if (!$util.isInteger(message.uint64Val) && !(message.uint64Val && $util.isInteger(message.uint64Val.low) && $util.isInteger(message.uint64Val.high)))
                    return "uint64Val: integer|Long expected";
            if (message.sint32Val != null && message.hasOwnProperty("sint32Val"))
                if (!$util.isInteger(message.sint32Val))
                    return "sint32Val: integer expected";
            if (message.sint64Val != null && message.hasOwnProperty("sint64Val"))
                if (!$util.isInteger(message.sint64Val) && !(message.sint64Val && $util.isInteger(message.sint64Val.low) && $util.isInteger(message.sint64Val.high)))
                    return "sint64Val: integer|Long expected";
            if (message.fixed32Val != null && message.hasOwnProperty("fixed32Val"))
                if (!$util.isInteger(message.fixed32Val))
                    return "fixed32Val: integer expected";
            if (message.fixed64Val != null && message.hasOwnProperty("fixed64Val"))
                if (!$util.isInteger(message.fixed64Val) && !(message.fixed64Val && $util.isInteger(message.fixed64Val.low) && $util.isInteger(message.fixed64Val.high)))
                    return "fixed64Val: integer|Long expected";
            if (message.sfixed32Val != null && message.hasOwnProperty("sfixed32Val"))
                if (!$util.isInteger(message.sfixed32Val))
                    return "sfixed32Val: integer expected";
            if (message.sfixed64Val != null && message.hasOwnProperty("sfixed64Val"))
                if (!$util.isInteger(message.sfixed64Val) && !(message.sfixed64Val && $util.isInteger(message.sfixed64Val.low) && $util.isInteger(message.sfixed64Val.high)))
                    return "sfixed64Val: integer|Long expected";
            if (message.floatVal != null && message.hasOwnProperty("floatVal"))
                if (typeof message.floatVal !== "number")
                    return "floatVal: number expected";
            if (message.doubleVal != null && message.hasOwnProperty("doubleVal"))
                if (typeof message.doubleVal !== "number")
                    return "doubleVal: number expected";
            if (message.boolVal != null && message.hasOwnProperty("boolVal"))
                if (typeof message.boolVal !== "boolean")
                    return "boolVal: boolean expected";
            if (message.stringVal != null && message.hasOwnProperty("stringVal"))
                if (!$util.isString(message.stringVal))
                    return "stringVal: string expected";
            if (message.bytesVal != null && message.hasOwnProperty("bytesVal"))
                if (!(message.bytesVal && typeof message.bytesVal.length === "number" || $util.isString(message.bytesVal)))
                    return "bytesVal: buffer expected";
            if (message.enumVal != null && message.hasOwnProperty("enumVal"))
                switch (message.enumVal) {
                default:
                    return "enumVal: enum value expected";
                case 0:
                case 1:
                case 2:
                case 3:
                    break;
                }
            if (message.nestedInfo != null && message.hasOwnProperty("nestedInfo")) {
                let error = $root.proto_perf_test.NestedInfo.verify(message.nestedInfo);
                if (error)
                    return "nestedInfo." + error;
            }
            if (message.repeatedString != null && message.hasOwnProperty("repeatedString")) {
                if (!Array.isArray(message.repeatedString))
                    return "repeatedString: array expected";
                for (let i = 0; i < message.repeatedString.length; ++i)
                    if (!$util.isString(message.repeatedString[i]))
                        return "repeatedString: string[] expected";
            }
            if (message.repeatedDouble != null && message.hasOwnProperty("repeatedDouble")) {
                if (!Array.isArray(message.repeatedDouble))
                    return "repeatedDouble: array expected";
                for (let i = 0; i < message.repeatedDouble.length; ++i)
                    if (typeof message.repeatedDouble[i] !== "number")
                        return "repeatedDouble: number[] expected";
            }
            if (message.repeatedNested != null && message.hasOwnProperty("repeatedNested")) {
                if (!Array.isArray(message.repeatedNested))
                    return "repeatedNested: array expected";
                for (let i = 0; i < message.repeatedNested.length; ++i) {
                    let error = $root.proto_perf_test.NestedInfo.verify(message.repeatedNested[i]);
                    if (error)
                        return "repeatedNested." + error;
                }
            }
            if (message.mapIntStr != null && message.hasOwnProperty("mapIntStr")) {
                if (!$util.isObject(message.mapIntStr))
                    return "mapIntStr: object expected";
                let key = Object.keys(message.mapIntStr);
                for (let i = 0; i < key.length; ++i) {
                    if (!$util.key32Re.test(key[i]))
                        return "mapIntStr: integer key{k:int32} expected";
                    if (!$util.isString(message.mapIntStr[key[i]]))
                        return "mapIntStr: string{k:int32} expected";
                }
            }
            if (message.mapStrNested != null && message.hasOwnProperty("mapStrNested")) {
                if (!$util.isObject(message.mapStrNested))
                    return "mapStrNested: object expected";
                let key = Object.keys(message.mapStrNested);
                for (let i = 0; i < key.length; ++i) {
                    let error = $root.proto_perf_test.NestedInfo.verify(message.mapStrNested[key[i]]);
                    if (error)
                        return "mapStrNested." + error;
                }
            }
            return null;
        };

        /**
         * Creates a TopLevelMessage message from a plain object. Also converts values to their respective internal types.
         * @function fromObject
         * @memberof proto_perf_test.TopLevelMessage
         * @static
         * @param {Object.<string,*>} object Plain object
         * @returns {proto_perf_test.TopLevelMessage} TopLevelMessage
         */
        TopLevelMessage.fromObject = function fromObject(object) {
            if (object instanceof $root.proto_perf_test.TopLevelMessage)
                return object;
            let message = new $root.proto_perf_test.TopLevelMessage();
            if (object.int32Val != null)
                message.int32Val = object.int32Val | 0;
            if (object.int64Val != null)
                if ($util.Long)
                    (message.int64Val = $util.Long.fromValue(object.int64Val)).unsigned = false;
                else if (typeof object.int64Val === "string")
                    message.int64Val = parseInt(object.int64Val, 10);
                else if (typeof object.int64Val === "number")
                    message.int64Val = object.int64Val;
                else if (typeof object.int64Val === "object")
                    message.int64Val = new $util.LongBits(object.int64Val.low >>> 0, object.int64Val.high >>> 0).toNumber();
            if (object.uint32Val != null)
                message.uint32Val = object.uint32Val >>> 0;
            if (object.uint64Val != null)
                if ($util.Long)
                    (message.uint64Val = $util.Long.fromValue(object.uint64Val)).unsigned = true;
                else if (typeof object.uint64Val === "string")
                    message.uint64Val = parseInt(object.uint64Val, 10);
                else if (typeof object.uint64Val === "number")
                    message.uint64Val = object.uint64Val;
                else if (typeof object.uint64Val === "object")
                    message.uint64Val = new $util.LongBits(object.uint64Val.low >>> 0, object.uint64Val.high >>> 0).toNumber(true);
            if (object.sint32Val != null)
                message.sint32Val = object.sint32Val | 0;
            if (object.sint64Val != null)
                if ($util.Long)
                    (message.sint64Val = $util.Long.fromValue(object.sint64Val)).unsigned = false;
                else if (typeof object.sint64Val === "string")
                    message.sint64Val = parseInt(object.sint64Val, 10);
                else if (typeof object.sint64Val === "number")
                    message.sint64Val = object.sint64Val;
                else if (typeof object.sint64Val === "object")
                    message.sint64Val = new $util.LongBits(object.sint64Val.low >>> 0, object.sint64Val.high >>> 0).toNumber();
            if (object.fixed32Val != null)
                message.fixed32Val = object.fixed32Val >>> 0;
            if (object.fixed64Val != null)
                if ($util.Long)
                    (message.fixed64Val = $util.Long.fromValue(object.fixed64Val)).unsigned = false;
                else if (typeof object.fixed64Val === "string")
                    message.fixed64Val = parseInt(object.fixed64Val, 10);
                else if (typeof object.fixed64Val === "number")
                    message.fixed64Val = object.fixed64Val;
                else if (typeof object.fixed64Val === "object")
                    message.fixed64Val = new $util.LongBits(object.fixed64Val.low >>> 0, object.fixed64Val.high >>> 0).toNumber();
            if (object.sfixed32Val != null)
                message.sfixed32Val = object.sfixed32Val | 0;
            if (object.sfixed64Val != null)
                if ($util.Long)
                    (message.sfixed64Val = $util.Long.fromValue(object.sfixed64Val)).unsigned = false;
                else if (typeof object.sfixed64Val === "string")
                    message.sfixed64Val = parseInt(object.sfixed64Val, 10);
                else if (typeof object.sfixed64Val === "number")
                    message.sfixed64Val = object.sfixed64Val;
                else if (typeof object.sfixed64Val === "object")
                    message.sfixed64Val = new $util.LongBits(object.sfixed64Val.low >>> 0, object.sfixed64Val.high >>> 0).toNumber();
            if (object.floatVal != null)
                message.floatVal = Number(object.floatVal);
            if (object.doubleVal != null)
                message.doubleVal = Number(object.doubleVal);
            if (object.boolVal != null)
                message.boolVal = Boolean(object.boolVal);
            if (object.stringVal != null)
                message.stringVal = String(object.stringVal);
            if (object.bytesVal != null)
                if (typeof object.bytesVal === "string")
                    $util.base64.decode(object.bytesVal, message.bytesVal = $util.newBuffer($util.base64.length(object.bytesVal)), 0);
                else if (object.bytesVal.length >= 0)
                    message.bytesVal = object.bytesVal;
            switch (object.enumVal) {
            default:
                if (typeof object.enumVal === "number") {
                    message.enumVal = object.enumVal;
                    break;
                }
                break;
            case "DATA_UNKNOWN":
            case 0:
                message.enumVal = 0;
                break;
            case "DATA_USER":
            case 1:
                message.enumVal = 1;
                break;
            case "DATA_ORDER":
            case 2:
                message.enumVal = 2;
                break;
            case "DATA_PRODUCT":
            case 3:
                message.enumVal = 3;
                break;
            }
            if (object.nestedInfo != null) {
                if (typeof object.nestedInfo !== "object")
                    throw TypeError(".proto_perf_test.TopLevelMessage.nestedInfo: object expected");
                message.nestedInfo = $root.proto_perf_test.NestedInfo.fromObject(object.nestedInfo);
            }
            if (object.repeatedString) {
                if (!Array.isArray(object.repeatedString))
                    throw TypeError(".proto_perf_test.TopLevelMessage.repeatedString: array expected");
                message.repeatedString = [];
                for (let i = 0; i < object.repeatedString.length; ++i)
                    message.repeatedString[i] = String(object.repeatedString[i]);
            }
            if (object.repeatedDouble) {
                if (!Array.isArray(object.repeatedDouble))
                    throw TypeError(".proto_perf_test.TopLevelMessage.repeatedDouble: array expected");
                message.repeatedDouble = [];
                for (let i = 0; i < object.repeatedDouble.length; ++i)
                    message.repeatedDouble[i] = Number(object.repeatedDouble[i]);
            }
            if (object.repeatedNested) {
                if (!Array.isArray(object.repeatedNested))
                    throw TypeError(".proto_perf_test.TopLevelMessage.repeatedNested: array expected");
                message.repeatedNested = [];
                for (let i = 0; i < object.repeatedNested.length; ++i) {
                    if (typeof object.repeatedNested[i] !== "object")
                        throw TypeError(".proto_perf_test.TopLevelMessage.repeatedNested: object expected");
                    message.repeatedNested[i] = $root.proto_perf_test.NestedInfo.fromObject(object.repeatedNested[i]);
                }
            }
            if (object.mapIntStr) {
                if (typeof object.mapIntStr !== "object")
                    throw TypeError(".proto_perf_test.TopLevelMessage.mapIntStr: object expected");
                message.mapIntStr = {};
                for (let keys = Object.keys(object.mapIntStr), i = 0; i < keys.length; ++i)
                    message.mapIntStr[keys[i]] = String(object.mapIntStr[keys[i]]);
            }
            if (object.mapStrNested) {
                if (typeof object.mapStrNested !== "object")
                    throw TypeError(".proto_perf_test.TopLevelMessage.mapStrNested: object expected");
                message.mapStrNested = {};
                for (let keys = Object.keys(object.mapStrNested), i = 0; i < keys.length; ++i) {
                    if (typeof object.mapStrNested[keys[i]] !== "object")
                        throw TypeError(".proto_perf_test.TopLevelMessage.mapStrNested: object expected");
                    message.mapStrNested[keys[i]] = $root.proto_perf_test.NestedInfo.fromObject(object.mapStrNested[keys[i]]);
                }
            }
            return message;
        };

        /**
         * Creates a plain object from a TopLevelMessage message. Also converts values to other types if specified.
         * @function toObject
         * @memberof proto_perf_test.TopLevelMessage
         * @static
         * @param {proto_perf_test.TopLevelMessage} message TopLevelMessage
         * @param {$protobuf.IConversionOptions} [options] Conversion options
         * @returns {Object.<string,*>} Plain object
         */
        TopLevelMessage.toObject = function toObject(message, options) {
            if (!options)
                options = {};
            let object = {};
            if (options.arrays || options.defaults) {
                object.repeatedString = [];
                object.repeatedDouble = [];
                object.repeatedNested = [];
            }
            if (options.objects || options.defaults) {
                object.mapIntStr = {};
                object.mapStrNested = {};
            }
            if (options.defaults) {
                object.int32Val = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, false);
                    object.int64Val = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.int64Val = options.longs === String ? "0" : 0;
                object.uint32Val = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, true);
                    object.uint64Val = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.uint64Val = options.longs === String ? "0" : 0;
                object.sint32Val = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, false);
                    object.sint64Val = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.sint64Val = options.longs === String ? "0" : 0;
                object.fixed32Val = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, false);
                    object.fixed64Val = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.fixed64Val = options.longs === String ? "0" : 0;
                object.sfixed32Val = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, false);
                    object.sfixed64Val = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.sfixed64Val = options.longs === String ? "0" : 0;
                object.floatVal = 0;
                object.doubleVal = 0;
                object.boolVal = false;
                object.stringVal = "";
                if (options.bytes === String)
                    object.bytesVal = "";
                else {
                    object.bytesVal = [];
                    if (options.bytes !== Array)
                        object.bytesVal = $util.newBuffer(object.bytesVal);
                }
                object.enumVal = options.enums === String ? "DATA_UNKNOWN" : 0;
                object.nestedInfo = null;
            }
            if (message.int32Val != null && message.hasOwnProperty("int32Val"))
                object.int32Val = message.int32Val;
            if (message.int64Val != null && message.hasOwnProperty("int64Val"))
                if (typeof message.int64Val === "number")
                    object.int64Val = options.longs === String ? String(message.int64Val) : message.int64Val;
                else
                    object.int64Val = options.longs === String ? $util.Long.prototype.toString.call(message.int64Val) : options.longs === Number ? new $util.LongBits(message.int64Val.low >>> 0, message.int64Val.high >>> 0).toNumber() : message.int64Val;
            if (message.uint32Val != null && message.hasOwnProperty("uint32Val"))
                object.uint32Val = message.uint32Val;
            if (message.uint64Val != null && message.hasOwnProperty("uint64Val"))
                if (typeof message.uint64Val === "number")
                    object.uint64Val = options.longs === String ? String(message.uint64Val) : message.uint64Val;
                else
                    object.uint64Val = options.longs === String ? $util.Long.prototype.toString.call(message.uint64Val) : options.longs === Number ? new $util.LongBits(message.uint64Val.low >>> 0, message.uint64Val.high >>> 0).toNumber(true) : message.uint64Val;
            if (message.sint32Val != null && message.hasOwnProperty("sint32Val"))
                object.sint32Val = message.sint32Val;
            if (message.sint64Val != null && message.hasOwnProperty("sint64Val"))
                if (typeof message.sint64Val === "number")
                    object.sint64Val = options.longs === String ? String(message.sint64Val) : message.sint64Val;
                else
                    object.sint64Val = options.longs === String ? $util.Long.prototype.toString.call(message.sint64Val) : options.longs === Number ? new $util.LongBits(message.sint64Val.low >>> 0, message.sint64Val.high >>> 0).toNumber() : message.sint64Val;
            if (message.fixed32Val != null && message.hasOwnProperty("fixed32Val"))
                object.fixed32Val = message.fixed32Val;
            if (message.fixed64Val != null && message.hasOwnProperty("fixed64Val"))
                if (typeof message.fixed64Val === "number")
                    object.fixed64Val = options.longs === String ? String(message.fixed64Val) : message.fixed64Val;
                else
                    object.fixed64Val = options.longs === String ? $util.Long.prototype.toString.call(message.fixed64Val) : options.longs === Number ? new $util.LongBits(message.fixed64Val.low >>> 0, message.fixed64Val.high >>> 0).toNumber() : message.fixed64Val;
            if (message.sfixed32Val != null && message.hasOwnProperty("sfixed32Val"))
                object.sfixed32Val = message.sfixed32Val;
            if (message.sfixed64Val != null && message.hasOwnProperty("sfixed64Val"))
                if (typeof message.sfixed64Val === "number")
                    object.sfixed64Val = options.longs === String ? String(message.sfixed64Val) : message.sfixed64Val;
                else
                    object.sfixed64Val = options.longs === String ? $util.Long.prototype.toString.call(message.sfixed64Val) : options.longs === Number ? new $util.LongBits(message.sfixed64Val.low >>> 0, message.sfixed64Val.high >>> 0).toNumber() : message.sfixed64Val;
            if (message.floatVal != null && message.hasOwnProperty("floatVal"))
                object.floatVal = options.json && !isFinite(message.floatVal) ? String(message.floatVal) : message.floatVal;
            if (message.doubleVal != null && message.hasOwnProperty("doubleVal"))
                object.doubleVal = options.json && !isFinite(message.doubleVal) ? String(message.doubleVal) : message.doubleVal;
            if (message.boolVal != null && message.hasOwnProperty("boolVal"))
                object.boolVal = message.boolVal;
            if (message.stringVal != null && message.hasOwnProperty("stringVal"))
                object.stringVal = message.stringVal;
            if (message.bytesVal != null && message.hasOwnProperty("bytesVal"))
                object.bytesVal = options.bytes === String ? $util.base64.encode(message.bytesVal, 0, message.bytesVal.length) : options.bytes === Array ? Array.prototype.slice.call(message.bytesVal) : message.bytesVal;
            if (message.enumVal != null && message.hasOwnProperty("enumVal"))
                object.enumVal = options.enums === String ? $root.proto_perf_test.DataType[message.enumVal] === undefined ? message.enumVal : $root.proto_perf_test.DataType[message.enumVal] : message.enumVal;
            if (message.nestedInfo != null && message.hasOwnProperty("nestedInfo"))
                object.nestedInfo = $root.proto_perf_test.NestedInfo.toObject(message.nestedInfo, options);
            if (message.repeatedString && message.repeatedString.length) {
                object.repeatedString = [];
                for (let j = 0; j < message.repeatedString.length; ++j)
                    object.repeatedString[j] = message.repeatedString[j];
            }
            if (message.repeatedDouble && message.repeatedDouble.length) {
                object.repeatedDouble = [];
                for (let j = 0; j < message.repeatedDouble.length; ++j)
                    object.repeatedDouble[j] = options.json && !isFinite(message.repeatedDouble[j]) ? String(message.repeatedDouble[j]) : message.repeatedDouble[j];
            }
            if (message.repeatedNested && message.repeatedNested.length) {
                object.repeatedNested = [];
                for (let j = 0; j < message.repeatedNested.length; ++j)
                    object.repeatedNested[j] = $root.proto_perf_test.NestedInfo.toObject(message.repeatedNested[j], options);
            }
            let keys2;
            if (message.mapIntStr && (keys2 = Object.keys(message.mapIntStr)).length) {
                object.mapIntStr = {};
                for (let j = 0; j < keys2.length; ++j)
                    object.mapIntStr[keys2[j]] = message.mapIntStr[keys2[j]];
            }
            if (message.mapStrNested && (keys2 = Object.keys(message.mapStrNested)).length) {
                object.mapStrNested = {};
                for (let j = 0; j < keys2.length; ++j)
                    object.mapStrNested[keys2[j]] = $root.proto_perf_test.NestedInfo.toObject(message.mapStrNested[keys2[j]], options);
            }
            return object;
        };

        /**
         * Converts this TopLevelMessage to JSON.
         * @function toJSON
         * @memberof proto_perf_test.TopLevelMessage
         * @instance
         * @returns {Object.<string,*>} JSON object
         */
        TopLevelMessage.prototype.toJSON = function toJSON() {
            return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
        };

        /**
         * Gets the default type url for TopLevelMessage
         * @function getTypeUrl
         * @memberof proto_perf_test.TopLevelMessage
         * @static
         * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns {string} The default type url
         */
        TopLevelMessage.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
            if (typeUrlPrefix === undefined) {
                typeUrlPrefix = "type.googleapis.com";
            }
            return typeUrlPrefix + "/proto_perf_test.TopLevelMessage";
        };

        return TopLevelMessage;
    })();

    proto_perf_test.DataSet = (function() {

        /**
         * Properties of a DataSet.
         * @memberof proto_perf_test
         * @interface IDataSet
         * @property {Array.<proto_perf_test.ITopLevelMessage>|null} [items] DataSet items
         */

        /**
         * Constructs a new DataSet.
         * @memberof proto_perf_test
         * @classdesc Represents a DataSet.
         * @implements IDataSet
         * @constructor
         * @param {proto_perf_test.IDataSet=} [properties] Properties to set
         */
        function DataSet(properties) {
            this.items = [];
            if (properties)
                for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                    if (properties[keys[i]] != null)
                        this[keys[i]] = properties[keys[i]];
        }

        /**
         * DataSet items.
         * @member {Array.<proto_perf_test.ITopLevelMessage>} items
         * @memberof proto_perf_test.DataSet
         * @instance
         */
        DataSet.prototype.items = $util.emptyArray;

        /**
         * Creates a new DataSet instance using the specified properties.
         * @function create
         * @memberof proto_perf_test.DataSet
         * @static
         * @param {proto_perf_test.IDataSet=} [properties] Properties to set
         * @returns {proto_perf_test.DataSet} DataSet instance
         */
        DataSet.create = function create(properties) {
            return new DataSet(properties);
        };

        /**
         * Encodes the specified DataSet message. Does not implicitly {@link proto_perf_test.DataSet.verify|verify} messages.
         * @function encode
         * @memberof proto_perf_test.DataSet
         * @static
         * @param {proto_perf_test.IDataSet} message DataSet message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        DataSet.encode = function encode(message, writer) {
            if (!writer)
                writer = $Writer.create();
            if (message.items != null && message.items.length)
                for (let i = 0; i < message.items.length; ++i)
                    $root.proto_perf_test.TopLevelMessage.encode(message.items[i], writer.uint32(/* id 1, wireType 2 =*/10).fork()).ldelim();
            return writer;
        };

        /**
         * Encodes the specified DataSet message, length delimited. Does not implicitly {@link proto_perf_test.DataSet.verify|verify} messages.
         * @function encodeDelimited
         * @memberof proto_perf_test.DataSet
         * @static
         * @param {proto_perf_test.IDataSet} message DataSet message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        DataSet.encodeDelimited = function encodeDelimited(message, writer) {
            return this.encode(message, writer).ldelim();
        };

        /**
         * Decodes a DataSet message from the specified reader or buffer.
         * @function decode
         * @memberof proto_perf_test.DataSet
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @param {number} [length] Message length if known beforehand
         * @returns {proto_perf_test.DataSet} DataSet
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        DataSet.decode = function decode(reader, length, error) {
            if (!(reader instanceof $Reader))
                reader = $Reader.create(reader);
            let end = length === undefined ? reader.len : reader.pos + length, message = new $root.proto_perf_test.DataSet();
            while (reader.pos < end) {
                let tag = reader.uint32();
                if (tag === error)
                    break;
                switch (tag >>> 3) {
                case 1: {
                        if (!(message.items && message.items.length))
                            message.items = [];
                        message.items.push($root.proto_perf_test.TopLevelMessage.decode(reader, reader.uint32()));
                        break;
                    }
                default:
                    reader.skipType(tag & 7);
                    break;
                }
            }
            return message;
        };

        /**
         * Decodes a DataSet message from the specified reader or buffer, length delimited.
         * @function decodeDelimited
         * @memberof proto_perf_test.DataSet
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @returns {proto_perf_test.DataSet} DataSet
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        DataSet.decodeDelimited = function decodeDelimited(reader) {
            if (!(reader instanceof $Reader))
                reader = new $Reader(reader);
            return this.decode(reader, reader.uint32());
        };

        /**
         * Verifies a DataSet message.
         * @function verify
         * @memberof proto_perf_test.DataSet
         * @static
         * @param {Object.<string,*>} message Plain object to verify
         * @returns {string|null} `null` if valid, otherwise the reason why it is not
         */
        DataSet.verify = function verify(message) {
            if (typeof message !== "object" || message === null)
                return "object expected";
            if (message.items != null && message.hasOwnProperty("items")) {
                if (!Array.isArray(message.items))
                    return "items: array expected";
                for (let i = 0; i < message.items.length; ++i) {
                    let error = $root.proto_perf_test.TopLevelMessage.verify(message.items[i]);
                    if (error)
                        return "items." + error;
                }
            }
            return null;
        };

        /**
         * Creates a DataSet message from a plain object. Also converts values to their respective internal types.
         * @function fromObject
         * @memberof proto_perf_test.DataSet
         * @static
         * @param {Object.<string,*>} object Plain object
         * @returns {proto_perf_test.DataSet} DataSet
         */
        DataSet.fromObject = function fromObject(object) {
            if (object instanceof $root.proto_perf_test.DataSet)
                return object;
            let message = new $root.proto_perf_test.DataSet();
            if (object.items) {
                if (!Array.isArray(object.items))
                    throw TypeError(".proto_perf_test.DataSet.items: array expected");
                message.items = [];
                for (let i = 0; i < object.items.length; ++i) {
                    if (typeof object.items[i] !== "object")
                        throw TypeError(".proto_perf_test.DataSet.items: object expected");
                    message.items[i] = $root.proto_perf_test.TopLevelMessage.fromObject(object.items[i]);
                }
            }
            return message;
        };

        /**
         * Creates a plain object from a DataSet message. Also converts values to other types if specified.
         * @function toObject
         * @memberof proto_perf_test.DataSet
         * @static
         * @param {proto_perf_test.DataSet} message DataSet
         * @param {$protobuf.IConversionOptions} [options] Conversion options
         * @returns {Object.<string,*>} Plain object
         */
        DataSet.toObject = function toObject(message, options) {
            if (!options)
                options = {};
            let object = {};
            if (options.arrays || options.defaults)
                object.items = [];
            if (message.items && message.items.length) {
                object.items = [];
                for (let j = 0; j < message.items.length; ++j)
                    object.items[j] = $root.proto_perf_test.TopLevelMessage.toObject(message.items[j], options);
            }
            return object;
        };

        /**
         * Converts this DataSet to JSON.
         * @function toJSON
         * @memberof proto_perf_test.DataSet
         * @instance
         * @returns {Object.<string,*>} JSON object
         */
        DataSet.prototype.toJSON = function toJSON() {
            return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
        };

        /**
         * Gets the default type url for DataSet
         * @function getTypeUrl
         * @memberof proto_perf_test.DataSet
         * @static
         * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns {string} The default type url
         */
        DataSet.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
            if (typeUrlPrefix === undefined) {
                typeUrlPrefix = "type.googleapis.com";
            }
            return typeUrlPrefix + "/proto_perf_test.DataSet";
        };

        return DataSet;
    })();

    return proto_perf_test;
})();

export const com = $root.com = (() => {

    /**
     * Namespace com.
     * @exports com
     * @namespace
     */
    const com = {};

    com.example = (function() {

        /**
         * Namespace example.
         * @memberof com
         * @namespace
         */
        const example = {};

        example.Resp = (function() {

            /**
             * Properties of a Resp.
             * @memberof com.example
             * @interface IResp
             * @property {number|null} [a] Resp a
             * @property {number|null} [b] Resp b
             * @property {number|Long|null} [c] Resp c
             * @property {com.example.IInfoList|null} [d] Resp d
             */

            /**
             * Constructs a new Resp.
             * @memberof com.example
             * @classdesc Represents a Resp.
             * @implements IResp
             * @constructor
             * @param {com.example.IResp=} [properties] Properties to set
             */
            function Resp(properties) {
                if (properties)
                    for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                        if (properties[keys[i]] != null)
                            this[keys[i]] = properties[keys[i]];
            }

            /**
             * Resp a.
             * @member {number} a
             * @memberof com.example.Resp
             * @instance
             */
            Resp.prototype.a = 0;

            /**
             * Resp b.
             * @member {number} b
             * @memberof com.example.Resp
             * @instance
             */
            Resp.prototype.b = 0;

            /**
             * Resp c.
             * @member {number|Long} c
             * @memberof com.example.Resp
             * @instance
             */
            Resp.prototype.c = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * Resp d.
             * @member {com.example.IInfoList|null|undefined} d
             * @memberof com.example.Resp
             * @instance
             */
            Resp.prototype.d = null;

            /**
             * Creates a new Resp instance using the specified properties.
             * @function create
             * @memberof com.example.Resp
             * @static
             * @param {com.example.IResp=} [properties] Properties to set
             * @returns {com.example.Resp} Resp instance
             */
            Resp.create = function create(properties) {
                return new Resp(properties);
            };

            /**
             * Encodes the specified Resp message. Does not implicitly {@link com.example.Resp.verify|verify} messages.
             * @function encode
             * @memberof com.example.Resp
             * @static
             * @param {com.example.IResp} message Resp message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            Resp.encode = function encode(message, writer) {
                if (!writer)
                    writer = $Writer.create();
                if (message.a != null && Object.hasOwnProperty.call(message, "a"))
                    writer.uint32(/* id 1, wireType 0 =*/8).int32(message.a);
                if (message.b != null && Object.hasOwnProperty.call(message, "b"))
                    writer.uint32(/* id 2, wireType 0 =*/16).int32(message.b);
                if (message.c != null && Object.hasOwnProperty.call(message, "c"))
                    writer.uint32(/* id 3, wireType 0 =*/24).uint64(message.c);
                if (message.d != null && Object.hasOwnProperty.call(message, "d"))
                    $root.com.example.InfoList.encode(message.d, writer.uint32(/* id 4, wireType 2 =*/34).fork()).ldelim();
                return writer;
            };

            /**
             * Encodes the specified Resp message, length delimited. Does not implicitly {@link com.example.Resp.verify|verify} messages.
             * @function encodeDelimited
             * @memberof com.example.Resp
             * @static
             * @param {com.example.IResp} message Resp message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            Resp.encodeDelimited = function encodeDelimited(message, writer) {
                return this.encode(message, writer).ldelim();
            };

            /**
             * Decodes a Resp message from the specified reader or buffer.
             * @function decode
             * @memberof com.example.Resp
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @param {number} [length] Message length if known beforehand
             * @returns {com.example.Resp} Resp
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            Resp.decode = function decode(reader, length, error) {
                if (!(reader instanceof $Reader))
                    reader = $Reader.create(reader);
                let end = length === undefined ? reader.len : reader.pos + length, message = new $root.com.example.Resp();
                while (reader.pos < end) {
                    let tag = reader.uint32();
                    if (tag === error)
                        break;
                    switch (tag >>> 3) {
                    case 1: {
                            message.a = reader.int32();
                            break;
                        }
                    case 2: {
                            message.b = reader.int32();
                            break;
                        }
                    case 3: {
                            message.c = reader.uint64();
                            break;
                        }
                    case 4: {
                            message.d = $root.com.example.InfoList.decode(reader, reader.uint32());
                            break;
                        }
                    default:
                        reader.skipType(tag & 7);
                        break;
                    }
                }
                return message;
            };

            /**
             * Decodes a Resp message from the specified reader or buffer, length delimited.
             * @function decodeDelimited
             * @memberof com.example.Resp
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @returns {com.example.Resp} Resp
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            Resp.decodeDelimited = function decodeDelimited(reader) {
                if (!(reader instanceof $Reader))
                    reader = new $Reader(reader);
                return this.decode(reader, reader.uint32());
            };

            /**
             * Verifies a Resp message.
             * @function verify
             * @memberof com.example.Resp
             * @static
             * @param {Object.<string,*>} message Plain object to verify
             * @returns {string|null} `null` if valid, otherwise the reason why it is not
             */
            Resp.verify = function verify(message) {
                if (typeof message !== "object" || message === null)
                    return "object expected";
                if (message.a != null && message.hasOwnProperty("a"))
                    if (!$util.isInteger(message.a))
                        return "a: integer expected";
                if (message.b != null && message.hasOwnProperty("b"))
                    if (!$util.isInteger(message.b))
                        return "b: integer expected";
                if (message.c != null && message.hasOwnProperty("c"))
                    if (!$util.isInteger(message.c) && !(message.c && $util.isInteger(message.c.low) && $util.isInteger(message.c.high)))
                        return "c: integer|Long expected";
                if (message.d != null && message.hasOwnProperty("d")) {
                    let error = $root.com.example.InfoList.verify(message.d);
                    if (error)
                        return "d." + error;
                }
                return null;
            };

            /**
             * Creates a Resp message from a plain object. Also converts values to their respective internal types.
             * @function fromObject
             * @memberof com.example.Resp
             * @static
             * @param {Object.<string,*>} object Plain object
             * @returns {com.example.Resp} Resp
             */
            Resp.fromObject = function fromObject(object) {
                if (object instanceof $root.com.example.Resp)
                    return object;
                let message = new $root.com.example.Resp();
                if (object.a != null)
                    message.a = object.a | 0;
                if (object.b != null)
                    message.b = object.b | 0;
                if (object.c != null)
                    if ($util.Long)
                        (message.c = $util.Long.fromValue(object.c)).unsigned = true;
                    else if (typeof object.c === "string")
                        message.c = parseInt(object.c, 10);
                    else if (typeof object.c === "number")
                        message.c = object.c;
                    else if (typeof object.c === "object")
                        message.c = new $util.LongBits(object.c.low >>> 0, object.c.high >>> 0).toNumber(true);
                if (object.d != null) {
                    if (typeof object.d !== "object")
                        throw TypeError(".com.example.Resp.d: object expected");
                    message.d = $root.com.example.InfoList.fromObject(object.d);
                }
                return message;
            };

            /**
             * Creates a plain object from a Resp message. Also converts values to other types if specified.
             * @function toObject
             * @memberof com.example.Resp
             * @static
             * @param {com.example.Resp} message Resp
             * @param {$protobuf.IConversionOptions} [options] Conversion options
             * @returns {Object.<string,*>} Plain object
             */
            Resp.toObject = function toObject(message, options) {
                if (!options)
                    options = {};
                let object = {};
                if (options.defaults) {
                    object.a = 0;
                    object.b = 0;
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.c = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.c = options.longs === String ? "0" : 0;
                    object.d = null;
                }
                if (message.a != null && message.hasOwnProperty("a"))
                    object.a = message.a;
                if (message.b != null && message.hasOwnProperty("b"))
                    object.b = message.b;
                if (message.c != null && message.hasOwnProperty("c"))
                    if (typeof message.c === "number")
                        object.c = options.longs === String ? String(message.c) : message.c;
                    else
                        object.c = options.longs === String ? $util.Long.prototype.toString.call(message.c) : options.longs === Number ? new $util.LongBits(message.c.low >>> 0, message.c.high >>> 0).toNumber(true) : message.c;
                if (message.d != null && message.hasOwnProperty("d"))
                    object.d = $root.com.example.InfoList.toObject(message.d, options);
                return object;
            };

            /**
             * Converts this Resp to JSON.
             * @function toJSON
             * @memberof com.example.Resp
             * @instance
             * @returns {Object.<string,*>} JSON object
             */
            Resp.prototype.toJSON = function toJSON() {
                return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
            };

            /**
             * Gets the default type url for Resp
             * @function getTypeUrl
             * @memberof com.example.Resp
             * @static
             * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns {string} The default type url
             */
            Resp.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
                if (typeUrlPrefix === undefined) {
                    typeUrlPrefix = "type.googleapis.com";
                }
                return typeUrlPrefix + "/com.example.Resp";
            };

            return Resp;
        })();

        example.InfoList = (function() {

            /**
             * Properties of an InfoList.
             * @memberof com.example
             * @interface IInfoList
             * @property {Array.<com.example.IInfo>|null} [a] InfoList a
             */

            /**
             * Constructs a new InfoList.
             * @memberof com.example
             * @classdesc Represents an InfoList.
             * @implements IInfoList
             * @constructor
             * @param {com.example.IInfoList=} [properties] Properties to set
             */
            function InfoList(properties) {
                this.a = [];
                if (properties)
                    for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                        if (properties[keys[i]] != null)
                            this[keys[i]] = properties[keys[i]];
            }

            /**
             * InfoList a.
             * @member {Array.<com.example.IInfo>} a
             * @memberof com.example.InfoList
             * @instance
             */
            InfoList.prototype.a = $util.emptyArray;

            /**
             * Creates a new InfoList instance using the specified properties.
             * @function create
             * @memberof com.example.InfoList
             * @static
             * @param {com.example.IInfoList=} [properties] Properties to set
             * @returns {com.example.InfoList} InfoList instance
             */
            InfoList.create = function create(properties) {
                return new InfoList(properties);
            };

            /**
             * Encodes the specified InfoList message. Does not implicitly {@link com.example.InfoList.verify|verify} messages.
             * @function encode
             * @memberof com.example.InfoList
             * @static
             * @param {com.example.IInfoList} message InfoList message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            InfoList.encode = function encode(message, writer) {
                if (!writer)
                    writer = $Writer.create();
                if (message.a != null && message.a.length)
                    for (let i = 0; i < message.a.length; ++i)
                        $root.com.example.Info.encode(message.a[i], writer.uint32(/* id 1, wireType 2 =*/10).fork()).ldelim();
                return writer;
            };

            /**
             * Encodes the specified InfoList message, length delimited. Does not implicitly {@link com.example.InfoList.verify|verify} messages.
             * @function encodeDelimited
             * @memberof com.example.InfoList
             * @static
             * @param {com.example.IInfoList} message InfoList message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            InfoList.encodeDelimited = function encodeDelimited(message, writer) {
                return this.encode(message, writer).ldelim();
            };

            /**
             * Decodes an InfoList message from the specified reader or buffer.
             * @function decode
             * @memberof com.example.InfoList
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @param {number} [length] Message length if known beforehand
             * @returns {com.example.InfoList} InfoList
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            InfoList.decode = function decode(reader, length, error) {
                if (!(reader instanceof $Reader))
                    reader = $Reader.create(reader);
                let end = length === undefined ? reader.len : reader.pos + length, message = new $root.com.example.InfoList();
                while (reader.pos < end) {
                    let tag = reader.uint32();
                    if (tag === error)
                        break;
                    switch (tag >>> 3) {
                    case 1: {
                            if (!(message.a && message.a.length))
                                message.a = [];
                            message.a.push($root.com.example.Info.decode(reader, reader.uint32()));
                            break;
                        }
                    default:
                        reader.skipType(tag & 7);
                        break;
                    }
                }
                return message;
            };

            /**
             * Decodes an InfoList message from the specified reader or buffer, length delimited.
             * @function decodeDelimited
             * @memberof com.example.InfoList
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @returns {com.example.InfoList} InfoList
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            InfoList.decodeDelimited = function decodeDelimited(reader) {
                if (!(reader instanceof $Reader))
                    reader = new $Reader(reader);
                return this.decode(reader, reader.uint32());
            };

            /**
             * Verifies an InfoList message.
             * @function verify
             * @memberof com.example.InfoList
             * @static
             * @param {Object.<string,*>} message Plain object to verify
             * @returns {string|null} `null` if valid, otherwise the reason why it is not
             */
            InfoList.verify = function verify(message) {
                if (typeof message !== "object" || message === null)
                    return "object expected";
                if (message.a != null && message.hasOwnProperty("a")) {
                    if (!Array.isArray(message.a))
                        return "a: array expected";
                    for (let i = 0; i < message.a.length; ++i) {
                        let error = $root.com.example.Info.verify(message.a[i]);
                        if (error)
                            return "a." + error;
                    }
                }
                return null;
            };

            /**
             * Creates an InfoList message from a plain object. Also converts values to their respective internal types.
             * @function fromObject
             * @memberof com.example.InfoList
             * @static
             * @param {Object.<string,*>} object Plain object
             * @returns {com.example.InfoList} InfoList
             */
            InfoList.fromObject = function fromObject(object) {
                if (object instanceof $root.com.example.InfoList)
                    return object;
                let message = new $root.com.example.InfoList();
                if (object.a) {
                    if (!Array.isArray(object.a))
                        throw TypeError(".com.example.InfoList.a: array expected");
                    message.a = [];
                    for (let i = 0; i < object.a.length; ++i) {
                        if (typeof object.a[i] !== "object")
                            throw TypeError(".com.example.InfoList.a: object expected");
                        message.a[i] = $root.com.example.Info.fromObject(object.a[i]);
                    }
                }
                return message;
            };

            /**
             * Creates a plain object from an InfoList message. Also converts values to other types if specified.
             * @function toObject
             * @memberof com.example.InfoList
             * @static
             * @param {com.example.InfoList} message InfoList
             * @param {$protobuf.IConversionOptions} [options] Conversion options
             * @returns {Object.<string,*>} Plain object
             */
            InfoList.toObject = function toObject(message, options) {
                if (!options)
                    options = {};
                let object = {};
                if (options.arrays || options.defaults)
                    object.a = [];
                if (message.a && message.a.length) {
                    object.a = [];
                    for (let j = 0; j < message.a.length; ++j)
                        object.a[j] = $root.com.example.Info.toObject(message.a[j], options);
                }
                return object;
            };

            /**
             * Converts this InfoList to JSON.
             * @function toJSON
             * @memberof com.example.InfoList
             * @instance
             * @returns {Object.<string,*>} JSON object
             */
            InfoList.prototype.toJSON = function toJSON() {
                return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
            };

            /**
             * Gets the default type url for InfoList
             * @function getTypeUrl
             * @memberof com.example.InfoList
             * @static
             * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns {string} The default type url
             */
            InfoList.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
                if (typeUrlPrefix === undefined) {
                    typeUrlPrefix = "type.googleapis.com";
                }
                return typeUrlPrefix + "/com.example.InfoList";
            };

            return InfoList;
        })();

        example.Info = (function() {

            /**
             * Properties of an Info.
             * @memberof com.example
             * @interface IInfo
             * @property {number|Long|null} [a] Info a
             * @property {number|Long|null} [b] Info b
             * @property {number|Long|null} [c] Info c
             * @property {number|null} [d] Info d
             * @property {number|null} [e] Info e
             * @property {number|null} [f] Info f
             * @property {number|Long|null} [g] Info g
             * @property {number|null} [h] Info h
             * @property {com.example.ITInfo|null} [i] Info i
             * @property {number|Long|null} [j] Info j
             * @property {com.example.ITList|null} [k] Info k
             * @property {number|Long|null} [l] Info l
             * @property {number|null} [m] Info m
             * @property {number|null} [n] Info n
             * @property {number|Long|null} [o] Info o
             */

            /**
             * Constructs a new Info.
             * @memberof com.example
             * @classdesc Represents an Info.
             * @implements IInfo
             * @constructor
             * @param {com.example.IInfo=} [properties] Properties to set
             */
            function Info(properties) {
                if (properties)
                    for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                        if (properties[keys[i]] != null)
                            this[keys[i]] = properties[keys[i]];
            }

            /**
             * Info a.
             * @member {number|Long} a
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.a = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * Info b.
             * @member {number|Long} b
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.b = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * Info c.
             * @member {number|Long} c
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.c = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * Info d.
             * @member {number} d
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.d = 0;

            /**
             * Info e.
             * @member {number} e
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.e = 0;

            /**
             * Info f.
             * @member {number} f
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.f = 0;

            /**
             * Info g.
             * @member {number|Long} g
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.g = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * Info h.
             * @member {number} h
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.h = 0;

            /**
             * Info i.
             * @member {com.example.ITInfo|null|undefined} i
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.i = null;

            /**
             * Info j.
             * @member {number|Long} j
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.j = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * Info k.
             * @member {com.example.ITList|null|undefined} k
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.k = null;

            /**
             * Info l.
             * @member {number|Long} l
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.l = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * Info m.
             * @member {number} m
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.m = 0;

            /**
             * Info n.
             * @member {number} n
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.n = 0;

            /**
             * Info o.
             * @member {number|Long} o
             * @memberof com.example.Info
             * @instance
             */
            Info.prototype.o = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * Creates a new Info instance using the specified properties.
             * @function create
             * @memberof com.example.Info
             * @static
             * @param {com.example.IInfo=} [properties] Properties to set
             * @returns {com.example.Info} Info instance
             */
            Info.create = function create(properties) {
                return new Info(properties);
            };

            /**
             * Encodes the specified Info message. Does not implicitly {@link com.example.Info.verify|verify} messages.
             * @function encode
             * @memberof com.example.Info
             * @static
             * @param {com.example.IInfo} message Info message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            Info.encode = function encode(message, writer) {
                if (!writer)
                    writer = $Writer.create();
                if (message.a != null && Object.hasOwnProperty.call(message, "a"))
                    writer.uint32(/* id 1, wireType 0 =*/8).uint64(message.a);
                if (message.b != null && Object.hasOwnProperty.call(message, "b"))
                    writer.uint32(/* id 2, wireType 0 =*/16).uint64(message.b);
                if (message.c != null && Object.hasOwnProperty.call(message, "c"))
                    writer.uint32(/* id 3, wireType 0 =*/24).uint64(message.c);
                if (message.d != null && Object.hasOwnProperty.call(message, "d"))
                    writer.uint32(/* id 4, wireType 0 =*/32).uint32(message.d);
                if (message.e != null && Object.hasOwnProperty.call(message, "e"))
                    writer.uint32(/* id 5, wireType 0 =*/40).uint32(message.e);
                if (message.f != null && Object.hasOwnProperty.call(message, "f"))
                    writer.uint32(/* id 6, wireType 0 =*/48).uint32(message.f);
                if (message.g != null && Object.hasOwnProperty.call(message, "g"))
                    writer.uint32(/* id 7, wireType 0 =*/56).uint64(message.g);
                if (message.h != null && Object.hasOwnProperty.call(message, "h"))
                    writer.uint32(/* id 8, wireType 0 =*/64).uint32(message.h);
                if (message.i != null && Object.hasOwnProperty.call(message, "i"))
                    $root.com.example.TInfo.encode(message.i, writer.uint32(/* id 9, wireType 2 =*/74).fork()).ldelim();
                if (message.j != null && Object.hasOwnProperty.call(message, "j"))
                    writer.uint32(/* id 10, wireType 0 =*/80).uint64(message.j);
                if (message.k != null && Object.hasOwnProperty.call(message, "k"))
                    $root.com.example.TList.encode(message.k, writer.uint32(/* id 11, wireType 2 =*/90).fork()).ldelim();
                if (message.l != null && Object.hasOwnProperty.call(message, "l"))
                    writer.uint32(/* id 12, wireType 0 =*/96).uint64(message.l);
                if (message.m != null && Object.hasOwnProperty.call(message, "m"))
                    writer.uint32(/* id 13, wireType 0 =*/104).uint32(message.m);
                if (message.n != null && Object.hasOwnProperty.call(message, "n"))
                    writer.uint32(/* id 14, wireType 0 =*/112).uint32(message.n);
                if (message.o != null && Object.hasOwnProperty.call(message, "o"))
                    writer.uint32(/* id 15, wireType 0 =*/120).uint64(message.o);
                return writer;
            };

            /**
             * Encodes the specified Info message, length delimited. Does not implicitly {@link com.example.Info.verify|verify} messages.
             * @function encodeDelimited
             * @memberof com.example.Info
             * @static
             * @param {com.example.IInfo} message Info message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            Info.encodeDelimited = function encodeDelimited(message, writer) {
                return this.encode(message, writer).ldelim();
            };

            /**
             * Decodes an Info message from the specified reader or buffer.
             * @function decode
             * @memberof com.example.Info
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @param {number} [length] Message length if known beforehand
             * @returns {com.example.Info} Info
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            Info.decode = function decode(reader, length, error) {
                if (!(reader instanceof $Reader))
                    reader = $Reader.create(reader);
                let end = length === undefined ? reader.len : reader.pos + length, message = new $root.com.example.Info();
                while (reader.pos < end) {
                    let tag = reader.uint32();
                    if (tag === error)
                        break;
                    switch (tag >>> 3) {
                    case 1: {
                            message.a = reader.uint64();
                            break;
                        }
                    case 2: {
                            message.b = reader.uint64();
                            break;
                        }
                    case 3: {
                            message.c = reader.uint64();
                            break;
                        }
                    case 4: {
                            message.d = reader.uint32();
                            break;
                        }
                    case 5: {
                            message.e = reader.uint32();
                            break;
                        }
                    case 6: {
                            message.f = reader.uint32();
                            break;
                        }
                    case 7: {
                            message.g = reader.uint64();
                            break;
                        }
                    case 8: {
                            message.h = reader.uint32();
                            break;
                        }
                    case 9: {
                            message.i = $root.com.example.TInfo.decode(reader, reader.uint32());
                            break;
                        }
                    case 10: {
                            message.j = reader.uint64();
                            break;
                        }
                    case 11: {
                            message.k = $root.com.example.TList.decode(reader, reader.uint32());
                            break;
                        }
                    case 12: {
                            message.l = reader.uint64();
                            break;
                        }
                    case 13: {
                            message.m = reader.uint32();
                            break;
                        }
                    case 14: {
                            message.n = reader.uint32();
                            break;
                        }
                    case 15: {
                            message.o = reader.uint64();
                            break;
                        }
                    default:
                        reader.skipType(tag & 7);
                        break;
                    }
                }
                return message;
            };

            /**
             * Decodes an Info message from the specified reader or buffer, length delimited.
             * @function decodeDelimited
             * @memberof com.example.Info
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @returns {com.example.Info} Info
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            Info.decodeDelimited = function decodeDelimited(reader) {
                if (!(reader instanceof $Reader))
                    reader = new $Reader(reader);
                return this.decode(reader, reader.uint32());
            };

            /**
             * Verifies an Info message.
             * @function verify
             * @memberof com.example.Info
             * @static
             * @param {Object.<string,*>} message Plain object to verify
             * @returns {string|null} `null` if valid, otherwise the reason why it is not
             */
            Info.verify = function verify(message) {
                if (typeof message !== "object" || message === null)
                    return "object expected";
                if (message.a != null && message.hasOwnProperty("a"))
                    if (!$util.isInteger(message.a) && !(message.a && $util.isInteger(message.a.low) && $util.isInteger(message.a.high)))
                        return "a: integer|Long expected";
                if (message.b != null && message.hasOwnProperty("b"))
                    if (!$util.isInteger(message.b) && !(message.b && $util.isInteger(message.b.low) && $util.isInteger(message.b.high)))
                        return "b: integer|Long expected";
                if (message.c != null && message.hasOwnProperty("c"))
                    if (!$util.isInteger(message.c) && !(message.c && $util.isInteger(message.c.low) && $util.isInteger(message.c.high)))
                        return "c: integer|Long expected";
                if (message.d != null && message.hasOwnProperty("d"))
                    if (!$util.isInteger(message.d))
                        return "d: integer expected";
                if (message.e != null && message.hasOwnProperty("e"))
                    if (!$util.isInteger(message.e))
                        return "e: integer expected";
                if (message.f != null && message.hasOwnProperty("f"))
                    if (!$util.isInteger(message.f))
                        return "f: integer expected";
                if (message.g != null && message.hasOwnProperty("g"))
                    if (!$util.isInteger(message.g) && !(message.g && $util.isInteger(message.g.low) && $util.isInteger(message.g.high)))
                        return "g: integer|Long expected";
                if (message.h != null && message.hasOwnProperty("h"))
                    if (!$util.isInteger(message.h))
                        return "h: integer expected";
                if (message.i != null && message.hasOwnProperty("i")) {
                    let error = $root.com.example.TInfo.verify(message.i);
                    if (error)
                        return "i." + error;
                }
                if (message.j != null && message.hasOwnProperty("j"))
                    if (!$util.isInteger(message.j) && !(message.j && $util.isInteger(message.j.low) && $util.isInteger(message.j.high)))
                        return "j: integer|Long expected";
                if (message.k != null && message.hasOwnProperty("k")) {
                    let error = $root.com.example.TList.verify(message.k);
                    if (error)
                        return "k." + error;
                }
                if (message.l != null && message.hasOwnProperty("l"))
                    if (!$util.isInteger(message.l) && !(message.l && $util.isInteger(message.l.low) && $util.isInteger(message.l.high)))
                        return "l: integer|Long expected";
                if (message.m != null && message.hasOwnProperty("m"))
                    if (!$util.isInteger(message.m))
                        return "m: integer expected";
                if (message.n != null && message.hasOwnProperty("n"))
                    if (!$util.isInteger(message.n))
                        return "n: integer expected";
                if (message.o != null && message.hasOwnProperty("o"))
                    if (!$util.isInteger(message.o) && !(message.o && $util.isInteger(message.o.low) && $util.isInteger(message.o.high)))
                        return "o: integer|Long expected";
                return null;
            };

            /**
             * Creates an Info message from a plain object. Also converts values to their respective internal types.
             * @function fromObject
             * @memberof com.example.Info
             * @static
             * @param {Object.<string,*>} object Plain object
             * @returns {com.example.Info} Info
             */
            Info.fromObject = function fromObject(object) {
                if (object instanceof $root.com.example.Info)
                    return object;
                let message = new $root.com.example.Info();
                if (object.a != null)
                    if ($util.Long)
                        (message.a = $util.Long.fromValue(object.a)).unsigned = true;
                    else if (typeof object.a === "string")
                        message.a = parseInt(object.a, 10);
                    else if (typeof object.a === "number")
                        message.a = object.a;
                    else if (typeof object.a === "object")
                        message.a = new $util.LongBits(object.a.low >>> 0, object.a.high >>> 0).toNumber(true);
                if (object.b != null)
                    if ($util.Long)
                        (message.b = $util.Long.fromValue(object.b)).unsigned = true;
                    else if (typeof object.b === "string")
                        message.b = parseInt(object.b, 10);
                    else if (typeof object.b === "number")
                        message.b = object.b;
                    else if (typeof object.b === "object")
                        message.b = new $util.LongBits(object.b.low >>> 0, object.b.high >>> 0).toNumber(true);
                if (object.c != null)
                    if ($util.Long)
                        (message.c = $util.Long.fromValue(object.c)).unsigned = true;
                    else if (typeof object.c === "string")
                        message.c = parseInt(object.c, 10);
                    else if (typeof object.c === "number")
                        message.c = object.c;
                    else if (typeof object.c === "object")
                        message.c = new $util.LongBits(object.c.low >>> 0, object.c.high >>> 0).toNumber(true);
                if (object.d != null)
                    message.d = object.d >>> 0;
                if (object.e != null)
                    message.e = object.e >>> 0;
                if (object.f != null)
                    message.f = object.f >>> 0;
                if (object.g != null)
                    if ($util.Long)
                        (message.g = $util.Long.fromValue(object.g)).unsigned = true;
                    else if (typeof object.g === "string")
                        message.g = parseInt(object.g, 10);
                    else if (typeof object.g === "number")
                        message.g = object.g;
                    else if (typeof object.g === "object")
                        message.g = new $util.LongBits(object.g.low >>> 0, object.g.high >>> 0).toNumber(true);
                if (object.h != null)
                    message.h = object.h >>> 0;
                if (object.i != null) {
                    if (typeof object.i !== "object")
                        throw TypeError(".com.example.Info.i: object expected");
                    message.i = $root.com.example.TInfo.fromObject(object.i);
                }
                if (object.j != null)
                    if ($util.Long)
                        (message.j = $util.Long.fromValue(object.j)).unsigned = true;
                    else if (typeof object.j === "string")
                        message.j = parseInt(object.j, 10);
                    else if (typeof object.j === "number")
                        message.j = object.j;
                    else if (typeof object.j === "object")
                        message.j = new $util.LongBits(object.j.low >>> 0, object.j.high >>> 0).toNumber(true);
                if (object.k != null) {
                    if (typeof object.k !== "object")
                        throw TypeError(".com.example.Info.k: object expected");
                    message.k = $root.com.example.TList.fromObject(object.k);
                }
                if (object.l != null)
                    if ($util.Long)
                        (message.l = $util.Long.fromValue(object.l)).unsigned = true;
                    else if (typeof object.l === "string")
                        message.l = parseInt(object.l, 10);
                    else if (typeof object.l === "number")
                        message.l = object.l;
                    else if (typeof object.l === "object")
                        message.l = new $util.LongBits(object.l.low >>> 0, object.l.high >>> 0).toNumber(true);
                if (object.m != null)
                    message.m = object.m >>> 0;
                if (object.n != null)
                    message.n = object.n >>> 0;
                if (object.o != null)
                    if ($util.Long)
                        (message.o = $util.Long.fromValue(object.o)).unsigned = true;
                    else if (typeof object.o === "string")
                        message.o = parseInt(object.o, 10);
                    else if (typeof object.o === "number")
                        message.o = object.o;
                    else if (typeof object.o === "object")
                        message.o = new $util.LongBits(object.o.low >>> 0, object.o.high >>> 0).toNumber(true);
                return message;
            };

            /**
             * Creates a plain object from an Info message. Also converts values to other types if specified.
             * @function toObject
             * @memberof com.example.Info
             * @static
             * @param {com.example.Info} message Info
             * @param {$protobuf.IConversionOptions} [options] Conversion options
             * @returns {Object.<string,*>} Plain object
             */
            Info.toObject = function toObject(message, options) {
                if (!options)
                    options = {};
                let object = {};
                if (options.defaults) {
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.a = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.a = options.longs === String ? "0" : 0;
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.b = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.b = options.longs === String ? "0" : 0;
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.c = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.c = options.longs === String ? "0" : 0;
                    object.d = 0;
                    object.e = 0;
                    object.f = 0;
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.g = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.g = options.longs === String ? "0" : 0;
                    object.h = 0;
                    object.i = null;
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.j = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.j = options.longs === String ? "0" : 0;
                    object.k = null;
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.l = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.l = options.longs === String ? "0" : 0;
                    object.m = 0;
                    object.n = 0;
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.o = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.o = options.longs === String ? "0" : 0;
                }
                if (message.a != null && message.hasOwnProperty("a"))
                    if (typeof message.a === "number")
                        object.a = options.longs === String ? String(message.a) : message.a;
                    else
                        object.a = options.longs === String ? $util.Long.prototype.toString.call(message.a) : options.longs === Number ? new $util.LongBits(message.a.low >>> 0, message.a.high >>> 0).toNumber(true) : message.a;
                if (message.b != null && message.hasOwnProperty("b"))
                    if (typeof message.b === "number")
                        object.b = options.longs === String ? String(message.b) : message.b;
                    else
                        object.b = options.longs === String ? $util.Long.prototype.toString.call(message.b) : options.longs === Number ? new $util.LongBits(message.b.low >>> 0, message.b.high >>> 0).toNumber(true) : message.b;
                if (message.c != null && message.hasOwnProperty("c"))
                    if (typeof message.c === "number")
                        object.c = options.longs === String ? String(message.c) : message.c;
                    else
                        object.c = options.longs === String ? $util.Long.prototype.toString.call(message.c) : options.longs === Number ? new $util.LongBits(message.c.low >>> 0, message.c.high >>> 0).toNumber(true) : message.c;
                if (message.d != null && message.hasOwnProperty("d"))
                    object.d = message.d;
                if (message.e != null && message.hasOwnProperty("e"))
                    object.e = message.e;
                if (message.f != null && message.hasOwnProperty("f"))
                    object.f = message.f;
                if (message.g != null && message.hasOwnProperty("g"))
                    if (typeof message.g === "number")
                        object.g = options.longs === String ? String(message.g) : message.g;
                    else
                        object.g = options.longs === String ? $util.Long.prototype.toString.call(message.g) : options.longs === Number ? new $util.LongBits(message.g.low >>> 0, message.g.high >>> 0).toNumber(true) : message.g;
                if (message.h != null && message.hasOwnProperty("h"))
                    object.h = message.h;
                if (message.i != null && message.hasOwnProperty("i"))
                    object.i = $root.com.example.TInfo.toObject(message.i, options);
                if (message.j != null && message.hasOwnProperty("j"))
                    if (typeof message.j === "number")
                        object.j = options.longs === String ? String(message.j) : message.j;
                    else
                        object.j = options.longs === String ? $util.Long.prototype.toString.call(message.j) : options.longs === Number ? new $util.LongBits(message.j.low >>> 0, message.j.high >>> 0).toNumber(true) : message.j;
                if (message.k != null && message.hasOwnProperty("k"))
                    object.k = $root.com.example.TList.toObject(message.k, options);
                if (message.l != null && message.hasOwnProperty("l"))
                    if (typeof message.l === "number")
                        object.l = options.longs === String ? String(message.l) : message.l;
                    else
                        object.l = options.longs === String ? $util.Long.prototype.toString.call(message.l) : options.longs === Number ? new $util.LongBits(message.l.low >>> 0, message.l.high >>> 0).toNumber(true) : message.l;
                if (message.m != null && message.hasOwnProperty("m"))
                    object.m = message.m;
                if (message.n != null && message.hasOwnProperty("n"))
                    object.n = message.n;
                if (message.o != null && message.hasOwnProperty("o"))
                    if (typeof message.o === "number")
                        object.o = options.longs === String ? String(message.o) : message.o;
                    else
                        object.o = options.longs === String ? $util.Long.prototype.toString.call(message.o) : options.longs === Number ? new $util.LongBits(message.o.low >>> 0, message.o.high >>> 0).toNumber(true) : message.o;
                return object;
            };

            /**
             * Converts this Info to JSON.
             * @function toJSON
             * @memberof com.example.Info
             * @instance
             * @returns {Object.<string,*>} JSON object
             */
            Info.prototype.toJSON = function toJSON() {
                return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
            };

            /**
             * Gets the default type url for Info
             * @function getTypeUrl
             * @memberof com.example.Info
             * @static
             * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns {string} The default type url
             */
            Info.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
                if (typeUrlPrefix === undefined) {
                    typeUrlPrefix = "type.googleapis.com";
                }
                return typeUrlPrefix + "/com.example.Info";
            };

            return Info;
        })();

        example.TList = (function() {

            /**
             * Properties of a TList.
             * @memberof com.example
             * @interface ITList
             * @property {Array.<com.example.ITInfo>|null} [items] TList items
             */

            /**
             * Constructs a new TList.
             * @memberof com.example
             * @classdesc Represents a TList.
             * @implements ITList
             * @constructor
             * @param {com.example.ITList=} [properties] Properties to set
             */
            function TList(properties) {
                this.items = [];
                if (properties)
                    for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                        if (properties[keys[i]] != null)
                            this[keys[i]] = properties[keys[i]];
            }

            /**
             * TList items.
             * @member {Array.<com.example.ITInfo>} items
             * @memberof com.example.TList
             * @instance
             */
            TList.prototype.items = $util.emptyArray;

            /**
             * Creates a new TList instance using the specified properties.
             * @function create
             * @memberof com.example.TList
             * @static
             * @param {com.example.ITList=} [properties] Properties to set
             * @returns {com.example.TList} TList instance
             */
            TList.create = function create(properties) {
                return new TList(properties);
            };

            /**
             * Encodes the specified TList message. Does not implicitly {@link com.example.TList.verify|verify} messages.
             * @function encode
             * @memberof com.example.TList
             * @static
             * @param {com.example.ITList} message TList message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            TList.encode = function encode(message, writer) {
                if (!writer)
                    writer = $Writer.create();
                if (message.items != null && message.items.length)
                    for (let i = 0; i < message.items.length; ++i)
                        $root.com.example.TInfo.encode(message.items[i], writer.uint32(/* id 1, wireType 2 =*/10).fork()).ldelim();
                return writer;
            };

            /**
             * Encodes the specified TList message, length delimited. Does not implicitly {@link com.example.TList.verify|verify} messages.
             * @function encodeDelimited
             * @memberof com.example.TList
             * @static
             * @param {com.example.ITList} message TList message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            TList.encodeDelimited = function encodeDelimited(message, writer) {
                return this.encode(message, writer).ldelim();
            };

            /**
             * Decodes a TList message from the specified reader or buffer.
             * @function decode
             * @memberof com.example.TList
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @param {number} [length] Message length if known beforehand
             * @returns {com.example.TList} TList
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            TList.decode = function decode(reader, length, error) {
                if (!(reader instanceof $Reader))
                    reader = $Reader.create(reader);
                let end = length === undefined ? reader.len : reader.pos + length, message = new $root.com.example.TList();
                while (reader.pos < end) {
                    let tag = reader.uint32();
                    if (tag === error)
                        break;
                    switch (tag >>> 3) {
                    case 1: {
                            if (!(message.items && message.items.length))
                                message.items = [];
                            message.items.push($root.com.example.TInfo.decode(reader, reader.uint32()));
                            break;
                        }
                    default:
                        reader.skipType(tag & 7);
                        break;
                    }
                }
                return message;
            };

            /**
             * Decodes a TList message from the specified reader or buffer, length delimited.
             * @function decodeDelimited
             * @memberof com.example.TList
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @returns {com.example.TList} TList
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            TList.decodeDelimited = function decodeDelimited(reader) {
                if (!(reader instanceof $Reader))
                    reader = new $Reader(reader);
                return this.decode(reader, reader.uint32());
            };

            /**
             * Verifies a TList message.
             * @function verify
             * @memberof com.example.TList
             * @static
             * @param {Object.<string,*>} message Plain object to verify
             * @returns {string|null} `null` if valid, otherwise the reason why it is not
             */
            TList.verify = function verify(message) {
                if (typeof message !== "object" || message === null)
                    return "object expected";
                if (message.items != null && message.hasOwnProperty("items")) {
                    if (!Array.isArray(message.items))
                        return "items: array expected";
                    for (let i = 0; i < message.items.length; ++i) {
                        let error = $root.com.example.TInfo.verify(message.items[i]);
                        if (error)
                            return "items." + error;
                    }
                }
                return null;
            };

            /**
             * Creates a TList message from a plain object. Also converts values to their respective internal types.
             * @function fromObject
             * @memberof com.example.TList
             * @static
             * @param {Object.<string,*>} object Plain object
             * @returns {com.example.TList} TList
             */
            TList.fromObject = function fromObject(object) {
                if (object instanceof $root.com.example.TList)
                    return object;
                let message = new $root.com.example.TList();
                if (object.items) {
                    if (!Array.isArray(object.items))
                        throw TypeError(".com.example.TList.items: array expected");
                    message.items = [];
                    for (let i = 0; i < object.items.length; ++i) {
                        if (typeof object.items[i] !== "object")
                            throw TypeError(".com.example.TList.items: object expected");
                        message.items[i] = $root.com.example.TInfo.fromObject(object.items[i]);
                    }
                }
                return message;
            };

            /**
             * Creates a plain object from a TList message. Also converts values to other types if specified.
             * @function toObject
             * @memberof com.example.TList
             * @static
             * @param {com.example.TList} message TList
             * @param {$protobuf.IConversionOptions} [options] Conversion options
             * @returns {Object.<string,*>} Plain object
             */
            TList.toObject = function toObject(message, options) {
                if (!options)
                    options = {};
                let object = {};
                if (options.arrays || options.defaults)
                    object.items = [];
                if (message.items && message.items.length) {
                    object.items = [];
                    for (let j = 0; j < message.items.length; ++j)
                        object.items[j] = $root.com.example.TInfo.toObject(message.items[j], options);
                }
                return object;
            };

            /**
             * Converts this TList to JSON.
             * @function toJSON
             * @memberof com.example.TList
             * @instance
             * @returns {Object.<string,*>} JSON object
             */
            TList.prototype.toJSON = function toJSON() {
                return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
            };

            /**
             * Gets the default type url for TList
             * @function getTypeUrl
             * @memberof com.example.TList
             * @static
             * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns {string} The default type url
             */
            TList.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
                if (typeUrlPrefix === undefined) {
                    typeUrlPrefix = "type.googleapis.com";
                }
                return typeUrlPrefix + "/com.example.TList";
            };

            return TList;
        })();

        example.TInfo = (function() {

            /**
             * Properties of a TInfo.
             * @memberof com.example
             * @interface ITInfo
             * @property {number|null} [a] TInfo a
             * @property {Uint8Array|null} [b] TInfo b
             * @property {Uint8Array|null} [c] TInfo c
             * @property {Array.<Uint8Array>|null} [d] TInfo d
             * @property {Uint8Array|null} [e] TInfo e
             * @property {number|Long|null} [f] TInfo f
             * @property {number|null} [g] TInfo g
             * @property {Uint8Array|null} [h] TInfo h
             * @property {Uint8Array|null} [i] TInfo i
             * @property {Array.<com.example.ILId>|null} [j] TInfo j
             * @property {number|null} [k] TInfo k
             * @property {boolean|null} [l] TInfo l
             * @property {com.example.ITStatus|null} [m] TInfo m
             * @property {com.example.ISInfo|null} [n] TInfo n
             * @property {com.example.IFSource|null} [o] TInfo o
             */

            /**
             * Constructs a new TInfo.
             * @memberof com.example
             * @classdesc Represents a TInfo.
             * @implements ITInfo
             * @constructor
             * @param {com.example.ITInfo=} [properties] Properties to set
             */
            function TInfo(properties) {
                this.d = [];
                this.j = [];
                if (properties)
                    for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                        if (properties[keys[i]] != null)
                            this[keys[i]] = properties[keys[i]];
            }

            /**
             * TInfo a.
             * @member {number} a
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.a = 0;

            /**
             * TInfo b.
             * @member {Uint8Array} b
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.b = $util.newBuffer([]);

            /**
             * TInfo c.
             * @member {Uint8Array} c
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.c = $util.newBuffer([]);

            /**
             * TInfo d.
             * @member {Array.<Uint8Array>} d
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.d = $util.emptyArray;

            /**
             * TInfo e.
             * @member {Uint8Array} e
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.e = $util.newBuffer([]);

            /**
             * TInfo f.
             * @member {number|Long} f
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.f = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * TInfo g.
             * @member {number} g
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.g = 0;

            /**
             * TInfo h.
             * @member {Uint8Array} h
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.h = $util.newBuffer([]);

            /**
             * TInfo i.
             * @member {Uint8Array} i
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.i = $util.newBuffer([]);

            /**
             * TInfo j.
             * @member {Array.<com.example.ILId>} j
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.j = $util.emptyArray;

            /**
             * TInfo k.
             * @member {number} k
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.k = 0;

            /**
             * TInfo l.
             * @member {boolean} l
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.l = false;

            /**
             * TInfo m.
             * @member {com.example.ITStatus|null|undefined} m
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.m = null;

            /**
             * TInfo n.
             * @member {com.example.ISInfo|null|undefined} n
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.n = null;

            /**
             * TInfo o.
             * @member {com.example.IFSource|null|undefined} o
             * @memberof com.example.TInfo
             * @instance
             */
            TInfo.prototype.o = null;

            /**
             * Creates a new TInfo instance using the specified properties.
             * @function create
             * @memberof com.example.TInfo
             * @static
             * @param {com.example.ITInfo=} [properties] Properties to set
             * @returns {com.example.TInfo} TInfo instance
             */
            TInfo.create = function create(properties) {
                return new TInfo(properties);
            };

            /**
             * Encodes the specified TInfo message. Does not implicitly {@link com.example.TInfo.verify|verify} messages.
             * @function encode
             * @memberof com.example.TInfo
             * @static
             * @param {com.example.ITInfo} message TInfo message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            TInfo.encode = function encode(message, writer) {
                if (!writer)
                    writer = $Writer.create();
                if (message.a != null && Object.hasOwnProperty.call(message, "a"))
                    writer.uint32(/* id 1, wireType 0 =*/8).uint32(message.a);
                if (message.b != null && Object.hasOwnProperty.call(message, "b"))
                    writer.uint32(/* id 2, wireType 2 =*/18).bytes(message.b);
                if (message.c != null && Object.hasOwnProperty.call(message, "c"))
                    writer.uint32(/* id 3, wireType 2 =*/26).bytes(message.c);
                if (message.d != null && message.d.length)
                    for (let i = 0; i < message.d.length; ++i)
                        writer.uint32(/* id 4, wireType 2 =*/34).bytes(message.d[i]);
                if (message.e != null && Object.hasOwnProperty.call(message, "e"))
                    writer.uint32(/* id 5, wireType 2 =*/42).bytes(message.e);
                if (message.f != null && Object.hasOwnProperty.call(message, "f"))
                    writer.uint32(/* id 6, wireType 0 =*/48).uint64(message.f);
                if (message.g != null && Object.hasOwnProperty.call(message, "g"))
                    writer.uint32(/* id 7, wireType 0 =*/56).uint32(message.g);
                if (message.h != null && Object.hasOwnProperty.call(message, "h"))
                    writer.uint32(/* id 8, wireType 2 =*/66).bytes(message.h);
                if (message.i != null && Object.hasOwnProperty.call(message, "i"))
                    writer.uint32(/* id 9, wireType 2 =*/74).bytes(message.i);
                if (message.j != null && message.j.length)
                    for (let i = 0; i < message.j.length; ++i)
                        $root.com.example.LId.encode(message.j[i], writer.uint32(/* id 10, wireType 2 =*/82).fork()).ldelim();
                if (message.k != null && Object.hasOwnProperty.call(message, "k"))
                    writer.uint32(/* id 11, wireType 0 =*/88).uint32(message.k);
                if (message.l != null && Object.hasOwnProperty.call(message, "l"))
                    writer.uint32(/* id 12, wireType 0 =*/96).bool(message.l);
                if (message.m != null && Object.hasOwnProperty.call(message, "m"))
                    $root.com.example.TStatus.encode(message.m, writer.uint32(/* id 13, wireType 2 =*/106).fork()).ldelim();
                if (message.n != null && Object.hasOwnProperty.call(message, "n"))
                    $root.com.example.SInfo.encode(message.n, writer.uint32(/* id 14, wireType 2 =*/114).fork()).ldelim();
                if (message.o != null && Object.hasOwnProperty.call(message, "o"))
                    $root.com.example.FSource.encode(message.o, writer.uint32(/* id 15, wireType 2 =*/122).fork()).ldelim();
                return writer;
            };

            /**
             * Encodes the specified TInfo message, length delimited. Does not implicitly {@link com.example.TInfo.verify|verify} messages.
             * @function encodeDelimited
             * @memberof com.example.TInfo
             * @static
             * @param {com.example.ITInfo} message TInfo message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            TInfo.encodeDelimited = function encodeDelimited(message, writer) {
                return this.encode(message, writer).ldelim();
            };

            /**
             * Decodes a TInfo message from the specified reader or buffer.
             * @function decode
             * @memberof com.example.TInfo
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @param {number} [length] Message length if known beforehand
             * @returns {com.example.TInfo} TInfo
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            TInfo.decode = function decode(reader, length, error) {
                if (!(reader instanceof $Reader))
                    reader = $Reader.create(reader);
                let end = length === undefined ? reader.len : reader.pos + length, message = new $root.com.example.TInfo();
                while (reader.pos < end) {
                    let tag = reader.uint32();
                    if (tag === error)
                        break;
                    switch (tag >>> 3) {
                    case 1: {
                            message.a = reader.uint32();
                            break;
                        }
                    case 2: {
                            message.b = reader.bytes();
                            break;
                        }
                    case 3: {
                            message.c = reader.bytes();
                            break;
                        }
                    case 4: {
                            if (!(message.d && message.d.length))
                                message.d = [];
                            message.d.push(reader.bytes());
                            break;
                        }
                    case 5: {
                            message.e = reader.bytes();
                            break;
                        }
                    case 6: {
                            message.f = reader.uint64();
                            break;
                        }
                    case 7: {
                            message.g = reader.uint32();
                            break;
                        }
                    case 8: {
                            message.h = reader.bytes();
                            break;
                        }
                    case 9: {
                            message.i = reader.bytes();
                            break;
                        }
                    case 10: {
                            if (!(message.j && message.j.length))
                                message.j = [];
                            message.j.push($root.com.example.LId.decode(reader, reader.uint32()));
                            break;
                        }
                    case 11: {
                            message.k = reader.uint32();
                            break;
                        }
                    case 12: {
                            message.l = reader.bool();
                            break;
                        }
                    case 13: {
                            message.m = $root.com.example.TStatus.decode(reader, reader.uint32());
                            break;
                        }
                    case 14: {
                            message.n = $root.com.example.SInfo.decode(reader, reader.uint32());
                            break;
                        }
                    case 15: {
                            message.o = $root.com.example.FSource.decode(reader, reader.uint32());
                            break;
                        }
                    default:
                        reader.skipType(tag & 7);
                        break;
                    }
                }
                return message;
            };

            /**
             * Decodes a TInfo message from the specified reader or buffer, length delimited.
             * @function decodeDelimited
             * @memberof com.example.TInfo
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @returns {com.example.TInfo} TInfo
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            TInfo.decodeDelimited = function decodeDelimited(reader) {
                if (!(reader instanceof $Reader))
                    reader = new $Reader(reader);
                return this.decode(reader, reader.uint32());
            };

            /**
             * Verifies a TInfo message.
             * @function verify
             * @memberof com.example.TInfo
             * @static
             * @param {Object.<string,*>} message Plain object to verify
             * @returns {string|null} `null` if valid, otherwise the reason why it is not
             */
            TInfo.verify = function verify(message) {
                if (typeof message !== "object" || message === null)
                    return "object expected";
                if (message.a != null && message.hasOwnProperty("a"))
                    if (!$util.isInteger(message.a))
                        return "a: integer expected";
                if (message.b != null && message.hasOwnProperty("b"))
                    if (!(message.b && typeof message.b.length === "number" || $util.isString(message.b)))
                        return "b: buffer expected";
                if (message.c != null && message.hasOwnProperty("c"))
                    if (!(message.c && typeof message.c.length === "number" || $util.isString(message.c)))
                        return "c: buffer expected";
                if (message.d != null && message.hasOwnProperty("d")) {
                    if (!Array.isArray(message.d))
                        return "d: array expected";
                    for (let i = 0; i < message.d.length; ++i)
                        if (!(message.d[i] && typeof message.d[i].length === "number" || $util.isString(message.d[i])))
                            return "d: buffer[] expected";
                }
                if (message.e != null && message.hasOwnProperty("e"))
                    if (!(message.e && typeof message.e.length === "number" || $util.isString(message.e)))
                        return "e: buffer expected";
                if (message.f != null && message.hasOwnProperty("f"))
                    if (!$util.isInteger(message.f) && !(message.f && $util.isInteger(message.f.low) && $util.isInteger(message.f.high)))
                        return "f: integer|Long expected";
                if (message.g != null && message.hasOwnProperty("g"))
                    if (!$util.isInteger(message.g))
                        return "g: integer expected";
                if (message.h != null && message.hasOwnProperty("h"))
                    if (!(message.h && typeof message.h.length === "number" || $util.isString(message.h)))
                        return "h: buffer expected";
                if (message.i != null && message.hasOwnProperty("i"))
                    if (!(message.i && typeof message.i.length === "number" || $util.isString(message.i)))
                        return "i: buffer expected";
                if (message.j != null && message.hasOwnProperty("j")) {
                    if (!Array.isArray(message.j))
                        return "j: array expected";
                    for (let i = 0; i < message.j.length; ++i) {
                        let error = $root.com.example.LId.verify(message.j[i]);
                        if (error)
                            return "j." + error;
                    }
                }
                if (message.k != null && message.hasOwnProperty("k"))
                    if (!$util.isInteger(message.k))
                        return "k: integer expected";
                if (message.l != null && message.hasOwnProperty("l"))
                    if (typeof message.l !== "boolean")
                        return "l: boolean expected";
                if (message.m != null && message.hasOwnProperty("m")) {
                    let error = $root.com.example.TStatus.verify(message.m);
                    if (error)
                        return "m." + error;
                }
                if (message.n != null && message.hasOwnProperty("n")) {
                    let error = $root.com.example.SInfo.verify(message.n);
                    if (error)
                        return "n." + error;
                }
                if (message.o != null && message.hasOwnProperty("o")) {
                    let error = $root.com.example.FSource.verify(message.o);
                    if (error)
                        return "o." + error;
                }
                return null;
            };

            /**
             * Creates a TInfo message from a plain object. Also converts values to their respective internal types.
             * @function fromObject
             * @memberof com.example.TInfo
             * @static
             * @param {Object.<string,*>} object Plain object
             * @returns {com.example.TInfo} TInfo
             */
            TInfo.fromObject = function fromObject(object) {
                if (object instanceof $root.com.example.TInfo)
                    return object;
                let message = new $root.com.example.TInfo();
                if (object.a != null)
                    message.a = object.a >>> 0;
                if (object.b != null)
                    if (typeof object.b === "string")
                        $util.base64.decode(object.b, message.b = $util.newBuffer($util.base64.length(object.b)), 0);
                    else if (object.b.length >= 0)
                        message.b = object.b;
                if (object.c != null)
                    if (typeof object.c === "string")
                        $util.base64.decode(object.c, message.c = $util.newBuffer($util.base64.length(object.c)), 0);
                    else if (object.c.length >= 0)
                        message.c = object.c;
                if (object.d) {
                    if (!Array.isArray(object.d))
                        throw TypeError(".com.example.TInfo.d: array expected");
                    message.d = [];
                    for (let i = 0; i < object.d.length; ++i)
                        if (typeof object.d[i] === "string")
                            $util.base64.decode(object.d[i], message.d[i] = $util.newBuffer($util.base64.length(object.d[i])), 0);
                        else if (object.d[i].length >= 0)
                            message.d[i] = object.d[i];
                }
                if (object.e != null)
                    if (typeof object.e === "string")
                        $util.base64.decode(object.e, message.e = $util.newBuffer($util.base64.length(object.e)), 0);
                    else if (object.e.length >= 0)
                        message.e = object.e;
                if (object.f != null)
                    if ($util.Long)
                        (message.f = $util.Long.fromValue(object.f)).unsigned = true;
                    else if (typeof object.f === "string")
                        message.f = parseInt(object.f, 10);
                    else if (typeof object.f === "number")
                        message.f = object.f;
                    else if (typeof object.f === "object")
                        message.f = new $util.LongBits(object.f.low >>> 0, object.f.high >>> 0).toNumber(true);
                if (object.g != null)
                    message.g = object.g >>> 0;
                if (object.h != null)
                    if (typeof object.h === "string")
                        $util.base64.decode(object.h, message.h = $util.newBuffer($util.base64.length(object.h)), 0);
                    else if (object.h.length >= 0)
                        message.h = object.h;
                if (object.i != null)
                    if (typeof object.i === "string")
                        $util.base64.decode(object.i, message.i = $util.newBuffer($util.base64.length(object.i)), 0);
                    else if (object.i.length >= 0)
                        message.i = object.i;
                if (object.j) {
                    if (!Array.isArray(object.j))
                        throw TypeError(".com.example.TInfo.j: array expected");
                    message.j = [];
                    for (let i = 0; i < object.j.length; ++i) {
                        if (typeof object.j[i] !== "object")
                            throw TypeError(".com.example.TInfo.j: object expected");
                        message.j[i] = $root.com.example.LId.fromObject(object.j[i]);
                    }
                }
                if (object.k != null)
                    message.k = object.k >>> 0;
                if (object.l != null)
                    message.l = Boolean(object.l);
                if (object.m != null) {
                    if (typeof object.m !== "object")
                        throw TypeError(".com.example.TInfo.m: object expected");
                    message.m = $root.com.example.TStatus.fromObject(object.m);
                }
                if (object.n != null) {
                    if (typeof object.n !== "object")
                        throw TypeError(".com.example.TInfo.n: object expected");
                    message.n = $root.com.example.SInfo.fromObject(object.n);
                }
                if (object.o != null) {
                    if (typeof object.o !== "object")
                        throw TypeError(".com.example.TInfo.o: object expected");
                    message.o = $root.com.example.FSource.fromObject(object.o);
                }
                return message;
            };

            /**
             * Creates a plain object from a TInfo message. Also converts values to other types if specified.
             * @function toObject
             * @memberof com.example.TInfo
             * @static
             * @param {com.example.TInfo} message TInfo
             * @param {$protobuf.IConversionOptions} [options] Conversion options
             * @returns {Object.<string,*>} Plain object
             */
            TInfo.toObject = function toObject(message, options) {
                if (!options)
                    options = {};
                let object = {};
                if (options.arrays || options.defaults) {
                    object.d = [];
                    object.j = [];
                }
                if (options.defaults) {
                    object.a = 0;
                    if (options.bytes === String)
                        object.b = "";
                    else {
                        object.b = [];
                        if (options.bytes !== Array)
                            object.b = $util.newBuffer(object.b);
                    }
                    if (options.bytes === String)
                        object.c = "";
                    else {
                        object.c = [];
                        if (options.bytes !== Array)
                            object.c = $util.newBuffer(object.c);
                    }
                    if (options.bytes === String)
                        object.e = "";
                    else {
                        object.e = [];
                        if (options.bytes !== Array)
                            object.e = $util.newBuffer(object.e);
                    }
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.f = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.f = options.longs === String ? "0" : 0;
                    object.g = 0;
                    if (options.bytes === String)
                        object.h = "";
                    else {
                        object.h = [];
                        if (options.bytes !== Array)
                            object.h = $util.newBuffer(object.h);
                    }
                    if (options.bytes === String)
                        object.i = "";
                    else {
                        object.i = [];
                        if (options.bytes !== Array)
                            object.i = $util.newBuffer(object.i);
                    }
                    object.k = 0;
                    object.l = false;
                    object.m = null;
                    object.n = null;
                    object.o = null;
                }
                if (message.a != null && message.hasOwnProperty("a"))
                    object.a = message.a;
                if (message.b != null && message.hasOwnProperty("b"))
                    object.b = options.bytes === String ? $util.base64.encode(message.b, 0, message.b.length) : options.bytes === Array ? Array.prototype.slice.call(message.b) : message.b;
                if (message.c != null && message.hasOwnProperty("c"))
                    object.c = options.bytes === String ? $util.base64.encode(message.c, 0, message.c.length) : options.bytes === Array ? Array.prototype.slice.call(message.c) : message.c;
                if (message.d && message.d.length) {
                    object.d = [];
                    for (let j = 0; j < message.d.length; ++j)
                        object.d[j] = options.bytes === String ? $util.base64.encode(message.d[j], 0, message.d[j].length) : options.bytes === Array ? Array.prototype.slice.call(message.d[j]) : message.d[j];
                }
                if (message.e != null && message.hasOwnProperty("e"))
                    object.e = options.bytes === String ? $util.base64.encode(message.e, 0, message.e.length) : options.bytes === Array ? Array.prototype.slice.call(message.e) : message.e;
                if (message.f != null && message.hasOwnProperty("f"))
                    if (typeof message.f === "number")
                        object.f = options.longs === String ? String(message.f) : message.f;
                    else
                        object.f = options.longs === String ? $util.Long.prototype.toString.call(message.f) : options.longs === Number ? new $util.LongBits(message.f.low >>> 0, message.f.high >>> 0).toNumber(true) : message.f;
                if (message.g != null && message.hasOwnProperty("g"))
                    object.g = message.g;
                if (message.h != null && message.hasOwnProperty("h"))
                    object.h = options.bytes === String ? $util.base64.encode(message.h, 0, message.h.length) : options.bytes === Array ? Array.prototype.slice.call(message.h) : message.h;
                if (message.i != null && message.hasOwnProperty("i"))
                    object.i = options.bytes === String ? $util.base64.encode(message.i, 0, message.i.length) : options.bytes === Array ? Array.prototype.slice.call(message.i) : message.i;
                if (message.j && message.j.length) {
                    object.j = [];
                    for (let j = 0; j < message.j.length; ++j)
                        object.j[j] = $root.com.example.LId.toObject(message.j[j], options);
                }
                if (message.k != null && message.hasOwnProperty("k"))
                    object.k = message.k;
                if (message.l != null && message.hasOwnProperty("l"))
                    object.l = message.l;
                if (message.m != null && message.hasOwnProperty("m"))
                    object.m = $root.com.example.TStatus.toObject(message.m, options);
                if (message.n != null && message.hasOwnProperty("n"))
                    object.n = $root.com.example.SInfo.toObject(message.n, options);
                if (message.o != null && message.hasOwnProperty("o"))
                    object.o = $root.com.example.FSource.toObject(message.o, options);
                return object;
            };

            /**
             * Converts this TInfo to JSON.
             * @function toJSON
             * @memberof com.example.TInfo
             * @instance
             * @returns {Object.<string,*>} JSON object
             */
            TInfo.prototype.toJSON = function toJSON() {
                return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
            };

            /**
             * Gets the default type url for TInfo
             * @function getTypeUrl
             * @memberof com.example.TInfo
             * @static
             * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns {string} The default type url
             */
            TInfo.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
                if (typeUrlPrefix === undefined) {
                    typeUrlPrefix = "type.googleapis.com";
                }
                return typeUrlPrefix + "/com.example.TInfo";
            };

            return TInfo;
        })();

        example.LId = (function() {

            /**
             * Properties of a LId.
             * @memberof com.example
             * @interface ILId
             * @property {number|Long|null} [a] LId a
             * @property {number|Long|null} [b] LId b
             * @property {number|Long|null} [c] LId c
             * @property {number|null} [d] LId d
             * @property {number|Long|null} [e] LId e
             */

            /**
             * Constructs a new LId.
             * @memberof com.example
             * @classdesc Represents a LId.
             * @implements ILId
             * @constructor
             * @param {com.example.ILId=} [properties] Properties to set
             */
            function LId(properties) {
                if (properties)
                    for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                        if (properties[keys[i]] != null)
                            this[keys[i]] = properties[keys[i]];
            }

            /**
             * LId a.
             * @member {number|Long} a
             * @memberof com.example.LId
             * @instance
             */
            LId.prototype.a = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * LId b.
             * @member {number|Long} b
             * @memberof com.example.LId
             * @instance
             */
            LId.prototype.b = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * LId c.
             * @member {number|Long} c
             * @memberof com.example.LId
             * @instance
             */
            LId.prototype.c = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * LId d.
             * @member {number} d
             * @memberof com.example.LId
             * @instance
             */
            LId.prototype.d = 0;

            /**
             * LId e.
             * @member {number|Long} e
             * @memberof com.example.LId
             * @instance
             */
            LId.prototype.e = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * Creates a new LId instance using the specified properties.
             * @function create
             * @memberof com.example.LId
             * @static
             * @param {com.example.ILId=} [properties] Properties to set
             * @returns {com.example.LId} LId instance
             */
            LId.create = function create(properties) {
                return new LId(properties);
            };

            /**
             * Encodes the specified LId message. Does not implicitly {@link com.example.LId.verify|verify} messages.
             * @function encode
             * @memberof com.example.LId
             * @static
             * @param {com.example.ILId} message LId message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            LId.encode = function encode(message, writer) {
                if (!writer)
                    writer = $Writer.create();
                if (message.a != null && Object.hasOwnProperty.call(message, "a"))
                    writer.uint32(/* id 1, wireType 0 =*/8).uint64(message.a);
                if (message.b != null && Object.hasOwnProperty.call(message, "b"))
                    writer.uint32(/* id 2, wireType 0 =*/16).uint64(message.b);
                if (message.c != null && Object.hasOwnProperty.call(message, "c"))
                    writer.uint32(/* id 3, wireType 0 =*/24).uint64(message.c);
                if (message.d != null && Object.hasOwnProperty.call(message, "d"))
                    writer.uint32(/* id 4, wireType 0 =*/32).uint32(message.d);
                if (message.e != null && Object.hasOwnProperty.call(message, "e"))
                    writer.uint32(/* id 5, wireType 0 =*/40).uint64(message.e);
                return writer;
            };

            /**
             * Encodes the specified LId message, length delimited. Does not implicitly {@link com.example.LId.verify|verify} messages.
             * @function encodeDelimited
             * @memberof com.example.LId
             * @static
             * @param {com.example.ILId} message LId message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            LId.encodeDelimited = function encodeDelimited(message, writer) {
                return this.encode(message, writer).ldelim();
            };

            /**
             * Decodes a LId message from the specified reader or buffer.
             * @function decode
             * @memberof com.example.LId
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @param {number} [length] Message length if known beforehand
             * @returns {com.example.LId} LId
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            LId.decode = function decode(reader, length, error) {
                if (!(reader instanceof $Reader))
                    reader = $Reader.create(reader);
                let end = length === undefined ? reader.len : reader.pos + length, message = new $root.com.example.LId();
                while (reader.pos < end) {
                    let tag = reader.uint32();
                    if (tag === error)
                        break;
                    switch (tag >>> 3) {
                    case 1: {
                            message.a = reader.uint64();
                            break;
                        }
                    case 2: {
                            message.b = reader.uint64();
                            break;
                        }
                    case 3: {
                            message.c = reader.uint64();
                            break;
                        }
                    case 4: {
                            message.d = reader.uint32();
                            break;
                        }
                    case 5: {
                            message.e = reader.uint64();
                            break;
                        }
                    default:
                        reader.skipType(tag & 7);
                        break;
                    }
                }
                return message;
            };

            /**
             * Decodes a LId message from the specified reader or buffer, length delimited.
             * @function decodeDelimited
             * @memberof com.example.LId
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @returns {com.example.LId} LId
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            LId.decodeDelimited = function decodeDelimited(reader) {
                if (!(reader instanceof $Reader))
                    reader = new $Reader(reader);
                return this.decode(reader, reader.uint32());
            };

            /**
             * Verifies a LId message.
             * @function verify
             * @memberof com.example.LId
             * @static
             * @param {Object.<string,*>} message Plain object to verify
             * @returns {string|null} `null` if valid, otherwise the reason why it is not
             */
            LId.verify = function verify(message) {
                if (typeof message !== "object" || message === null)
                    return "object expected";
                if (message.a != null && message.hasOwnProperty("a"))
                    if (!$util.isInteger(message.a) && !(message.a && $util.isInteger(message.a.low) && $util.isInteger(message.a.high)))
                        return "a: integer|Long expected";
                if (message.b != null && message.hasOwnProperty("b"))
                    if (!$util.isInteger(message.b) && !(message.b && $util.isInteger(message.b.low) && $util.isInteger(message.b.high)))
                        return "b: integer|Long expected";
                if (message.c != null && message.hasOwnProperty("c"))
                    if (!$util.isInteger(message.c) && !(message.c && $util.isInteger(message.c.low) && $util.isInteger(message.c.high)))
                        return "c: integer|Long expected";
                if (message.d != null && message.hasOwnProperty("d"))
                    if (!$util.isInteger(message.d))
                        return "d: integer expected";
                if (message.e != null && message.hasOwnProperty("e"))
                    if (!$util.isInteger(message.e) && !(message.e && $util.isInteger(message.e.low) && $util.isInteger(message.e.high)))
                        return "e: integer|Long expected";
                return null;
            };

            /**
             * Creates a LId message from a plain object. Also converts values to their respective internal types.
             * @function fromObject
             * @memberof com.example.LId
             * @static
             * @param {Object.<string,*>} object Plain object
             * @returns {com.example.LId} LId
             */
            LId.fromObject = function fromObject(object) {
                if (object instanceof $root.com.example.LId)
                    return object;
                let message = new $root.com.example.LId();
                if (object.a != null)
                    if ($util.Long)
                        (message.a = $util.Long.fromValue(object.a)).unsigned = true;
                    else if (typeof object.a === "string")
                        message.a = parseInt(object.a, 10);
                    else if (typeof object.a === "number")
                        message.a = object.a;
                    else if (typeof object.a === "object")
                        message.a = new $util.LongBits(object.a.low >>> 0, object.a.high >>> 0).toNumber(true);
                if (object.b != null)
                    if ($util.Long)
                        (message.b = $util.Long.fromValue(object.b)).unsigned = true;
                    else if (typeof object.b === "string")
                        message.b = parseInt(object.b, 10);
                    else if (typeof object.b === "number")
                        message.b = object.b;
                    else if (typeof object.b === "object")
                        message.b = new $util.LongBits(object.b.low >>> 0, object.b.high >>> 0).toNumber(true);
                if (object.c != null)
                    if ($util.Long)
                        (message.c = $util.Long.fromValue(object.c)).unsigned = true;
                    else if (typeof object.c === "string")
                        message.c = parseInt(object.c, 10);
                    else if (typeof object.c === "number")
                        message.c = object.c;
                    else if (typeof object.c === "object")
                        message.c = new $util.LongBits(object.c.low >>> 0, object.c.high >>> 0).toNumber(true);
                if (object.d != null)
                    message.d = object.d >>> 0;
                if (object.e != null)
                    if ($util.Long)
                        (message.e = $util.Long.fromValue(object.e)).unsigned = true;
                    else if (typeof object.e === "string")
                        message.e = parseInt(object.e, 10);
                    else if (typeof object.e === "number")
                        message.e = object.e;
                    else if (typeof object.e === "object")
                        message.e = new $util.LongBits(object.e.low >>> 0, object.e.high >>> 0).toNumber(true);
                return message;
            };

            /**
             * Creates a plain object from a LId message. Also converts values to other types if specified.
             * @function toObject
             * @memberof com.example.LId
             * @static
             * @param {com.example.LId} message LId
             * @param {$protobuf.IConversionOptions} [options] Conversion options
             * @returns {Object.<string,*>} Plain object
             */
            LId.toObject = function toObject(message, options) {
                if (!options)
                    options = {};
                let object = {};
                if (options.defaults) {
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.a = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.a = options.longs === String ? "0" : 0;
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.b = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.b = options.longs === String ? "0" : 0;
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.c = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.c = options.longs === String ? "0" : 0;
                    object.d = 0;
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.e = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.e = options.longs === String ? "0" : 0;
                }
                if (message.a != null && message.hasOwnProperty("a"))
                    if (typeof message.a === "number")
                        object.a = options.longs === String ? String(message.a) : message.a;
                    else
                        object.a = options.longs === String ? $util.Long.prototype.toString.call(message.a) : options.longs === Number ? new $util.LongBits(message.a.low >>> 0, message.a.high >>> 0).toNumber(true) : message.a;
                if (message.b != null && message.hasOwnProperty("b"))
                    if (typeof message.b === "number")
                        object.b = options.longs === String ? String(message.b) : message.b;
                    else
                        object.b = options.longs === String ? $util.Long.prototype.toString.call(message.b) : options.longs === Number ? new $util.LongBits(message.b.low >>> 0, message.b.high >>> 0).toNumber(true) : message.b;
                if (message.c != null && message.hasOwnProperty("c"))
                    if (typeof message.c === "number")
                        object.c = options.longs === String ? String(message.c) : message.c;
                    else
                        object.c = options.longs === String ? $util.Long.prototype.toString.call(message.c) : options.longs === Number ? new $util.LongBits(message.c.low >>> 0, message.c.high >>> 0).toNumber(true) : message.c;
                if (message.d != null && message.hasOwnProperty("d"))
                    object.d = message.d;
                if (message.e != null && message.hasOwnProperty("e"))
                    if (typeof message.e === "number")
                        object.e = options.longs === String ? String(message.e) : message.e;
                    else
                        object.e = options.longs === String ? $util.Long.prototype.toString.call(message.e) : options.longs === Number ? new $util.LongBits(message.e.low >>> 0, message.e.high >>> 0).toNumber(true) : message.e;
                return object;
            };

            /**
             * Converts this LId to JSON.
             * @function toJSON
             * @memberof com.example.LId
             * @instance
             * @returns {Object.<string,*>} JSON object
             */
            LId.prototype.toJSON = function toJSON() {
                return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
            };

            /**
             * Gets the default type url for LId
             * @function getTypeUrl
             * @memberof com.example.LId
             * @static
             * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns {string} The default type url
             */
            LId.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
                if (typeUrlPrefix === undefined) {
                    typeUrlPrefix = "type.googleapis.com";
                }
                return typeUrlPrefix + "/com.example.LId";
            };

            return LId;
        })();

        example.TStatus = (function() {

            /**
             * Properties of a TStatus.
             * @memberof com.example
             * @interface ITStatus
             * @property {number|null} [a] TStatus a
             * @property {number|null} [b] TStatus b
             */

            /**
             * Constructs a new TStatus.
             * @memberof com.example
             * @classdesc Represents a TStatus.
             * @implements ITStatus
             * @constructor
             * @param {com.example.ITStatus=} [properties] Properties to set
             */
            function TStatus(properties) {
                if (properties)
                    for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                        if (properties[keys[i]] != null)
                            this[keys[i]] = properties[keys[i]];
            }

            /**
             * TStatus a.
             * @member {number} a
             * @memberof com.example.TStatus
             * @instance
             */
            TStatus.prototype.a = 0;

            /**
             * TStatus b.
             * @member {number} b
             * @memberof com.example.TStatus
             * @instance
             */
            TStatus.prototype.b = 0;

            /**
             * Creates a new TStatus instance using the specified properties.
             * @function create
             * @memberof com.example.TStatus
             * @static
             * @param {com.example.ITStatus=} [properties] Properties to set
             * @returns {com.example.TStatus} TStatus instance
             */
            TStatus.create = function create(properties) {
                return new TStatus(properties);
            };

            /**
             * Encodes the specified TStatus message. Does not implicitly {@link com.example.TStatus.verify|verify} messages.
             * @function encode
             * @memberof com.example.TStatus
             * @static
             * @param {com.example.ITStatus} message TStatus message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            TStatus.encode = function encode(message, writer) {
                if (!writer)
                    writer = $Writer.create();
                if (message.a != null && Object.hasOwnProperty.call(message, "a"))
                    writer.uint32(/* id 1, wireType 0 =*/8).uint32(message.a);
                if (message.b != null && Object.hasOwnProperty.call(message, "b"))
                    writer.uint32(/* id 2, wireType 0 =*/16).uint32(message.b);
                return writer;
            };

            /**
             * Encodes the specified TStatus message, length delimited. Does not implicitly {@link com.example.TStatus.verify|verify} messages.
             * @function encodeDelimited
             * @memberof com.example.TStatus
             * @static
             * @param {com.example.ITStatus} message TStatus message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            TStatus.encodeDelimited = function encodeDelimited(message, writer) {
                return this.encode(message, writer).ldelim();
            };

            /**
             * Decodes a TStatus message from the specified reader or buffer.
             * @function decode
             * @memberof com.example.TStatus
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @param {number} [length] Message length if known beforehand
             * @returns {com.example.TStatus} TStatus
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            TStatus.decode = function decode(reader, length, error) {
                if (!(reader instanceof $Reader))
                    reader = $Reader.create(reader);
                let end = length === undefined ? reader.len : reader.pos + length, message = new $root.com.example.TStatus();
                while (reader.pos < end) {
                    let tag = reader.uint32();
                    if (tag === error)
                        break;
                    switch (tag >>> 3) {
                    case 1: {
                            message.a = reader.uint32();
                            break;
                        }
                    case 2: {
                            message.b = reader.uint32();
                            break;
                        }
                    default:
                        reader.skipType(tag & 7);
                        break;
                    }
                }
                return message;
            };

            /**
             * Decodes a TStatus message from the specified reader or buffer, length delimited.
             * @function decodeDelimited
             * @memberof com.example.TStatus
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @returns {com.example.TStatus} TStatus
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            TStatus.decodeDelimited = function decodeDelimited(reader) {
                if (!(reader instanceof $Reader))
                    reader = new $Reader(reader);
                return this.decode(reader, reader.uint32());
            };

            /**
             * Verifies a TStatus message.
             * @function verify
             * @memberof com.example.TStatus
             * @static
             * @param {Object.<string,*>} message Plain object to verify
             * @returns {string|null} `null` if valid, otherwise the reason why it is not
             */
            TStatus.verify = function verify(message) {
                if (typeof message !== "object" || message === null)
                    return "object expected";
                if (message.a != null && message.hasOwnProperty("a"))
                    if (!$util.isInteger(message.a))
                        return "a: integer expected";
                if (message.b != null && message.hasOwnProperty("b"))
                    if (!$util.isInteger(message.b))
                        return "b: integer expected";
                return null;
            };

            /**
             * Creates a TStatus message from a plain object. Also converts values to their respective internal types.
             * @function fromObject
             * @memberof com.example.TStatus
             * @static
             * @param {Object.<string,*>} object Plain object
             * @returns {com.example.TStatus} TStatus
             */
            TStatus.fromObject = function fromObject(object) {
                if (object instanceof $root.com.example.TStatus)
                    return object;
                let message = new $root.com.example.TStatus();
                if (object.a != null)
                    message.a = object.a >>> 0;
                if (object.b != null)
                    message.b = object.b >>> 0;
                return message;
            };

            /**
             * Creates a plain object from a TStatus message. Also converts values to other types if specified.
             * @function toObject
             * @memberof com.example.TStatus
             * @static
             * @param {com.example.TStatus} message TStatus
             * @param {$protobuf.IConversionOptions} [options] Conversion options
             * @returns {Object.<string,*>} Plain object
             */
            TStatus.toObject = function toObject(message, options) {
                if (!options)
                    options = {};
                let object = {};
                if (options.defaults) {
                    object.a = 0;
                    object.b = 0;
                }
                if (message.a != null && message.hasOwnProperty("a"))
                    object.a = message.a;
                if (message.b != null && message.hasOwnProperty("b"))
                    object.b = message.b;
                return object;
            };

            /**
             * Converts this TStatus to JSON.
             * @function toJSON
             * @memberof com.example.TStatus
             * @instance
             * @returns {Object.<string,*>} JSON object
             */
            TStatus.prototype.toJSON = function toJSON() {
                return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
            };

            /**
             * Gets the default type url for TStatus
             * @function getTypeUrl
             * @memberof com.example.TStatus
             * @static
             * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns {string} The default type url
             */
            TStatus.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
                if (typeUrlPrefix === undefined) {
                    typeUrlPrefix = "type.googleapis.com";
                }
                return typeUrlPrefix + "/com.example.TStatus";
            };

            return TStatus;
        })();

        example.SInfo = (function() {

            /**
             * Properties of a SInfo.
             * @memberof com.example
             * @interface ISInfo
             * @property {number|null} [a] SInfo a
             * @property {number|null} [b] SInfo b
             * @property {number|Long|null} [c] SInfo c
             * @property {string|null} [d] SInfo d
             * @property {number|Long|null} [e] SInfo e
             * @property {string|null} [f] SInfo f
             */

            /**
             * Constructs a new SInfo.
             * @memberof com.example
             * @classdesc Represents a SInfo.
             * @implements ISInfo
             * @constructor
             * @param {com.example.ISInfo=} [properties] Properties to set
             */
            function SInfo(properties) {
                if (properties)
                    for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                        if (properties[keys[i]] != null)
                            this[keys[i]] = properties[keys[i]];
            }

            /**
             * SInfo a.
             * @member {number} a
             * @memberof com.example.SInfo
             * @instance
             */
            SInfo.prototype.a = 0;

            /**
             * SInfo b.
             * @member {number} b
             * @memberof com.example.SInfo
             * @instance
             */
            SInfo.prototype.b = 0;

            /**
             * SInfo c.
             * @member {number|Long} c
             * @memberof com.example.SInfo
             * @instance
             */
            SInfo.prototype.c = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * SInfo d.
             * @member {string} d
             * @memberof com.example.SInfo
             * @instance
             */
            SInfo.prototype.d = "";

            /**
             * SInfo e.
             * @member {number|Long} e
             * @memberof com.example.SInfo
             * @instance
             */
            SInfo.prototype.e = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * SInfo f.
             * @member {string} f
             * @memberof com.example.SInfo
             * @instance
             */
            SInfo.prototype.f = "";

            /**
             * Creates a new SInfo instance using the specified properties.
             * @function create
             * @memberof com.example.SInfo
             * @static
             * @param {com.example.ISInfo=} [properties] Properties to set
             * @returns {com.example.SInfo} SInfo instance
             */
            SInfo.create = function create(properties) {
                return new SInfo(properties);
            };

            /**
             * Encodes the specified SInfo message. Does not implicitly {@link com.example.SInfo.verify|verify} messages.
             * @function encode
             * @memberof com.example.SInfo
             * @static
             * @param {com.example.ISInfo} message SInfo message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            SInfo.encode = function encode(message, writer) {
                if (!writer)
                    writer = $Writer.create();
                if (message.a != null && Object.hasOwnProperty.call(message, "a"))
                    writer.uint32(/* id 1, wireType 0 =*/8).uint32(message.a);
                if (message.b != null && Object.hasOwnProperty.call(message, "b"))
                    writer.uint32(/* id 2, wireType 0 =*/16).uint32(message.b);
                if (message.c != null && Object.hasOwnProperty.call(message, "c"))
                    writer.uint32(/* id 3, wireType 0 =*/24).uint64(message.c);
                if (message.d != null && Object.hasOwnProperty.call(message, "d"))
                    writer.uint32(/* id 4, wireType 2 =*/34).string(message.d);
                if (message.e != null && Object.hasOwnProperty.call(message, "e"))
                    writer.uint32(/* id 5, wireType 0 =*/40).uint64(message.e);
                if (message.f != null && Object.hasOwnProperty.call(message, "f"))
                    writer.uint32(/* id 6, wireType 2 =*/50).string(message.f);
                return writer;
            };

            /**
             * Encodes the specified SInfo message, length delimited. Does not implicitly {@link com.example.SInfo.verify|verify} messages.
             * @function encodeDelimited
             * @memberof com.example.SInfo
             * @static
             * @param {com.example.ISInfo} message SInfo message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            SInfo.encodeDelimited = function encodeDelimited(message, writer) {
                return this.encode(message, writer).ldelim();
            };

            /**
             * Decodes a SInfo message from the specified reader or buffer.
             * @function decode
             * @memberof com.example.SInfo
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @param {number} [length] Message length if known beforehand
             * @returns {com.example.SInfo} SInfo
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            SInfo.decode = function decode(reader, length, error) {
                if (!(reader instanceof $Reader))
                    reader = $Reader.create(reader);
                let end = length === undefined ? reader.len : reader.pos + length, message = new $root.com.example.SInfo();
                while (reader.pos < end) {
                    let tag = reader.uint32();
                    if (tag === error)
                        break;
                    switch (tag >>> 3) {
                    case 1: {
                            message.a = reader.uint32();
                            break;
                        }
                    case 2: {
                            message.b = reader.uint32();
                            break;
                        }
                    case 3: {
                            message.c = reader.uint64();
                            break;
                        }
                    case 4: {
                            message.d = reader.string();
                            break;
                        }
                    case 5: {
                            message.e = reader.uint64();
                            break;
                        }
                    case 6: {
                            message.f = reader.string();
                            break;
                        }
                    default:
                        reader.skipType(tag & 7);
                        break;
                    }
                }
                return message;
            };

            /**
             * Decodes a SInfo message from the specified reader or buffer, length delimited.
             * @function decodeDelimited
             * @memberof com.example.SInfo
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @returns {com.example.SInfo} SInfo
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            SInfo.decodeDelimited = function decodeDelimited(reader) {
                if (!(reader instanceof $Reader))
                    reader = new $Reader(reader);
                return this.decode(reader, reader.uint32());
            };

            /**
             * Verifies a SInfo message.
             * @function verify
             * @memberof com.example.SInfo
             * @static
             * @param {Object.<string,*>} message Plain object to verify
             * @returns {string|null} `null` if valid, otherwise the reason why it is not
             */
            SInfo.verify = function verify(message) {
                if (typeof message !== "object" || message === null)
                    return "object expected";
                if (message.a != null && message.hasOwnProperty("a"))
                    if (!$util.isInteger(message.a))
                        return "a: integer expected";
                if (message.b != null && message.hasOwnProperty("b"))
                    if (!$util.isInteger(message.b))
                        return "b: integer expected";
                if (message.c != null && message.hasOwnProperty("c"))
                    if (!$util.isInteger(message.c) && !(message.c && $util.isInteger(message.c.low) && $util.isInteger(message.c.high)))
                        return "c: integer|Long expected";
                if (message.d != null && message.hasOwnProperty("d"))
                    if (!$util.isString(message.d))
                        return "d: string expected";
                if (message.e != null && message.hasOwnProperty("e"))
                    if (!$util.isInteger(message.e) && !(message.e && $util.isInteger(message.e.low) && $util.isInteger(message.e.high)))
                        return "e: integer|Long expected";
                if (message.f != null && message.hasOwnProperty("f"))
                    if (!$util.isString(message.f))
                        return "f: string expected";
                return null;
            };

            /**
             * Creates a SInfo message from a plain object. Also converts values to their respective internal types.
             * @function fromObject
             * @memberof com.example.SInfo
             * @static
             * @param {Object.<string,*>} object Plain object
             * @returns {com.example.SInfo} SInfo
             */
            SInfo.fromObject = function fromObject(object) {
                if (object instanceof $root.com.example.SInfo)
                    return object;
                let message = new $root.com.example.SInfo();
                if (object.a != null)
                    message.a = object.a >>> 0;
                if (object.b != null)
                    message.b = object.b >>> 0;
                if (object.c != null)
                    if ($util.Long)
                        (message.c = $util.Long.fromValue(object.c)).unsigned = true;
                    else if (typeof object.c === "string")
                        message.c = parseInt(object.c, 10);
                    else if (typeof object.c === "number")
                        message.c = object.c;
                    else if (typeof object.c === "object")
                        message.c = new $util.LongBits(object.c.low >>> 0, object.c.high >>> 0).toNumber(true);
                if (object.d != null)
                    message.d = String(object.d);
                if (object.e != null)
                    if ($util.Long)
                        (message.e = $util.Long.fromValue(object.e)).unsigned = true;
                    else if (typeof object.e === "string")
                        message.e = parseInt(object.e, 10);
                    else if (typeof object.e === "number")
                        message.e = object.e;
                    else if (typeof object.e === "object")
                        message.e = new $util.LongBits(object.e.low >>> 0, object.e.high >>> 0).toNumber(true);
                if (object.f != null)
                    message.f = String(object.f);
                return message;
            };

            /**
             * Creates a plain object from a SInfo message. Also converts values to other types if specified.
             * @function toObject
             * @memberof com.example.SInfo
             * @static
             * @param {com.example.SInfo} message SInfo
             * @param {$protobuf.IConversionOptions} [options] Conversion options
             * @returns {Object.<string,*>} Plain object
             */
            SInfo.toObject = function toObject(message, options) {
                if (!options)
                    options = {};
                let object = {};
                if (options.defaults) {
                    object.a = 0;
                    object.b = 0;
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.c = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.c = options.longs === String ? "0" : 0;
                    object.d = "";
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.e = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.e = options.longs === String ? "0" : 0;
                    object.f = "";
                }
                if (message.a != null && message.hasOwnProperty("a"))
                    object.a = message.a;
                if (message.b != null && message.hasOwnProperty("b"))
                    object.b = message.b;
                if (message.c != null && message.hasOwnProperty("c"))
                    if (typeof message.c === "number")
                        object.c = options.longs === String ? String(message.c) : message.c;
                    else
                        object.c = options.longs === String ? $util.Long.prototype.toString.call(message.c) : options.longs === Number ? new $util.LongBits(message.c.low >>> 0, message.c.high >>> 0).toNumber(true) : message.c;
                if (message.d != null && message.hasOwnProperty("d"))
                    object.d = message.d;
                if (message.e != null && message.hasOwnProperty("e"))
                    if (typeof message.e === "number")
                        object.e = options.longs === String ? String(message.e) : message.e;
                    else
                        object.e = options.longs === String ? $util.Long.prototype.toString.call(message.e) : options.longs === Number ? new $util.LongBits(message.e.low >>> 0, message.e.high >>> 0).toNumber(true) : message.e;
                if (message.f != null && message.hasOwnProperty("f"))
                    object.f = message.f;
                return object;
            };

            /**
             * Converts this SInfo to JSON.
             * @function toJSON
             * @memberof com.example.SInfo
             * @instance
             * @returns {Object.<string,*>} JSON object
             */
            SInfo.prototype.toJSON = function toJSON() {
                return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
            };

            /**
             * Gets the default type url for SInfo
             * @function getTypeUrl
             * @memberof com.example.SInfo
             * @static
             * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns {string} The default type url
             */
            SInfo.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
                if (typeUrlPrefix === undefined) {
                    typeUrlPrefix = "type.googleapis.com";
                }
                return typeUrlPrefix + "/com.example.SInfo";
            };

            return SInfo;
        })();

        example.FSource = (function() {

            /**
             * Properties of a FSource.
             * @memberof com.example
             * @interface IFSource
             * @property {number|null} [a] FSource a
             * @property {number|Long|null} [b] FSource b
             */

            /**
             * Constructs a new FSource.
             * @memberof com.example
             * @classdesc Represents a FSource.
             * @implements IFSource
             * @constructor
             * @param {com.example.IFSource=} [properties] Properties to set
             */
            function FSource(properties) {
                if (properties)
                    for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                        if (properties[keys[i]] != null)
                            this[keys[i]] = properties[keys[i]];
            }

            /**
             * FSource a.
             * @member {number} a
             * @memberof com.example.FSource
             * @instance
             */
            FSource.prototype.a = 0;

            /**
             * FSource b.
             * @member {number|Long} b
             * @memberof com.example.FSource
             * @instance
             */
            FSource.prototype.b = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

            /**
             * Creates a new FSource instance using the specified properties.
             * @function create
             * @memberof com.example.FSource
             * @static
             * @param {com.example.IFSource=} [properties] Properties to set
             * @returns {com.example.FSource} FSource instance
             */
            FSource.create = function create(properties) {
                return new FSource(properties);
            };

            /**
             * Encodes the specified FSource message. Does not implicitly {@link com.example.FSource.verify|verify} messages.
             * @function encode
             * @memberof com.example.FSource
             * @static
             * @param {com.example.IFSource} message FSource message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            FSource.encode = function encode(message, writer) {
                if (!writer)
                    writer = $Writer.create();
                if (message.a != null && Object.hasOwnProperty.call(message, "a"))
                    writer.uint32(/* id 1, wireType 0 =*/8).uint32(message.a);
                if (message.b != null && Object.hasOwnProperty.call(message, "b"))
                    writer.uint32(/* id 2, wireType 0 =*/16).uint64(message.b);
                return writer;
            };

            /**
             * Encodes the specified FSource message, length delimited. Does not implicitly {@link com.example.FSource.verify|verify} messages.
             * @function encodeDelimited
             * @memberof com.example.FSource
             * @static
             * @param {com.example.IFSource} message FSource message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            FSource.encodeDelimited = function encodeDelimited(message, writer) {
                return this.encode(message, writer).ldelim();
            };

            /**
             * Decodes a FSource message from the specified reader or buffer.
             * @function decode
             * @memberof com.example.FSource
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @param {number} [length] Message length if known beforehand
             * @returns {com.example.FSource} FSource
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            FSource.decode = function decode(reader, length, error) {
                if (!(reader instanceof $Reader))
                    reader = $Reader.create(reader);
                let end = length === undefined ? reader.len : reader.pos + length, message = new $root.com.example.FSource();
                while (reader.pos < end) {
                    let tag = reader.uint32();
                    if (tag === error)
                        break;
                    switch (tag >>> 3) {
                    case 1: {
                            message.a = reader.uint32();
                            break;
                        }
                    case 2: {
                            message.b = reader.uint64();
                            break;
                        }
                    default:
                        reader.skipType(tag & 7);
                        break;
                    }
                }
                return message;
            };

            /**
             * Decodes a FSource message from the specified reader or buffer, length delimited.
             * @function decodeDelimited
             * @memberof com.example.FSource
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @returns {com.example.FSource} FSource
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            FSource.decodeDelimited = function decodeDelimited(reader) {
                if (!(reader instanceof $Reader))
                    reader = new $Reader(reader);
                return this.decode(reader, reader.uint32());
            };

            /**
             * Verifies a FSource message.
             * @function verify
             * @memberof com.example.FSource
             * @static
             * @param {Object.<string,*>} message Plain object to verify
             * @returns {string|null} `null` if valid, otherwise the reason why it is not
             */
            FSource.verify = function verify(message) {
                if (typeof message !== "object" || message === null)
                    return "object expected";
                if (message.a != null && message.hasOwnProperty("a"))
                    if (!$util.isInteger(message.a))
                        return "a: integer expected";
                if (message.b != null && message.hasOwnProperty("b"))
                    if (!$util.isInteger(message.b) && !(message.b && $util.isInteger(message.b.low) && $util.isInteger(message.b.high)))
                        return "b: integer|Long expected";
                return null;
            };

            /**
             * Creates a FSource message from a plain object. Also converts values to their respective internal types.
             * @function fromObject
             * @memberof com.example.FSource
             * @static
             * @param {Object.<string,*>} object Plain object
             * @returns {com.example.FSource} FSource
             */
            FSource.fromObject = function fromObject(object) {
                if (object instanceof $root.com.example.FSource)
                    return object;
                let message = new $root.com.example.FSource();
                if (object.a != null)
                    message.a = object.a >>> 0;
                if (object.b != null)
                    if ($util.Long)
                        (message.b = $util.Long.fromValue(object.b)).unsigned = true;
                    else if (typeof object.b === "string")
                        message.b = parseInt(object.b, 10);
                    else if (typeof object.b === "number")
                        message.b = object.b;
                    else if (typeof object.b === "object")
                        message.b = new $util.LongBits(object.b.low >>> 0, object.b.high >>> 0).toNumber(true);
                return message;
            };

            /**
             * Creates a plain object from a FSource message. Also converts values to other types if specified.
             * @function toObject
             * @memberof com.example.FSource
             * @static
             * @param {com.example.FSource} message FSource
             * @param {$protobuf.IConversionOptions} [options] Conversion options
             * @returns {Object.<string,*>} Plain object
             */
            FSource.toObject = function toObject(message, options) {
                if (!options)
                    options = {};
                let object = {};
                if (options.defaults) {
                    object.a = 0;
                    if ($util.Long) {
                        let long = new $util.Long(0, 0, true);
                        object.b = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                    } else
                        object.b = options.longs === String ? "0" : 0;
                }
                if (message.a != null && message.hasOwnProperty("a"))
                    object.a = message.a;
                if (message.b != null && message.hasOwnProperty("b"))
                    if (typeof message.b === "number")
                        object.b = options.longs === String ? String(message.b) : message.b;
                    else
                        object.b = options.longs === String ? $util.Long.prototype.toString.call(message.b) : options.longs === Number ? new $util.LongBits(message.b.low >>> 0, message.b.high >>> 0).toNumber(true) : message.b;
                return object;
            };

            /**
             * Converts this FSource to JSON.
             * @function toJSON
             * @memberof com.example.FSource
             * @instance
             * @returns {Object.<string,*>} JSON object
             */
            FSource.prototype.toJSON = function toJSON() {
                return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
            };

            /**
             * Gets the default type url for FSource
             * @function getTypeUrl
             * @memberof com.example.FSource
             * @static
             * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns {string} The default type url
             */
            FSource.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
                if (typeUrlPrefix === undefined) {
                    typeUrlPrefix = "type.googleapis.com";
                }
                return typeUrlPrefix + "/com.example.FSource";
            };

            return FSource;
        })();

        return example;
    })();

    return com;
})();

export const DefaultValuesExample = $root.DefaultValuesExample = (() => {

    /**
     * Properties of a DefaultValuesExample.
     * @exports IDefaultValuesExample
     * @interface IDefaultValuesExample
     * @property {number|null} [defaultInt32] DefaultValuesExample defaultInt32
     * @property {number|null} [defaultSint32] DefaultValuesExample defaultSint32
     * @property {number|null} [defaultSfixed32] DefaultValuesExample defaultSfixed32
     * @property {number|null} [defaultUint32] DefaultValuesExample defaultUint32
     * @property {number|null} [defaultFixed32] DefaultValuesExample defaultFixed32
     * @property {number|Long|null} [defaultInt64] DefaultValuesExample defaultInt64
     * @property {number|Long|null} [defaultSint64] DefaultValuesExample defaultSint64
     * @property {number|Long|null} [defaultSfixed64] DefaultValuesExample defaultSfixed64
     * @property {number|Long|null} [defaultUint64] DefaultValuesExample defaultUint64
     * @property {number|Long|null} [defaultFixed64] DefaultValuesExample defaultFixed64
     * @property {number|null} [defaultFloat] DefaultValuesExample defaultFloat
     * @property {number|null} [defaultFloatInf] DefaultValuesExample defaultFloatInf
     * @property {number|null} [defaultFloatNegInf] DefaultValuesExample defaultFloatNegInf
     * @property {number|null} [defaultFloatNan] DefaultValuesExample defaultFloatNan
     * @property {number|null} [defaultDouble] DefaultValuesExample defaultDouble
     * @property {number|null} [defaultDoubleInf] DefaultValuesExample defaultDoubleInf
     * @property {number|null} [defaultDoubleNegInf] DefaultValuesExample defaultDoubleNegInf
     * @property {number|null} [defaultDoubleNan] DefaultValuesExample defaultDoubleNan
     * @property {boolean|null} [defaultBoolTrue] DefaultValuesExample defaultBoolTrue
     * @property {boolean|null} [defaultBoolFalse] DefaultValuesExample defaultBoolFalse
     * @property {string|null} [defaultStringEmpty] DefaultValuesExample defaultStringEmpty
     * @property {string|null} [defaultStringText] DefaultValuesExample defaultStringText
     * @property {string|null} [defaultStringEscape] DefaultValuesExample defaultStringEscape
     * @property {Uint8Array|null} [defaultBytesEmpty] DefaultValuesExample defaultBytesEmpty
     * @property {Uint8Array|null} [defaultBytesAscii] DefaultValuesExample defaultBytesAscii
     * @property {Uint8Array|null} [defaultBytesHex] DefaultValuesExample defaultBytesHex
     * @property {DefaultValuesExample.Color|null} [defaultEnumExplicit] DefaultValuesExample defaultEnumExplicit
     * @property {DefaultValuesExample.Color|null} [defaultEnumImplicit] DefaultValuesExample defaultEnumImplicit
     * @property {DefaultValuesExample.IInner|null} [defaultMessage] DefaultValuesExample defaultMessage
     */

    /**
     * Constructs a new DefaultValuesExample.
     * @exports DefaultValuesExample
     * @classdesc Represents a DefaultValuesExample.
     * @implements IDefaultValuesExample
     * @constructor
     * @param {IDefaultValuesExample=} [properties] Properties to set
     */
    function DefaultValuesExample(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * DefaultValuesExample defaultInt32.
     * @member {number} defaultInt32
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultInt32 = -2147483648;

    /**
     * DefaultValuesExample defaultSint32.
     * @member {number} defaultSint32
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultSint32 = 2147483647;

    /**
     * DefaultValuesExample defaultSfixed32.
     * @member {number} defaultSfixed32
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultSfixed32 = 0;

    /**
     * DefaultValuesExample defaultUint32.
     * @member {number} defaultUint32
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultUint32 = 4294967295;

    /**
     * DefaultValuesExample defaultFixed32.
     * @member {number} defaultFixed32
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultFixed32 = 123456789;

    /**
     * DefaultValuesExample defaultInt64.
     * @member {number|Long} defaultInt64
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultInt64 = $util.Long ? $util.Long.fromBits(0,-2147483648,false) : -9223372036854776000;

    /**
     * DefaultValuesExample defaultSint64.
     * @member {number|Long} defaultSint64
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultSint64 = $util.Long ? $util.Long.fromBits(-1,2147483647,false) : 9223372036854776000;

    /**
     * DefaultValuesExample defaultSfixed64.
     * @member {number|Long} defaultSfixed64
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultSfixed64 = $util.Long ? $util.Long.fromBits(-1,-1,false) : -1;

    /**
     * DefaultValuesExample defaultUint64.
     * @member {number|Long} defaultUint64
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultUint64 = $util.Long ? $util.Long.fromBits(-1,-1,true) : 18446744073709552000;

    /**
     * DefaultValuesExample defaultFixed64.
     * @member {number|Long} defaultFixed64
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultFixed64 = $util.Long ? $util.Long.fromBits(42,0,false) : 42;

    /**
     * DefaultValuesExample defaultFloat.
     * @member {number} defaultFloat
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultFloat = 3.142558;

    /**
     * DefaultValuesExample defaultFloatInf.
     * @member {number} defaultFloatInf
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultFloatInf = null;

    /**
     * DefaultValuesExample defaultFloatNegInf.
     * @member {number} defaultFloatNegInf
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultFloatNegInf = null;

    /**
     * DefaultValuesExample defaultFloatNan.
     * @member {number} defaultFloatNan
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultFloatNan = null;

    /**
     * DefaultValuesExample defaultDouble.
     * @member {number} defaultDouble
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultDouble = -2.718281828459;

    /**
     * DefaultValuesExample defaultDoubleInf.
     * @member {number} defaultDoubleInf
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultDoubleInf = null;

    /**
     * DefaultValuesExample defaultDoubleNegInf.
     * @member {number} defaultDoubleNegInf
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultDoubleNegInf = null;

    /**
     * DefaultValuesExample defaultDoubleNan.
     * @member {number} defaultDoubleNan
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultDoubleNan = null;

    /**
     * DefaultValuesExample defaultBoolTrue.
     * @member {boolean} defaultBoolTrue
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultBoolTrue = true;

    /**
     * DefaultValuesExample defaultBoolFalse.
     * @member {boolean} defaultBoolFalse
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultBoolFalse = false;

    /**
     * DefaultValuesExample defaultStringEmpty.
     * @member {string} defaultStringEmpty
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultStringEmpty = "";

    /**
     * DefaultValuesExample defaultStringText.
     * @member {string} defaultStringText
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultStringText = "Hello, 世界 🌍";

    /**
     * DefaultValuesExample defaultStringEscape.
     * @member {string} defaultStringEscape
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultStringEscape = "Line1\nLine2\tTabbed01A\nB中";

    /**
     * DefaultValuesExample defaultBytesEmpty.
     * @member {Uint8Array} defaultBytesEmpty
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultBytesEmpty = $util.newBuffer([]);

    /**
     * DefaultValuesExample defaultBytesAscii.
     * @member {Uint8Array} defaultBytesAscii
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultBytesAscii = $util.newBuffer([97,98,99]);

    /**
     * DefaultValuesExample defaultBytesHex.
     * @member {Uint8Array} defaultBytesHex
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultBytesHex = $util.newBuffer([12,64,3,4,65,5]);

    /**
     * DefaultValuesExample defaultEnumExplicit.
     * @member {DefaultValuesExample.Color} defaultEnumExplicit
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultEnumExplicit = 1;

    /**
     * DefaultValuesExample defaultEnumImplicit.
     * @member {DefaultValuesExample.Color} defaultEnumImplicit
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultEnumImplicit = 0;

    /**
     * DefaultValuesExample defaultMessage.
     * @member {DefaultValuesExample.IInner|null|undefined} defaultMessage
     * @memberof DefaultValuesExample
     * @instance
     */
    DefaultValuesExample.prototype.defaultMessage = null;

    /**
     * Creates a new DefaultValuesExample instance using the specified properties.
     * @function create
     * @memberof DefaultValuesExample
     * @static
     * @param {IDefaultValuesExample=} [properties] Properties to set
     * @returns {DefaultValuesExample} DefaultValuesExample instance
     */
    DefaultValuesExample.create = function create(properties) {
        return new DefaultValuesExample(properties);
    };

    /**
     * Encodes the specified DefaultValuesExample message. Does not implicitly {@link DefaultValuesExample.verify|verify} messages.
     * @function encode
     * @memberof DefaultValuesExample
     * @static
     * @param {IDefaultValuesExample} message DefaultValuesExample message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    DefaultValuesExample.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.defaultInt32 != null && Object.hasOwnProperty.call(message, "defaultInt32"))
            writer.uint32(/* id 1, wireType 0 =*/8).int32(message.defaultInt32);
        if (message.defaultSint32 != null && Object.hasOwnProperty.call(message, "defaultSint32"))
            writer.uint32(/* id 2, wireType 0 =*/16).sint32(message.defaultSint32);
        if (message.defaultSfixed32 != null && Object.hasOwnProperty.call(message, "defaultSfixed32"))
            writer.uint32(/* id 3, wireType 5 =*/29).sfixed32(message.defaultSfixed32);
        if (message.defaultUint32 != null && Object.hasOwnProperty.call(message, "defaultUint32"))
            writer.uint32(/* id 4, wireType 0 =*/32).uint32(message.defaultUint32);
        if (message.defaultFixed32 != null && Object.hasOwnProperty.call(message, "defaultFixed32"))
            writer.uint32(/* id 5, wireType 5 =*/45).fixed32(message.defaultFixed32);
        if (message.defaultInt64 != null && Object.hasOwnProperty.call(message, "defaultInt64"))
            writer.uint32(/* id 6, wireType 0 =*/48).int64(message.defaultInt64);
        if (message.defaultSint64 != null && Object.hasOwnProperty.call(message, "defaultSint64"))
            writer.uint32(/* id 7, wireType 0 =*/56).sint64(message.defaultSint64);
        if (message.defaultSfixed64 != null && Object.hasOwnProperty.call(message, "defaultSfixed64"))
            writer.uint32(/* id 8, wireType 1 =*/65).sfixed64(message.defaultSfixed64);
        if (message.defaultUint64 != null && Object.hasOwnProperty.call(message, "defaultUint64"))
            writer.uint32(/* id 9, wireType 0 =*/72).uint64(message.defaultUint64);
        if (message.defaultFixed64 != null && Object.hasOwnProperty.call(message, "defaultFixed64"))
            writer.uint32(/* id 10, wireType 1 =*/81).fixed64(message.defaultFixed64);
        if (message.defaultFloat != null && Object.hasOwnProperty.call(message, "defaultFloat"))
            writer.uint32(/* id 11, wireType 5 =*/93).float(message.defaultFloat);
        if (message.defaultFloatInf != null && Object.hasOwnProperty.call(message, "defaultFloatInf"))
            writer.uint32(/* id 12, wireType 5 =*/101).float(message.defaultFloatInf);
        if (message.defaultFloatNegInf != null && Object.hasOwnProperty.call(message, "defaultFloatNegInf"))
            writer.uint32(/* id 13, wireType 5 =*/109).float(message.defaultFloatNegInf);
        if (message.defaultFloatNan != null && Object.hasOwnProperty.call(message, "defaultFloatNan"))
            writer.uint32(/* id 14, wireType 5 =*/117).float(message.defaultFloatNan);
        if (message.defaultDouble != null && Object.hasOwnProperty.call(message, "defaultDouble"))
            writer.uint32(/* id 15, wireType 1 =*/121).double(message.defaultDouble);
        if (message.defaultDoubleInf != null && Object.hasOwnProperty.call(message, "defaultDoubleInf"))
            writer.uint32(/* id 16, wireType 1 =*/129).double(message.defaultDoubleInf);
        if (message.defaultDoubleNegInf != null && Object.hasOwnProperty.call(message, "defaultDoubleNegInf"))
            writer.uint32(/* id 17, wireType 1 =*/137).double(message.defaultDoubleNegInf);
        if (message.defaultDoubleNan != null && Object.hasOwnProperty.call(message, "defaultDoubleNan"))
            writer.uint32(/* id 18, wireType 1 =*/145).double(message.defaultDoubleNan);
        if (message.defaultBoolTrue != null && Object.hasOwnProperty.call(message, "defaultBoolTrue"))
            writer.uint32(/* id 19, wireType 0 =*/152).bool(message.defaultBoolTrue);
        if (message.defaultBoolFalse != null && Object.hasOwnProperty.call(message, "defaultBoolFalse"))
            writer.uint32(/* id 20, wireType 0 =*/160).bool(message.defaultBoolFalse);
        if (message.defaultStringEmpty != null && Object.hasOwnProperty.call(message, "defaultStringEmpty"))
            writer.uint32(/* id 21, wireType 2 =*/170).string(message.defaultStringEmpty);
        if (message.defaultStringText != null && Object.hasOwnProperty.call(message, "defaultStringText"))
            writer.uint32(/* id 22, wireType 2 =*/178).string(message.defaultStringText);
        if (message.defaultStringEscape != null && Object.hasOwnProperty.call(message, "defaultStringEscape"))
            writer.uint32(/* id 23, wireType 2 =*/186).string(message.defaultStringEscape);
        if (message.defaultBytesEmpty != null && Object.hasOwnProperty.call(message, "defaultBytesEmpty"))
            writer.uint32(/* id 24, wireType 2 =*/194).bytes(message.defaultBytesEmpty);
        if (message.defaultBytesAscii != null && Object.hasOwnProperty.call(message, "defaultBytesAscii"))
            writer.uint32(/* id 25, wireType 2 =*/202).bytes(message.defaultBytesAscii);
        if (message.defaultBytesHex != null && Object.hasOwnProperty.call(message, "defaultBytesHex"))
            writer.uint32(/* id 26, wireType 2 =*/210).bytes(message.defaultBytesHex);
        if (message.defaultEnumExplicit != null && Object.hasOwnProperty.call(message, "defaultEnumExplicit"))
            writer.uint32(/* id 27, wireType 0 =*/216).int32(message.defaultEnumExplicit);
        if (message.defaultEnumImplicit != null && Object.hasOwnProperty.call(message, "defaultEnumImplicit"))
            writer.uint32(/* id 28, wireType 0 =*/224).int32(message.defaultEnumImplicit);
        if (message.defaultMessage != null && Object.hasOwnProperty.call(message, "defaultMessage"))
            $root.DefaultValuesExample.Inner.encode(message.defaultMessage, writer.uint32(/* id 29, wireType 2 =*/234).fork()).ldelim();
        return writer;
    };

    /**
     * Encodes the specified DefaultValuesExample message, length delimited. Does not implicitly {@link DefaultValuesExample.verify|verify} messages.
     * @function encodeDelimited
     * @memberof DefaultValuesExample
     * @static
     * @param {IDefaultValuesExample} message DefaultValuesExample message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    DefaultValuesExample.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a DefaultValuesExample message from the specified reader or buffer.
     * @function decode
     * @memberof DefaultValuesExample
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {DefaultValuesExample} DefaultValuesExample
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    DefaultValuesExample.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.DefaultValuesExample();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.defaultInt32 = reader.int32();
                    break;
                }
            case 2: {
                    message.defaultSint32 = reader.sint32();
                    break;
                }
            case 3: {
                    message.defaultSfixed32 = reader.sfixed32();
                    break;
                }
            case 4: {
                    message.defaultUint32 = reader.uint32();
                    break;
                }
            case 5: {
                    message.defaultFixed32 = reader.fixed32();
                    break;
                }
            case 6: {
                    message.defaultInt64 = reader.int64();
                    break;
                }
            case 7: {
                    message.defaultSint64 = reader.sint64();
                    break;
                }
            case 8: {
                    message.defaultSfixed64 = reader.sfixed64();
                    break;
                }
            case 9: {
                    message.defaultUint64 = reader.uint64();
                    break;
                }
            case 10: {
                    message.defaultFixed64 = reader.fixed64();
                    break;
                }
            case 11: {
                    message.defaultFloat = reader.float();
                    break;
                }
            case 12: {
                    message.defaultFloatInf = reader.float();
                    break;
                }
            case 13: {
                    message.defaultFloatNegInf = reader.float();
                    break;
                }
            case 14: {
                    message.defaultFloatNan = reader.float();
                    break;
                }
            case 15: {
                    message.defaultDouble = reader.double();
                    break;
                }
            case 16: {
                    message.defaultDoubleInf = reader.double();
                    break;
                }
            case 17: {
                    message.defaultDoubleNegInf = reader.double();
                    break;
                }
            case 18: {
                    message.defaultDoubleNan = reader.double();
                    break;
                }
            case 19: {
                    message.defaultBoolTrue = reader.bool();
                    break;
                }
            case 20: {
                    message.defaultBoolFalse = reader.bool();
                    break;
                }
            case 21: {
                    message.defaultStringEmpty = reader.string();
                    break;
                }
            case 22: {
                    message.defaultStringText = reader.string();
                    break;
                }
            case 23: {
                    message.defaultStringEscape = reader.string();
                    break;
                }
            case 24: {
                    message.defaultBytesEmpty = reader.bytes();
                    break;
                }
            case 25: {
                    message.defaultBytesAscii = reader.bytes();
                    break;
                }
            case 26: {
                    message.defaultBytesHex = reader.bytes();
                    break;
                }
            case 27: {
                    message.defaultEnumExplicit = reader.int32();
                    break;
                }
            case 28: {
                    message.defaultEnumImplicit = reader.int32();
                    break;
                }
            case 29: {
                    message.defaultMessage = $root.DefaultValuesExample.Inner.decode(reader, reader.uint32());
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes a DefaultValuesExample message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof DefaultValuesExample
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {DefaultValuesExample} DefaultValuesExample
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    DefaultValuesExample.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a DefaultValuesExample message.
     * @function verify
     * @memberof DefaultValuesExample
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    DefaultValuesExample.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.defaultInt32 != null && message.hasOwnProperty("defaultInt32"))
            if (!$util.isInteger(message.defaultInt32))
                return "defaultInt32: integer expected";
        if (message.defaultSint32 != null && message.hasOwnProperty("defaultSint32"))
            if (!$util.isInteger(message.defaultSint32))
                return "defaultSint32: integer expected";
        if (message.defaultSfixed32 != null && message.hasOwnProperty("defaultSfixed32"))
            if (!$util.isInteger(message.defaultSfixed32))
                return "defaultSfixed32: integer expected";
        if (message.defaultUint32 != null && message.hasOwnProperty("defaultUint32"))
            if (!$util.isInteger(message.defaultUint32))
                return "defaultUint32: integer expected";
        if (message.defaultFixed32 != null && message.hasOwnProperty("defaultFixed32"))
            if (!$util.isInteger(message.defaultFixed32))
                return "defaultFixed32: integer expected";
        if (message.defaultInt64 != null && message.hasOwnProperty("defaultInt64"))
            if (!$util.isInteger(message.defaultInt64) && !(message.defaultInt64 && $util.isInteger(message.defaultInt64.low) && $util.isInteger(message.defaultInt64.high)))
                return "defaultInt64: integer|Long expected";
        if (message.defaultSint64 != null && message.hasOwnProperty("defaultSint64"))
            if (!$util.isInteger(message.defaultSint64) && !(message.defaultSint64 && $util.isInteger(message.defaultSint64.low) && $util.isInteger(message.defaultSint64.high)))
                return "defaultSint64: integer|Long expected";
        if (message.defaultSfixed64 != null && message.hasOwnProperty("defaultSfixed64"))
            if (!$util.isInteger(message.defaultSfixed64) && !(message.defaultSfixed64 && $util.isInteger(message.defaultSfixed64.low) && $util.isInteger(message.defaultSfixed64.high)))
                return "defaultSfixed64: integer|Long expected";
        if (message.defaultUint64 != null && message.hasOwnProperty("defaultUint64"))
            if (!$util.isInteger(message.defaultUint64) && !(message.defaultUint64 && $util.isInteger(message.defaultUint64.low) && $util.isInteger(message.defaultUint64.high)))
                return "defaultUint64: integer|Long expected";
        if (message.defaultFixed64 != null && message.hasOwnProperty("defaultFixed64"))
            if (!$util.isInteger(message.defaultFixed64) && !(message.defaultFixed64 && $util.isInteger(message.defaultFixed64.low) && $util.isInteger(message.defaultFixed64.high)))
                return "defaultFixed64: integer|Long expected";
        if (message.defaultFloat != null && message.hasOwnProperty("defaultFloat"))
            if (typeof message.defaultFloat !== "number")
                return "defaultFloat: number expected";
        if (message.defaultFloatInf != null && message.hasOwnProperty("defaultFloatInf"))
            if (typeof message.defaultFloatInf !== "number")
                return "defaultFloatInf: number expected";
        if (message.defaultFloatNegInf != null && message.hasOwnProperty("defaultFloatNegInf"))
            if (typeof message.defaultFloatNegInf !== "number")
                return "defaultFloatNegInf: number expected";
        if (message.defaultFloatNan != null && message.hasOwnProperty("defaultFloatNan"))
            if (typeof message.defaultFloatNan !== "number")
                return "defaultFloatNan: number expected";
        if (message.defaultDouble != null && message.hasOwnProperty("defaultDouble"))
            if (typeof message.defaultDouble !== "number")
                return "defaultDouble: number expected";
        if (message.defaultDoubleInf != null && message.hasOwnProperty("defaultDoubleInf"))
            if (typeof message.defaultDoubleInf !== "number")
                return "defaultDoubleInf: number expected";
        if (message.defaultDoubleNegInf != null && message.hasOwnProperty("defaultDoubleNegInf"))
            if (typeof message.defaultDoubleNegInf !== "number")
                return "defaultDoubleNegInf: number expected";
        if (message.defaultDoubleNan != null && message.hasOwnProperty("defaultDoubleNan"))
            if (typeof message.defaultDoubleNan !== "number")
                return "defaultDoubleNan: number expected";
        if (message.defaultBoolTrue != null && message.hasOwnProperty("defaultBoolTrue"))
            if (typeof message.defaultBoolTrue !== "boolean")
                return "defaultBoolTrue: boolean expected";
        if (message.defaultBoolFalse != null && message.hasOwnProperty("defaultBoolFalse"))
            if (typeof message.defaultBoolFalse !== "boolean")
                return "defaultBoolFalse: boolean expected";
        if (message.defaultStringEmpty != null && message.hasOwnProperty("defaultStringEmpty"))
            if (!$util.isString(message.defaultStringEmpty))
                return "defaultStringEmpty: string expected";
        if (message.defaultStringText != null && message.hasOwnProperty("defaultStringText"))
            if (!$util.isString(message.defaultStringText))
                return "defaultStringText: string expected";
        if (message.defaultStringEscape != null && message.hasOwnProperty("defaultStringEscape"))
            if (!$util.isString(message.defaultStringEscape))
                return "defaultStringEscape: string expected";
        if (message.defaultBytesEmpty != null && message.hasOwnProperty("defaultBytesEmpty"))
            if (!(message.defaultBytesEmpty && typeof message.defaultBytesEmpty.length === "number" || $util.isString(message.defaultBytesEmpty)))
                return "defaultBytesEmpty: buffer expected";
        if (message.defaultBytesAscii != null && message.hasOwnProperty("defaultBytesAscii"))
            if (!(message.defaultBytesAscii && typeof message.defaultBytesAscii.length === "number" || $util.isString(message.defaultBytesAscii)))
                return "defaultBytesAscii: buffer expected";
        if (message.defaultBytesHex != null && message.hasOwnProperty("defaultBytesHex"))
            if (!(message.defaultBytesHex && typeof message.defaultBytesHex.length === "number" || $util.isString(message.defaultBytesHex)))
                return "defaultBytesHex: buffer expected";
        if (message.defaultEnumExplicit != null && message.hasOwnProperty("defaultEnumExplicit"))
            switch (message.defaultEnumExplicit) {
            default:
                return "defaultEnumExplicit: enum value expected";
            case 0:
            case 1:
            case 2:
            case 3:
                break;
            }
        if (message.defaultEnumImplicit != null && message.hasOwnProperty("defaultEnumImplicit"))
            switch (message.defaultEnumImplicit) {
            default:
                return "defaultEnumImplicit: enum value expected";
            case 0:
            case 1:
            case 2:
            case 3:
                break;
            }
        if (message.defaultMessage != null && message.hasOwnProperty("defaultMessage")) {
            let error = $root.DefaultValuesExample.Inner.verify(message.defaultMessage);
            if (error)
                return "defaultMessage." + error;
        }
        return null;
    };

    /**
     * Creates a DefaultValuesExample message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof DefaultValuesExample
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {DefaultValuesExample} DefaultValuesExample
     */
    DefaultValuesExample.fromObject = function fromObject(object) {
        if (object instanceof $root.DefaultValuesExample)
            return object;
        let message = new $root.DefaultValuesExample();
        if (object.defaultInt32 != null)
            message.defaultInt32 = object.defaultInt32 | 0;
        if (object.defaultSint32 != null)
            message.defaultSint32 = object.defaultSint32 | 0;
        if (object.defaultSfixed32 != null)
            message.defaultSfixed32 = object.defaultSfixed32 | 0;
        if (object.defaultUint32 != null)
            message.defaultUint32 = object.defaultUint32 >>> 0;
        if (object.defaultFixed32 != null)
            message.defaultFixed32 = object.defaultFixed32 >>> 0;
        if (object.defaultInt64 != null)
            if ($util.Long)
                (message.defaultInt64 = $util.Long.fromValue(object.defaultInt64)).unsigned = false;
            else if (typeof object.defaultInt64 === "string")
                message.defaultInt64 = parseInt(object.defaultInt64, 10);
            else if (typeof object.defaultInt64 === "number")
                message.defaultInt64 = object.defaultInt64;
            else if (typeof object.defaultInt64 === "object")
                message.defaultInt64 = new $util.LongBits(object.defaultInt64.low >>> 0, object.defaultInt64.high >>> 0).toNumber();
        if (object.defaultSint64 != null)
            if ($util.Long)
                (message.defaultSint64 = $util.Long.fromValue(object.defaultSint64)).unsigned = false;
            else if (typeof object.defaultSint64 === "string")
                message.defaultSint64 = parseInt(object.defaultSint64, 10);
            else if (typeof object.defaultSint64 === "number")
                message.defaultSint64 = object.defaultSint64;
            else if (typeof object.defaultSint64 === "object")
                message.defaultSint64 = new $util.LongBits(object.defaultSint64.low >>> 0, object.defaultSint64.high >>> 0).toNumber();
        if (object.defaultSfixed64 != null)
            if ($util.Long)
                (message.defaultSfixed64 = $util.Long.fromValue(object.defaultSfixed64)).unsigned = false;
            else if (typeof object.defaultSfixed64 === "string")
                message.defaultSfixed64 = parseInt(object.defaultSfixed64, 10);
            else if (typeof object.defaultSfixed64 === "number")
                message.defaultSfixed64 = object.defaultSfixed64;
            else if (typeof object.defaultSfixed64 === "object")
                message.defaultSfixed64 = new $util.LongBits(object.defaultSfixed64.low >>> 0, object.defaultSfixed64.high >>> 0).toNumber();
        if (object.defaultUint64 != null)
            if ($util.Long)
                (message.defaultUint64 = $util.Long.fromValue(object.defaultUint64)).unsigned = true;
            else if (typeof object.defaultUint64 === "string")
                message.defaultUint64 = parseInt(object.defaultUint64, 10);
            else if (typeof object.defaultUint64 === "number")
                message.defaultUint64 = object.defaultUint64;
            else if (typeof object.defaultUint64 === "object")
                message.defaultUint64 = new $util.LongBits(object.defaultUint64.low >>> 0, object.defaultUint64.high >>> 0).toNumber(true);
        if (object.defaultFixed64 != null)
            if ($util.Long)
                (message.defaultFixed64 = $util.Long.fromValue(object.defaultFixed64)).unsigned = false;
            else if (typeof object.defaultFixed64 === "string")
                message.defaultFixed64 = parseInt(object.defaultFixed64, 10);
            else if (typeof object.defaultFixed64 === "number")
                message.defaultFixed64 = object.defaultFixed64;
            else if (typeof object.defaultFixed64 === "object")
                message.defaultFixed64 = new $util.LongBits(object.defaultFixed64.low >>> 0, object.defaultFixed64.high >>> 0).toNumber();
        if (object.defaultFloat != null)
            message.defaultFloat = Number(object.defaultFloat);
        if (object.defaultFloatInf != null)
            message.defaultFloatInf = Number(object.defaultFloatInf);
        if (object.defaultFloatNegInf != null)
            message.defaultFloatNegInf = Number(object.defaultFloatNegInf);
        if (object.defaultFloatNan != null)
            message.defaultFloatNan = Number(object.defaultFloatNan);
        if (object.defaultDouble != null)
            message.defaultDouble = Number(object.defaultDouble);
        if (object.defaultDoubleInf != null)
            message.defaultDoubleInf = Number(object.defaultDoubleInf);
        if (object.defaultDoubleNegInf != null)
            message.defaultDoubleNegInf = Number(object.defaultDoubleNegInf);
        if (object.defaultDoubleNan != null)
            message.defaultDoubleNan = Number(object.defaultDoubleNan);
        if (object.defaultBoolTrue != null)
            message.defaultBoolTrue = Boolean(object.defaultBoolTrue);
        if (object.defaultBoolFalse != null)
            message.defaultBoolFalse = Boolean(object.defaultBoolFalse);
        if (object.defaultStringEmpty != null)
            message.defaultStringEmpty = String(object.defaultStringEmpty);
        if (object.defaultStringText != null)
            message.defaultStringText = String(object.defaultStringText);
        if (object.defaultStringEscape != null)
            message.defaultStringEscape = String(object.defaultStringEscape);
        if (object.defaultBytesEmpty != null)
            if (typeof object.defaultBytesEmpty === "string")
                $util.base64.decode(object.defaultBytesEmpty, message.defaultBytesEmpty = $util.newBuffer($util.base64.length(object.defaultBytesEmpty)), 0);
            else if (object.defaultBytesEmpty.length >= 0)
                message.defaultBytesEmpty = object.defaultBytesEmpty;
        if (object.defaultBytesAscii != null)
            if (typeof object.defaultBytesAscii === "string")
                $util.base64.decode(object.defaultBytesAscii, message.defaultBytesAscii = $util.newBuffer($util.base64.length(object.defaultBytesAscii)), 0);
            else if (object.defaultBytesAscii.length >= 0)
                message.defaultBytesAscii = object.defaultBytesAscii;
        if (object.defaultBytesHex != null)
            if (typeof object.defaultBytesHex === "string")
                $util.base64.decode(object.defaultBytesHex, message.defaultBytesHex = $util.newBuffer($util.base64.length(object.defaultBytesHex)), 0);
            else if (object.defaultBytesHex.length >= 0)
                message.defaultBytesHex = object.defaultBytesHex;
        switch (object.defaultEnumExplicit) {
        case "RED":
        case 0:
            message.defaultEnumExplicit = 0;
            break;
        default:
            if (typeof object.defaultEnumExplicit === "number") {
                message.defaultEnumExplicit = object.defaultEnumExplicit;
                break;
            }
            break;
        case "GREEN":
        case 1:
            message.defaultEnumExplicit = 1;
            break;
        case "BLUE":
        case 2:
            message.defaultEnumExplicit = 2;
            break;
        case "MAGENTA":
        case 3:
            message.defaultEnumExplicit = 3;
            break;
        }
        switch (object.defaultEnumImplicit) {
        default:
            if (typeof object.defaultEnumImplicit === "number") {
                message.defaultEnumImplicit = object.defaultEnumImplicit;
                break;
            }
            break;
        case "RED":
        case 0:
            message.defaultEnumImplicit = 0;
            break;
        case "GREEN":
        case 1:
            message.defaultEnumImplicit = 1;
            break;
        case "BLUE":
        case 2:
            message.defaultEnumImplicit = 2;
            break;
        case "MAGENTA":
        case 3:
            message.defaultEnumImplicit = 3;
            break;
        }
        if (object.defaultMessage != null) {
            if (typeof object.defaultMessage !== "object")
                throw TypeError(".DefaultValuesExample.defaultMessage: object expected");
            message.defaultMessage = $root.DefaultValuesExample.Inner.fromObject(object.defaultMessage);
        }
        return message;
    };

    /**
     * Creates a plain object from a DefaultValuesExample message. Also converts values to other types if specified.
     * @function toObject
     * @memberof DefaultValuesExample
     * @static
     * @param {DefaultValuesExample} message DefaultValuesExample
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    DefaultValuesExample.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults) {
            object.defaultInt32 = -2147483648;
            object.defaultSint32 = 2147483647;
            object.defaultSfixed32 = 0;
            object.defaultUint32 = 4294967295;
            object.defaultFixed32 = 123456789;
            if ($util.Long) {
                let long = new $util.Long(0, -2147483648, false);
                object.defaultInt64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.defaultInt64 = options.longs === String ? "-9223372036854775808" : -9223372036854776000;
            if ($util.Long) {
                let long = new $util.Long(-1, 2147483647, false);
                object.defaultSint64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.defaultSint64 = options.longs === String ? "9223372036854775807" : 9223372036854776000;
            if ($util.Long) {
                let long = new $util.Long(-1, -1, false);
                object.defaultSfixed64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.defaultSfixed64 = options.longs === String ? "-1" : -1;
            if ($util.Long) {
                let long = new $util.Long(-1, -1, true);
                object.defaultUint64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.defaultUint64 = options.longs === String ? "18446744073709551615" : 18446744073709552000;
            if ($util.Long) {
                let long = new $util.Long(42, 0, false);
                object.defaultFixed64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.defaultFixed64 = options.longs === String ? "42" : 42;
            object.defaultFloat = 3.142558;
            object.defaultFloatInf = null;
            object.defaultFloatNegInf = null;
            object.defaultFloatNan = null;
            object.defaultDouble = -2.718281828459;
            object.defaultDoubleInf = null;
            object.defaultDoubleNegInf = null;
            object.defaultDoubleNan = null;
            object.defaultBoolTrue = true;
            object.defaultBoolFalse = false;
            object.defaultStringEmpty = "";
            object.defaultStringText = "Hello, 世界 \uD83C\uDF0D";
            object.defaultStringEscape = "Line1\nLine2\tTabbed01A\nB中";
            if (options.bytes === String)
                object.defaultBytesEmpty = "";
            else {
                object.defaultBytesEmpty = [];
                if (options.bytes !== Array)
                    object.defaultBytesEmpty = $util.newBuffer(object.defaultBytesEmpty);
            }
            if (options.bytes === String)
                object.defaultBytesAscii = "abc";
            else {
                object.defaultBytesAscii = [
                    97,
                    98,
                    99
                ];
                if (options.bytes !== Array)
                    object.defaultBytesAscii = $util.newBuffer(object.defaultBytesAscii);
            }
            if (options.bytes === String)
                object.defaultBytesHex = "\f@\x03\x04A\x05";
            else {
                object.defaultBytesHex = [
                    12,
                    64,
                    3,
                    4,
                    65,
                    5
                ];
                if (options.bytes !== Array)
                    object.defaultBytesHex = $util.newBuffer(object.defaultBytesHex);
            }
            object.defaultEnumExplicit = options.enums === String ? "GREEN" : 1;
            object.defaultEnumImplicit = options.enums === String ? "RED" : 0;
            object.defaultMessage = null;
        }
        if (message.defaultInt32 != null && message.hasOwnProperty("defaultInt32"))
            object.defaultInt32 = message.defaultInt32;
        if (message.defaultSint32 != null && message.hasOwnProperty("defaultSint32"))
            object.defaultSint32 = message.defaultSint32;
        if (message.defaultSfixed32 != null && message.hasOwnProperty("defaultSfixed32"))
            object.defaultSfixed32 = message.defaultSfixed32;
        if (message.defaultUint32 != null && message.hasOwnProperty("defaultUint32"))
            object.defaultUint32 = message.defaultUint32;
        if (message.defaultFixed32 != null && message.hasOwnProperty("defaultFixed32"))
            object.defaultFixed32 = message.defaultFixed32;
        if (message.defaultInt64 != null && message.hasOwnProperty("defaultInt64"))
            if (typeof message.defaultInt64 === "number")
                object.defaultInt64 = options.longs === String ? String(message.defaultInt64) : message.defaultInt64;
            else
                object.defaultInt64 = options.longs === String ? $util.Long.prototype.toString.call(message.defaultInt64) : options.longs === Number ? new $util.LongBits(message.defaultInt64.low >>> 0, message.defaultInt64.high >>> 0).toNumber() : message.defaultInt64;
        if (message.defaultSint64 != null && message.hasOwnProperty("defaultSint64"))
            if (typeof message.defaultSint64 === "number")
                object.defaultSint64 = options.longs === String ? String(message.defaultSint64) : message.defaultSint64;
            else
                object.defaultSint64 = options.longs === String ? $util.Long.prototype.toString.call(message.defaultSint64) : options.longs === Number ? new $util.LongBits(message.defaultSint64.low >>> 0, message.defaultSint64.high >>> 0).toNumber() : message.defaultSint64;
        if (message.defaultSfixed64 != null && message.hasOwnProperty("defaultSfixed64"))
            if (typeof message.defaultSfixed64 === "number")
                object.defaultSfixed64 = options.longs === String ? String(message.defaultSfixed64) : message.defaultSfixed64;
            else
                object.defaultSfixed64 = options.longs === String ? $util.Long.prototype.toString.call(message.defaultSfixed64) : options.longs === Number ? new $util.LongBits(message.defaultSfixed64.low >>> 0, message.defaultSfixed64.high >>> 0).toNumber() : message.defaultSfixed64;
        if (message.defaultUint64 != null && message.hasOwnProperty("defaultUint64"))
            if (typeof message.defaultUint64 === "number")
                object.defaultUint64 = options.longs === String ? String(message.defaultUint64) : message.defaultUint64;
            else
                object.defaultUint64 = options.longs === String ? $util.Long.prototype.toString.call(message.defaultUint64) : options.longs === Number ? new $util.LongBits(message.defaultUint64.low >>> 0, message.defaultUint64.high >>> 0).toNumber(true) : message.defaultUint64;
        if (message.defaultFixed64 != null && message.hasOwnProperty("defaultFixed64"))
            if (typeof message.defaultFixed64 === "number")
                object.defaultFixed64 = options.longs === String ? String(message.defaultFixed64) : message.defaultFixed64;
            else
                object.defaultFixed64 = options.longs === String ? $util.Long.prototype.toString.call(message.defaultFixed64) : options.longs === Number ? new $util.LongBits(message.defaultFixed64.low >>> 0, message.defaultFixed64.high >>> 0).toNumber() : message.defaultFixed64;
        if (message.defaultFloat != null && message.hasOwnProperty("defaultFloat"))
            object.defaultFloat = options.json && !isFinite(message.defaultFloat) ? String(message.defaultFloat) : message.defaultFloat;
        if (message.defaultFloatInf != null && message.hasOwnProperty("defaultFloatInf"))
            object.defaultFloatInf = options.json && !isFinite(message.defaultFloatInf) ? String(message.defaultFloatInf) : message.defaultFloatInf;
        if (message.defaultFloatNegInf != null && message.hasOwnProperty("defaultFloatNegInf"))
            object.defaultFloatNegInf = options.json && !isFinite(message.defaultFloatNegInf) ? String(message.defaultFloatNegInf) : message.defaultFloatNegInf;
        if (message.defaultFloatNan != null && message.hasOwnProperty("defaultFloatNan"))
            object.defaultFloatNan = options.json && !isFinite(message.defaultFloatNan) ? String(message.defaultFloatNan) : message.defaultFloatNan;
        if (message.defaultDouble != null && message.hasOwnProperty("defaultDouble"))
            object.defaultDouble = options.json && !isFinite(message.defaultDouble) ? String(message.defaultDouble) : message.defaultDouble;
        if (message.defaultDoubleInf != null && message.hasOwnProperty("defaultDoubleInf"))
            object.defaultDoubleInf = options.json && !isFinite(message.defaultDoubleInf) ? String(message.defaultDoubleInf) : message.defaultDoubleInf;
        if (message.defaultDoubleNegInf != null && message.hasOwnProperty("defaultDoubleNegInf"))
            object.defaultDoubleNegInf = options.json && !isFinite(message.defaultDoubleNegInf) ? String(message.defaultDoubleNegInf) : message.defaultDoubleNegInf;
        if (message.defaultDoubleNan != null && message.hasOwnProperty("defaultDoubleNan"))
            object.defaultDoubleNan = options.json && !isFinite(message.defaultDoubleNan) ? String(message.defaultDoubleNan) : message.defaultDoubleNan;
        if (message.defaultBoolTrue != null && message.hasOwnProperty("defaultBoolTrue"))
            object.defaultBoolTrue = message.defaultBoolTrue;
        if (message.defaultBoolFalse != null && message.hasOwnProperty("defaultBoolFalse"))
            object.defaultBoolFalse = message.defaultBoolFalse;
        if (message.defaultStringEmpty != null && message.hasOwnProperty("defaultStringEmpty"))
            object.defaultStringEmpty = message.defaultStringEmpty;
        if (message.defaultStringText != null && message.hasOwnProperty("defaultStringText"))
            object.defaultStringText = message.defaultStringText;
        if (message.defaultStringEscape != null && message.hasOwnProperty("defaultStringEscape"))
            object.defaultStringEscape = message.defaultStringEscape;
        if (message.defaultBytesEmpty != null && message.hasOwnProperty("defaultBytesEmpty"))
            object.defaultBytesEmpty = options.bytes === String ? $util.base64.encode(message.defaultBytesEmpty, 0, message.defaultBytesEmpty.length) : options.bytes === Array ? Array.prototype.slice.call(message.defaultBytesEmpty) : message.defaultBytesEmpty;
        if (message.defaultBytesAscii != null && message.hasOwnProperty("defaultBytesAscii"))
            object.defaultBytesAscii = options.bytes === String ? $util.base64.encode(message.defaultBytesAscii, 0, message.defaultBytesAscii.length) : options.bytes === Array ? Array.prototype.slice.call(message.defaultBytesAscii) : message.defaultBytesAscii;
        if (message.defaultBytesHex != null && message.hasOwnProperty("defaultBytesHex"))
            object.defaultBytesHex = options.bytes === String ? $util.base64.encode(message.defaultBytesHex, 0, message.defaultBytesHex.length) : options.bytes === Array ? Array.prototype.slice.call(message.defaultBytesHex) : message.defaultBytesHex;
        if (message.defaultEnumExplicit != null && message.hasOwnProperty("defaultEnumExplicit"))
            object.defaultEnumExplicit = options.enums === String ? $root.DefaultValuesExample.Color[message.defaultEnumExplicit] === undefined ? message.defaultEnumExplicit : $root.DefaultValuesExample.Color[message.defaultEnumExplicit] : message.defaultEnumExplicit;
        if (message.defaultEnumImplicit != null && message.hasOwnProperty("defaultEnumImplicit"))
            object.defaultEnumImplicit = options.enums === String ? $root.DefaultValuesExample.Color[message.defaultEnumImplicit] === undefined ? message.defaultEnumImplicit : $root.DefaultValuesExample.Color[message.defaultEnumImplicit] : message.defaultEnumImplicit;
        if (message.defaultMessage != null && message.hasOwnProperty("defaultMessage"))
            object.defaultMessage = $root.DefaultValuesExample.Inner.toObject(message.defaultMessage, options);
        return object;
    };

    /**
     * Converts this DefaultValuesExample to JSON.
     * @function toJSON
     * @memberof DefaultValuesExample
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    DefaultValuesExample.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for DefaultValuesExample
     * @function getTypeUrl
     * @memberof DefaultValuesExample
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    DefaultValuesExample.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/DefaultValuesExample";
    };

    /**
     * Color enum.
     * @name DefaultValuesExample.Color
     * @enum {number}
     * @property {number} RED=0 RED value
     * @property {number} GREEN=1 GREEN value
     * @property {number} BLUE=2 BLUE value
     * @property {number} MAGENTA=3 MAGENTA value
     */
    DefaultValuesExample.Color = (function() {
        const valuesById = {}, values = Object.create(valuesById);
        values[valuesById[0] = "RED"] = 0;
        values[valuesById[1] = "GREEN"] = 1;
        values[valuesById[2] = "BLUE"] = 2;
        values[valuesById[3] = "MAGENTA"] = 3;
        return values;
    })();

    DefaultValuesExample.Inner = (function() {

        /**
         * Properties of an Inner.
         * @memberof DefaultValuesExample
         * @interface IInner
         * @property {string|null} [note] Inner note
         * @property {number|null} [value] Inner value
         */

        /**
         * Constructs a new Inner.
         * @memberof DefaultValuesExample
         * @classdesc Represents an Inner.
         * @implements IInner
         * @constructor
         * @param {DefaultValuesExample.IInner=} [properties] Properties to set
         */
        function Inner(properties) {
            if (properties)
                for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                    if (properties[keys[i]] != null)
                        this[keys[i]] = properties[keys[i]];
        }

        /**
         * Inner note.
         * @member {string} note
         * @memberof DefaultValuesExample.Inner
         * @instance
         */
        Inner.prototype.note = "inner default text";

        /**
         * Inner value.
         * @member {number} value
         * @memberof DefaultValuesExample.Inner
         * @instance
         */
        Inner.prototype.value = 42;

        /**
         * Creates a new Inner instance using the specified properties.
         * @function create
         * @memberof DefaultValuesExample.Inner
         * @static
         * @param {DefaultValuesExample.IInner=} [properties] Properties to set
         * @returns {DefaultValuesExample.Inner} Inner instance
         */
        Inner.create = function create(properties) {
            return new Inner(properties);
        };

        /**
         * Encodes the specified Inner message. Does not implicitly {@link DefaultValuesExample.Inner.verify|verify} messages.
         * @function encode
         * @memberof DefaultValuesExample.Inner
         * @static
         * @param {DefaultValuesExample.IInner} message Inner message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        Inner.encode = function encode(message, writer) {
            if (!writer)
                writer = $Writer.create();
            if (message.note != null && Object.hasOwnProperty.call(message, "note"))
                writer.uint32(/* id 1, wireType 2 =*/10).string(message.note);
            if (message.value != null && Object.hasOwnProperty.call(message, "value"))
                writer.uint32(/* id 2, wireType 0 =*/16).int32(message.value);
            return writer;
        };

        /**
         * Encodes the specified Inner message, length delimited. Does not implicitly {@link DefaultValuesExample.Inner.verify|verify} messages.
         * @function encodeDelimited
         * @memberof DefaultValuesExample.Inner
         * @static
         * @param {DefaultValuesExample.IInner} message Inner message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        Inner.encodeDelimited = function encodeDelimited(message, writer) {
            return this.encode(message, writer).ldelim();
        };

        /**
         * Decodes an Inner message from the specified reader or buffer.
         * @function decode
         * @memberof DefaultValuesExample.Inner
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @param {number} [length] Message length if known beforehand
         * @returns {DefaultValuesExample.Inner} Inner
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        Inner.decode = function decode(reader, length, error) {
            if (!(reader instanceof $Reader))
                reader = $Reader.create(reader);
            let end = length === undefined ? reader.len : reader.pos + length, message = new $root.DefaultValuesExample.Inner();
            while (reader.pos < end) {
                let tag = reader.uint32();
                if (tag === error)
                    break;
                switch (tag >>> 3) {
                case 1: {
                        message.note = reader.string();
                        break;
                    }
                case 2: {
                        message.value = reader.int32();
                        break;
                    }
                default:
                    reader.skipType(tag & 7);
                    break;
                }
            }
            return message;
        };

        /**
         * Decodes an Inner message from the specified reader or buffer, length delimited.
         * @function decodeDelimited
         * @memberof DefaultValuesExample.Inner
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @returns {DefaultValuesExample.Inner} Inner
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        Inner.decodeDelimited = function decodeDelimited(reader) {
            if (!(reader instanceof $Reader))
                reader = new $Reader(reader);
            return this.decode(reader, reader.uint32());
        };

        /**
         * Verifies an Inner message.
         * @function verify
         * @memberof DefaultValuesExample.Inner
         * @static
         * @param {Object.<string,*>} message Plain object to verify
         * @returns {string|null} `null` if valid, otherwise the reason why it is not
         */
        Inner.verify = function verify(message) {
            if (typeof message !== "object" || message === null)
                return "object expected";
            if (message.note != null && message.hasOwnProperty("note"))
                if (!$util.isString(message.note))
                    return "note: string expected";
            if (message.value != null && message.hasOwnProperty("value"))
                if (!$util.isInteger(message.value))
                    return "value: integer expected";
            return null;
        };

        /**
         * Creates an Inner message from a plain object. Also converts values to their respective internal types.
         * @function fromObject
         * @memberof DefaultValuesExample.Inner
         * @static
         * @param {Object.<string,*>} object Plain object
         * @returns {DefaultValuesExample.Inner} Inner
         */
        Inner.fromObject = function fromObject(object) {
            if (object instanceof $root.DefaultValuesExample.Inner)
                return object;
            let message = new $root.DefaultValuesExample.Inner();
            if (object.note != null)
                message.note = String(object.note);
            if (object.value != null)
                message.value = object.value | 0;
            return message;
        };

        /**
         * Creates a plain object from an Inner message. Also converts values to other types if specified.
         * @function toObject
         * @memberof DefaultValuesExample.Inner
         * @static
         * @param {DefaultValuesExample.Inner} message Inner
         * @param {$protobuf.IConversionOptions} [options] Conversion options
         * @returns {Object.<string,*>} Plain object
         */
        Inner.toObject = function toObject(message, options) {
            if (!options)
                options = {};
            let object = {};
            if (options.defaults) {
                object.note = "inner default text";
                object.value = 42;
            }
            if (message.note != null && message.hasOwnProperty("note"))
                object.note = message.note;
            if (message.value != null && message.hasOwnProperty("value"))
                object.value = message.value;
            return object;
        };

        /**
         * Converts this Inner to JSON.
         * @function toJSON
         * @memberof DefaultValuesExample.Inner
         * @instance
         * @returns {Object.<string,*>} JSON object
         */
        Inner.prototype.toJSON = function toJSON() {
            return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
        };

        /**
         * Gets the default type url for Inner
         * @function getTypeUrl
         * @memberof DefaultValuesExample.Inner
         * @static
         * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns {string} The default type url
         */
        Inner.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
            if (typeUrlPrefix === undefined) {
                typeUrlPrefix = "type.googleapis.com";
            }
            return typeUrlPrefix + "/DefaultValuesExample.Inner";
        };

        return Inner;
    })();

    return DefaultValuesExample;
})();

/**
 * enum_test_pb2_enum enum.
 * @exports enum_test_pb2_enum
 * @enum {number}
 * @property {number} ENUM_TEST_PB2_UNKNOWN=0 ENUM_TEST_PB2_UNKNOWN value
 * @property {number} ENUM_TEST_PB2_ACTIVE=1 ENUM_TEST_PB2_ACTIVE value
 * @property {number} ENUM_TEST_PB2_INACTIVE=2 ENUM_TEST_PB2_INACTIVE value
 */
export const enum_test_pb2_enum = $root.enum_test_pb2_enum = (() => {
    const valuesById = {}, values = Object.create(valuesById);
    values[valuesById[0] = "ENUM_TEST_PB2_UNKNOWN"] = 0;
    values[valuesById[1] = "ENUM_TEST_PB2_ACTIVE"] = 1;
    values[valuesById[2] = "ENUM_TEST_PB2_INACTIVE"] = 2;
    return values;
})();

export const enum_test_pb2 = $root.enum_test_pb2 = (() => {

    /**
     * Properties of an enum_test_pb2.
     * @exports Ienum_test_pb2
     * @interface Ienum_test_pb2
     * @property {enum_test_pb2_enum} requiredIntegerEnum enum_test_pb2 requiredIntegerEnum
     */

    /**
     * Constructs a new enum_test_pb2.
     * @exports enum_test_pb2
     * @classdesc Represents an enum_test_pb2.
     * @implements Ienum_test_pb2
     * @constructor
     * @param {Ienum_test_pb2=} [properties] Properties to set
     */
    function enum_test_pb2(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * enum_test_pb2 requiredIntegerEnum.
     * @member {enum_test_pb2_enum} requiredIntegerEnum
     * @memberof enum_test_pb2
     * @instance
     */
    enum_test_pb2.prototype.requiredIntegerEnum = 0;

    /**
     * Creates a new enum_test_pb2 instance using the specified properties.
     * @function create
     * @memberof enum_test_pb2
     * @static
     * @param {Ienum_test_pb2=} [properties] Properties to set
     * @returns {enum_test_pb2} enum_test_pb2 instance
     */
    enum_test_pb2.create = function create(properties) {
        return new enum_test_pb2(properties);
    };

    /**
     * Encodes the specified enum_test_pb2 message. Does not implicitly {@link enum_test_pb2.verify|verify} messages.
     * @function encode
     * @memberof enum_test_pb2
     * @static
     * @param {Ienum_test_pb2} message enum_test_pb2 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    enum_test_pb2.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        writer.uint32(/* id 1, wireType 0 =*/8).int32(message.requiredIntegerEnum);
        return writer;
    };

    /**
     * Encodes the specified enum_test_pb2 message, length delimited. Does not implicitly {@link enum_test_pb2.verify|verify} messages.
     * @function encodeDelimited
     * @memberof enum_test_pb2
     * @static
     * @param {Ienum_test_pb2} message enum_test_pb2 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    enum_test_pb2.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes an enum_test_pb2 message from the specified reader or buffer.
     * @function decode
     * @memberof enum_test_pb2
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {enum_test_pb2} enum_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    enum_test_pb2.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.enum_test_pb2();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.requiredIntegerEnum = reader.int32();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        if (!message.hasOwnProperty("requiredIntegerEnum"))
            throw $util.ProtocolError("missing required 'requiredIntegerEnum'", { instance: message });
        return message;
    };

    /**
     * Decodes an enum_test_pb2 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof enum_test_pb2
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {enum_test_pb2} enum_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    enum_test_pb2.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies an enum_test_pb2 message.
     * @function verify
     * @memberof enum_test_pb2
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    enum_test_pb2.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        switch (message.requiredIntegerEnum) {
        default:
            return "requiredIntegerEnum: enum value expected";
        case 0:
        case 1:
        case 2:
            break;
        }
        return null;
    };

    /**
     * Creates an enum_test_pb2 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof enum_test_pb2
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {enum_test_pb2} enum_test_pb2
     */
    enum_test_pb2.fromObject = function fromObject(object) {
        if (object instanceof $root.enum_test_pb2)
            return object;
        let message = new $root.enum_test_pb2();
        switch (object.requiredIntegerEnum) {
        default:
            if (typeof object.requiredIntegerEnum === "number") {
                message.requiredIntegerEnum = object.requiredIntegerEnum;
                break;
            }
            break;
        case "ENUM_TEST_PB2_UNKNOWN":
        case 0:
            message.requiredIntegerEnum = 0;
            break;
        case "ENUM_TEST_PB2_ACTIVE":
        case 1:
            message.requiredIntegerEnum = 1;
            break;
        case "ENUM_TEST_PB2_INACTIVE":
        case 2:
            message.requiredIntegerEnum = 2;
            break;
        }
        return message;
    };

    /**
     * Creates a plain object from an enum_test_pb2 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof enum_test_pb2
     * @static
     * @param {enum_test_pb2} message enum_test_pb2
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    enum_test_pb2.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults)
            object.requiredIntegerEnum = options.enums === String ? "ENUM_TEST_PB2_UNKNOWN" : 0;
        if (message.requiredIntegerEnum != null && message.hasOwnProperty("requiredIntegerEnum"))
            object.requiredIntegerEnum = options.enums === String ? $root.enum_test_pb2_enum[message.requiredIntegerEnum] === undefined ? message.requiredIntegerEnum : $root.enum_test_pb2_enum[message.requiredIntegerEnum] : message.requiredIntegerEnum;
        return object;
    };

    /**
     * Converts this enum_test_pb2 to JSON.
     * @function toJSON
     * @memberof enum_test_pb2
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    enum_test_pb2.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for enum_test_pb2
     * @function getTypeUrl
     * @memberof enum_test_pb2
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    enum_test_pb2.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/enum_test_pb2";
    };

    return enum_test_pb2;
})();

/**
 * enum_test_pb3_enum enum.
 * @exports enum_test_pb3_enum
 * @enum {number}
 * @property {number} ENUM_TEST_PB3_UNKNOWN=0 ENUM_TEST_PB3_UNKNOWN value
 * @property {number} ENUM_TEST_PB3_ACTIVE=1 ENUM_TEST_PB3_ACTIVE value
 * @property {number} ENUM_TEST_PB3_INACTIVE=2 ENUM_TEST_PB3_INACTIVE value
 */
export const enum_test_pb3_enum = $root.enum_test_pb3_enum = (() => {
    const valuesById = {}, values = Object.create(valuesById);
    values[valuesById[0] = "ENUM_TEST_PB3_UNKNOWN"] = 0;
    values[valuesById[1] = "ENUM_TEST_PB3_ACTIVE"] = 1;
    values[valuesById[2] = "ENUM_TEST_PB3_INACTIVE"] = 2;
    return values;
})();

export const enum_test_pb3 = $root.enum_test_pb3 = (() => {

    /**
     * Properties of an enum_test_pb3.
     * @exports Ienum_test_pb3
     * @interface Ienum_test_pb3
     * @property {enum_test_pb3_enum|null} [singularIntegerEnum] enum_test_pb3 singularIntegerEnum
     * @property {enum_test_pb3_enum|null} [optionalIntegerEnum] enum_test_pb3 optionalIntegerEnum
     * @property {Array.<enum_test_pb3_enum>|null} [repeatedIntegerEnum] enum_test_pb3 repeatedIntegerEnum
     * @property {enum_test_pb3.inner_enum|null} [innerEnum_] enum_test_pb3 innerEnum_
     */

    /**
     * Constructs a new enum_test_pb3.
     * @exports enum_test_pb3
     * @classdesc Represents an enum_test_pb3.
     * @implements Ienum_test_pb3
     * @constructor
     * @param {Ienum_test_pb3=} [properties] Properties to set
     */
    function enum_test_pb3(properties) {
        this.repeatedIntegerEnum = [];
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * enum_test_pb3 singularIntegerEnum.
     * @member {enum_test_pb3_enum} singularIntegerEnum
     * @memberof enum_test_pb3
     * @instance
     */
    enum_test_pb3.prototype.singularIntegerEnum = 0;

    /**
     * enum_test_pb3 optionalIntegerEnum.
     * @member {enum_test_pb3_enum|null|undefined} optionalIntegerEnum
     * @memberof enum_test_pb3
     * @instance
     */
    enum_test_pb3.prototype.optionalIntegerEnum = null;

    /**
     * enum_test_pb3 repeatedIntegerEnum.
     * @member {Array.<enum_test_pb3_enum>} repeatedIntegerEnum
     * @memberof enum_test_pb3
     * @instance
     */
    enum_test_pb3.prototype.repeatedIntegerEnum = $util.emptyArray;

    /**
     * enum_test_pb3 innerEnum_.
     * @member {enum_test_pb3.inner_enum} innerEnum_
     * @memberof enum_test_pb3
     * @instance
     */
    enum_test_pb3.prototype.innerEnum_ = 0;

    // OneOf field names bound to virtual getters and setters
    let $oneOfFields;

    /**
     * enum_test_pb3 _optionalIntegerEnum.
     * @member {"optionalIntegerEnum"|undefined} _optionalIntegerEnum
     * @memberof enum_test_pb3
     * @instance
     */
    Object.defineProperty(enum_test_pb3.prototype, "_optionalIntegerEnum", {
        get: $util.oneOfGetter($oneOfFields = ["optionalIntegerEnum"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * Creates a new enum_test_pb3 instance using the specified properties.
     * @function create
     * @memberof enum_test_pb3
     * @static
     * @param {Ienum_test_pb3=} [properties] Properties to set
     * @returns {enum_test_pb3} enum_test_pb3 instance
     */
    enum_test_pb3.create = function create(properties) {
        return new enum_test_pb3(properties);
    };

    /**
     * Encodes the specified enum_test_pb3 message. Does not implicitly {@link enum_test_pb3.verify|verify} messages.
     * @function encode
     * @memberof enum_test_pb3
     * @static
     * @param {Ienum_test_pb3} message enum_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    enum_test_pb3.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.singularIntegerEnum != null && Object.hasOwnProperty.call(message, "singularIntegerEnum"))
            writer.uint32(/* id 1, wireType 0 =*/8).int32(message.singularIntegerEnum);
        if (message.optionalIntegerEnum != null && Object.hasOwnProperty.call(message, "optionalIntegerEnum"))
            writer.uint32(/* id 2, wireType 0 =*/16).int32(message.optionalIntegerEnum);
        if (message.repeatedIntegerEnum != null && message.repeatedIntegerEnum.length) {
            writer.uint32(/* id 3, wireType 2 =*/26).fork();
            for (let i = 0; i < message.repeatedIntegerEnum.length; ++i)
                writer.int32(message.repeatedIntegerEnum[i]);
            writer.ldelim();
        }
        if (message.innerEnum_ != null && Object.hasOwnProperty.call(message, "innerEnum_"))
            writer.uint32(/* id 4, wireType 0 =*/32).int32(message.innerEnum_);
        return writer;
    };

    /**
     * Encodes the specified enum_test_pb3 message, length delimited. Does not implicitly {@link enum_test_pb3.verify|verify} messages.
     * @function encodeDelimited
     * @memberof enum_test_pb3
     * @static
     * @param {Ienum_test_pb3} message enum_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    enum_test_pb3.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes an enum_test_pb3 message from the specified reader or buffer.
     * @function decode
     * @memberof enum_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {enum_test_pb3} enum_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    enum_test_pb3.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.enum_test_pb3();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.singularIntegerEnum = reader.int32();
                    break;
                }
            case 2: {
                    message.optionalIntegerEnum = reader.int32();
                    break;
                }
            case 3: {
                    if (!(message.repeatedIntegerEnum && message.repeatedIntegerEnum.length))
                        message.repeatedIntegerEnum = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedIntegerEnum.push(reader.int32());
                    } else
                        message.repeatedIntegerEnum.push(reader.int32());
                    break;
                }
            case 4: {
                    message.innerEnum_ = reader.int32();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes an enum_test_pb3 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof enum_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {enum_test_pb3} enum_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    enum_test_pb3.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies an enum_test_pb3 message.
     * @function verify
     * @memberof enum_test_pb3
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    enum_test_pb3.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        let properties = {};
        if (message.singularIntegerEnum != null && message.hasOwnProperty("singularIntegerEnum"))
            switch (message.singularIntegerEnum) {
            default:
                return "singularIntegerEnum: enum value expected";
            case 0:
            case 1:
            case 2:
                break;
            }
        if (message.optionalIntegerEnum != null && message.hasOwnProperty("optionalIntegerEnum")) {
            properties._optionalIntegerEnum = 1;
            switch (message.optionalIntegerEnum) {
            default:
                return "optionalIntegerEnum: enum value expected";
            case 0:
            case 1:
            case 2:
                break;
            }
        }
        if (message.repeatedIntegerEnum != null && message.hasOwnProperty("repeatedIntegerEnum")) {
            if (!Array.isArray(message.repeatedIntegerEnum))
                return "repeatedIntegerEnum: array expected";
            for (let i = 0; i < message.repeatedIntegerEnum.length; ++i)
                switch (message.repeatedIntegerEnum[i]) {
                default:
                    return "repeatedIntegerEnum: enum value[] expected";
                case 0:
                case 1:
                case 2:
                    break;
                }
        }
        if (message.innerEnum_ != null && message.hasOwnProperty("innerEnum_"))
            switch (message.innerEnum_) {
            default:
                return "innerEnum_: enum value expected";
            case 0:
            case 1:
            case 2:
            case 3:
                break;
            }
        return null;
    };

    /**
     * Creates an enum_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof enum_test_pb3
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {enum_test_pb3} enum_test_pb3
     */
    enum_test_pb3.fromObject = function fromObject(object) {
        if (object instanceof $root.enum_test_pb3)
            return object;
        let message = new $root.enum_test_pb3();
        switch (object.singularIntegerEnum) {
        default:
            if (typeof object.singularIntegerEnum === "number") {
                message.singularIntegerEnum = object.singularIntegerEnum;
                break;
            }
            break;
        case "ENUM_TEST_PB3_UNKNOWN":
        case 0:
            message.singularIntegerEnum = 0;
            break;
        case "ENUM_TEST_PB3_ACTIVE":
        case 1:
            message.singularIntegerEnum = 1;
            break;
        case "ENUM_TEST_PB3_INACTIVE":
        case 2:
            message.singularIntegerEnum = 2;
            break;
        }
        switch (object.optionalIntegerEnum) {
        default:
            if (typeof object.optionalIntegerEnum === "number") {
                message.optionalIntegerEnum = object.optionalIntegerEnum;
                break;
            }
            break;
        case "ENUM_TEST_PB3_UNKNOWN":
        case 0:
            message.optionalIntegerEnum = 0;
            break;
        case "ENUM_TEST_PB3_ACTIVE":
        case 1:
            message.optionalIntegerEnum = 1;
            break;
        case "ENUM_TEST_PB3_INACTIVE":
        case 2:
            message.optionalIntegerEnum = 2;
            break;
        }
        if (object.repeatedIntegerEnum) {
            if (!Array.isArray(object.repeatedIntegerEnum))
                throw TypeError(".enum_test_pb3.repeatedIntegerEnum: array expected");
            message.repeatedIntegerEnum = [];
            for (let i = 0; i < object.repeatedIntegerEnum.length; ++i)
                switch (object.repeatedIntegerEnum[i]) {
                default:
                    if (typeof object.repeatedIntegerEnum[i] === "number") {
                        message.repeatedIntegerEnum[i] = object.repeatedIntegerEnum[i];
                        break;
                    }
                case "ENUM_TEST_PB3_UNKNOWN":
                case 0:
                    message.repeatedIntegerEnum[i] = 0;
                    break;
                case "ENUM_TEST_PB3_ACTIVE":
                case 1:
                    message.repeatedIntegerEnum[i] = 1;
                    break;
                case "ENUM_TEST_PB3_INACTIVE":
                case 2:
                    message.repeatedIntegerEnum[i] = 2;
                    break;
                }
        }
        switch (object.innerEnum_) {
        default:
            if (typeof object.innerEnum_ === "number") {
                message.innerEnum_ = object.innerEnum_;
                break;
            }
            break;
        case "inner_enum_UNKNOWN":
        case 0:
            message.innerEnum_ = 0;
            break;
        case "inner_enum_ACTIVE":
        case 1:
            message.innerEnum_ = 1;
            break;
        case "inner_enum_INACTIVE":
        case 2:
            message.innerEnum_ = 2;
            break;
        case "inner_enum_INACTIVE2":
        case 3:
            message.innerEnum_ = 3;
            break;
        }
        return message;
    };

    /**
     * Creates a plain object from an enum_test_pb3 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof enum_test_pb3
     * @static
     * @param {enum_test_pb3} message enum_test_pb3
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    enum_test_pb3.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.arrays || options.defaults)
            object.repeatedIntegerEnum = [];
        if (options.defaults) {
            object.singularIntegerEnum = options.enums === String ? "ENUM_TEST_PB3_UNKNOWN" : 0;
            object.innerEnum_ = options.enums === String ? "inner_enum_UNKNOWN" : 0;
        }
        if (message.singularIntegerEnum != null && message.hasOwnProperty("singularIntegerEnum"))
            object.singularIntegerEnum = options.enums === String ? $root.enum_test_pb3_enum[message.singularIntegerEnum] === undefined ? message.singularIntegerEnum : $root.enum_test_pb3_enum[message.singularIntegerEnum] : message.singularIntegerEnum;
        if (message.optionalIntegerEnum != null && message.hasOwnProperty("optionalIntegerEnum")) {
            object.optionalIntegerEnum = options.enums === String ? $root.enum_test_pb3_enum[message.optionalIntegerEnum] === undefined ? message.optionalIntegerEnum : $root.enum_test_pb3_enum[message.optionalIntegerEnum] : message.optionalIntegerEnum;
            if (options.oneofs)
                object._optionalIntegerEnum = "optionalIntegerEnum";
        }
        if (message.repeatedIntegerEnum && message.repeatedIntegerEnum.length) {
            object.repeatedIntegerEnum = [];
            for (let j = 0; j < message.repeatedIntegerEnum.length; ++j)
                object.repeatedIntegerEnum[j] = options.enums === String ? $root.enum_test_pb3_enum[message.repeatedIntegerEnum[j]] === undefined ? message.repeatedIntegerEnum[j] : $root.enum_test_pb3_enum[message.repeatedIntegerEnum[j]] : message.repeatedIntegerEnum[j];
        }
        if (message.innerEnum_ != null && message.hasOwnProperty("innerEnum_"))
            object.innerEnum_ = options.enums === String ? $root.enum_test_pb3.inner_enum[message.innerEnum_] === undefined ? message.innerEnum_ : $root.enum_test_pb3.inner_enum[message.innerEnum_] : message.innerEnum_;
        return object;
    };

    /**
     * Converts this enum_test_pb3 to JSON.
     * @function toJSON
     * @memberof enum_test_pb3
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    enum_test_pb3.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for enum_test_pb3
     * @function getTypeUrl
     * @memberof enum_test_pb3
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    enum_test_pb3.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/enum_test_pb3";
    };

    /**
     * inner_enum enum.
     * @name enum_test_pb3.inner_enum
     * @enum {number}
     * @property {number} inner_enum_UNKNOWN=0 inner_enum_UNKNOWN value
     * @property {number} inner_enum_ACTIVE=1 inner_enum_ACTIVE value
     * @property {number} inner_enum_INACTIVE=2 inner_enum_INACTIVE value
     * @property {number} inner_enum_INACTIVE2=3 inner_enum_INACTIVE2 value
     */
    enum_test_pb3.inner_enum = (function() {
        const valuesById = {}, values = Object.create(valuesById);
        values[valuesById[0] = "inner_enum_UNKNOWN"] = 0;
        values[valuesById[1] = "inner_enum_ACTIVE"] = 1;
        values[valuesById[2] = "inner_enum_INACTIVE"] = 2;
        values[valuesById[3] = "inner_enum_INACTIVE2"] = 3;
        return values;
    })();

    return enum_test_pb3;
})();

export const string = $root.string = (() => {

    /**
     * Namespace string.
     * @exports string
     * @namespace
     */
    const string = {};

    string.keywords_test_pb3_outer_message = (function() {

        /**
         * Properties of a keywords_test_pb3_outer_message.
         * @memberof string
         * @interface Ikeywords_test_pb3_outer_message
         * @property {string|null} [content] keywords_test_pb3_outer_message content
         */

        /**
         * Constructs a new keywords_test_pb3_outer_message.
         * @memberof string
         * @classdesc Represents a keywords_test_pb3_outer_message.
         * @implements Ikeywords_test_pb3_outer_message
         * @constructor
         * @param {string.Ikeywords_test_pb3_outer_message=} [properties] Properties to set
         */
        function keywords_test_pb3_outer_message(properties) {
            if (properties)
                for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                    if (properties[keys[i]] != null)
                        this[keys[i]] = properties[keys[i]];
        }

        /**
         * keywords_test_pb3_outer_message content.
         * @member {string} content
         * @memberof string.keywords_test_pb3_outer_message
         * @instance
         */
        keywords_test_pb3_outer_message.prototype.content = "";

        /**
         * Creates a new keywords_test_pb3_outer_message instance using the specified properties.
         * @function create
         * @memberof string.keywords_test_pb3_outer_message
         * @static
         * @param {string.Ikeywords_test_pb3_outer_message=} [properties] Properties to set
         * @returns {string.keywords_test_pb3_outer_message} keywords_test_pb3_outer_message instance
         */
        keywords_test_pb3_outer_message.create = function create(properties) {
            return new keywords_test_pb3_outer_message(properties);
        };

        /**
         * Encodes the specified keywords_test_pb3_outer_message message. Does not implicitly {@link string.keywords_test_pb3_outer_message.verify|verify} messages.
         * @function encode
         * @memberof string.keywords_test_pb3_outer_message
         * @static
         * @param {string.Ikeywords_test_pb3_outer_message} message keywords_test_pb3_outer_message message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        keywords_test_pb3_outer_message.encode = function encode(message, writer) {
            if (!writer)
                writer = $Writer.create();
            if (message.content != null && Object.hasOwnProperty.call(message, "content"))
                writer.uint32(/* id 1, wireType 2 =*/10).string(message.content);
            return writer;
        };

        /**
         * Encodes the specified keywords_test_pb3_outer_message message, length delimited. Does not implicitly {@link string.keywords_test_pb3_outer_message.verify|verify} messages.
         * @function encodeDelimited
         * @memberof string.keywords_test_pb3_outer_message
         * @static
         * @param {string.Ikeywords_test_pb3_outer_message} message keywords_test_pb3_outer_message message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        keywords_test_pb3_outer_message.encodeDelimited = function encodeDelimited(message, writer) {
            return this.encode(message, writer).ldelim();
        };

        /**
         * Decodes a keywords_test_pb3_outer_message message from the specified reader or buffer.
         * @function decode
         * @memberof string.keywords_test_pb3_outer_message
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @param {number} [length] Message length if known beforehand
         * @returns {string.keywords_test_pb3_outer_message} keywords_test_pb3_outer_message
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        keywords_test_pb3_outer_message.decode = function decode(reader, length, error) {
            if (!(reader instanceof $Reader))
                reader = $Reader.create(reader);
            let end = length === undefined ? reader.len : reader.pos + length, message = new $root.string.keywords_test_pb3_outer_message();
            while (reader.pos < end) {
                let tag = reader.uint32();
                if (tag === error)
                    break;
                switch (tag >>> 3) {
                case 1: {
                        message.content = reader.string();
                        break;
                    }
                default:
                    reader.skipType(tag & 7);
                    break;
                }
            }
            return message;
        };

        /**
         * Decodes a keywords_test_pb3_outer_message message from the specified reader or buffer, length delimited.
         * @function decodeDelimited
         * @memberof string.keywords_test_pb3_outer_message
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @returns {string.keywords_test_pb3_outer_message} keywords_test_pb3_outer_message
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        keywords_test_pb3_outer_message.decodeDelimited = function decodeDelimited(reader) {
            if (!(reader instanceof $Reader))
                reader = new $Reader(reader);
            return this.decode(reader, reader.uint32());
        };

        /**
         * Verifies a keywords_test_pb3_outer_message message.
         * @function verify
         * @memberof string.keywords_test_pb3_outer_message
         * @static
         * @param {Object.<string,*>} message Plain object to verify
         * @returns {string|null} `null` if valid, otherwise the reason why it is not
         */
        keywords_test_pb3_outer_message.verify = function verify(message) {
            if (typeof message !== "object" || message === null)
                return "object expected";
            if (message.content != null && message.hasOwnProperty("content"))
                if (!$util.isString(message.content))
                    return "content: string expected";
            return null;
        };

        /**
         * Creates a keywords_test_pb3_outer_message message from a plain object. Also converts values to their respective internal types.
         * @function fromObject
         * @memberof string.keywords_test_pb3_outer_message
         * @static
         * @param {Object.<string,*>} object Plain object
         * @returns {string.keywords_test_pb3_outer_message} keywords_test_pb3_outer_message
         */
        keywords_test_pb3_outer_message.fromObject = function fromObject(object) {
            if (object instanceof $root.string.keywords_test_pb3_outer_message)
                return object;
            let message = new $root.string.keywords_test_pb3_outer_message();
            if (object.content != null)
                message.content = String(object.content);
            return message;
        };

        /**
         * Creates a plain object from a keywords_test_pb3_outer_message message. Also converts values to other types if specified.
         * @function toObject
         * @memberof string.keywords_test_pb3_outer_message
         * @static
         * @param {string.keywords_test_pb3_outer_message} message keywords_test_pb3_outer_message
         * @param {$protobuf.IConversionOptions} [options] Conversion options
         * @returns {Object.<string,*>} Plain object
         */
        keywords_test_pb3_outer_message.toObject = function toObject(message, options) {
            if (!options)
                options = {};
            let object = {};
            if (options.defaults)
                object.content = "";
            if (message.content != null && message.hasOwnProperty("content"))
                object.content = message.content;
            return object;
        };

        /**
         * Converts this keywords_test_pb3_outer_message to JSON.
         * @function toJSON
         * @memberof string.keywords_test_pb3_outer_message
         * @instance
         * @returns {Object.<string,*>} JSON object
         */
        keywords_test_pb3_outer_message.prototype.toJSON = function toJSON() {
            return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
        };

        /**
         * Gets the default type url for keywords_test_pb3_outer_message
         * @function getTypeUrl
         * @memberof string.keywords_test_pb3_outer_message
         * @static
         * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns {string} The default type url
         */
        keywords_test_pb3_outer_message.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
            if (typeUrlPrefix === undefined) {
                typeUrlPrefix = "type.googleapis.com";
            }
            return typeUrlPrefix + "/string.keywords_test_pb3_outer_message";
        };

        return keywords_test_pb3_outer_message;
    })();

    string.keywords_test_pb3 = (function() {

        /**
         * Properties of a keywords_test_pb3.
         * @memberof string
         * @interface Ikeywords_test_pb3
         * @property {string|null} [string] keywords_test_pb3 string
         */

        /**
         * Constructs a new keywords_test_pb3.
         * @memberof string
         * @classdesc Represents a keywords_test_pb3.
         * @implements Ikeywords_test_pb3
         * @constructor
         * @param {string.Ikeywords_test_pb3=} [properties] Properties to set
         */
        function keywords_test_pb3(properties) {
            if (properties)
                for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                    if (properties[keys[i]] != null)
                        this[keys[i]] = properties[keys[i]];
        }

        /**
         * keywords_test_pb3 string.
         * @member {string} string
         * @memberof string.keywords_test_pb3
         * @instance
         */
        keywords_test_pb3.prototype.string = "";

        /**
         * Creates a new keywords_test_pb3 instance using the specified properties.
         * @function create
         * @memberof string.keywords_test_pb3
         * @static
         * @param {string.Ikeywords_test_pb3=} [properties] Properties to set
         * @returns {string.keywords_test_pb3} keywords_test_pb3 instance
         */
        keywords_test_pb3.create = function create(properties) {
            return new keywords_test_pb3(properties);
        };

        /**
         * Encodes the specified keywords_test_pb3 message. Does not implicitly {@link string.keywords_test_pb3.verify|verify} messages.
         * @function encode
         * @memberof string.keywords_test_pb3
         * @static
         * @param {string.Ikeywords_test_pb3} message keywords_test_pb3 message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        keywords_test_pb3.encode = function encode(message, writer) {
            if (!writer)
                writer = $Writer.create();
            if (message.string != null && Object.hasOwnProperty.call(message, "string"))
                writer.uint32(/* id 1, wireType 2 =*/10).string(message.string);
            return writer;
        };

        /**
         * Encodes the specified keywords_test_pb3 message, length delimited. Does not implicitly {@link string.keywords_test_pb3.verify|verify} messages.
         * @function encodeDelimited
         * @memberof string.keywords_test_pb3
         * @static
         * @param {string.Ikeywords_test_pb3} message keywords_test_pb3 message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        keywords_test_pb3.encodeDelimited = function encodeDelimited(message, writer) {
            return this.encode(message, writer).ldelim();
        };

        /**
         * Decodes a keywords_test_pb3 message from the specified reader or buffer.
         * @function decode
         * @memberof string.keywords_test_pb3
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @param {number} [length] Message length if known beforehand
         * @returns {string.keywords_test_pb3} keywords_test_pb3
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        keywords_test_pb3.decode = function decode(reader, length, error) {
            if (!(reader instanceof $Reader))
                reader = $Reader.create(reader);
            let end = length === undefined ? reader.len : reader.pos + length, message = new $root.string.keywords_test_pb3();
            while (reader.pos < end) {
                let tag = reader.uint32();
                if (tag === error)
                    break;
                switch (tag >>> 3) {
                case 1: {
                        message.string = reader.string();
                        break;
                    }
                default:
                    reader.skipType(tag & 7);
                    break;
                }
            }
            return message;
        };

        /**
         * Decodes a keywords_test_pb3 message from the specified reader or buffer, length delimited.
         * @function decodeDelimited
         * @memberof string.keywords_test_pb3
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @returns {string.keywords_test_pb3} keywords_test_pb3
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        keywords_test_pb3.decodeDelimited = function decodeDelimited(reader) {
            if (!(reader instanceof $Reader))
                reader = new $Reader(reader);
            return this.decode(reader, reader.uint32());
        };

        /**
         * Verifies a keywords_test_pb3 message.
         * @function verify
         * @memberof string.keywords_test_pb3
         * @static
         * @param {Object.<string,*>} message Plain object to verify
         * @returns {string|null} `null` if valid, otherwise the reason why it is not
         */
        keywords_test_pb3.verify = function verify(message) {
            if (typeof message !== "object" || message === null)
                return "object expected";
            if (message.string != null && message.hasOwnProperty("string"))
                if (!$util.isString(message.string))
                    return "string: string expected";
            return null;
        };

        /**
         * Creates a keywords_test_pb3 message from a plain object. Also converts values to their respective internal types.
         * @function fromObject
         * @memberof string.keywords_test_pb3
         * @static
         * @param {Object.<string,*>} object Plain object
         * @returns {string.keywords_test_pb3} keywords_test_pb3
         */
        keywords_test_pb3.fromObject = function fromObject(object) {
            if (object instanceof $root.string.keywords_test_pb3)
                return object;
            let message = new $root.string.keywords_test_pb3();
            if (object.string != null)
                message.string = String(object.string);
            return message;
        };

        /**
         * Creates a plain object from a keywords_test_pb3 message. Also converts values to other types if specified.
         * @function toObject
         * @memberof string.keywords_test_pb3
         * @static
         * @param {string.keywords_test_pb3} message keywords_test_pb3
         * @param {$protobuf.IConversionOptions} [options] Conversion options
         * @returns {Object.<string,*>} Plain object
         */
        keywords_test_pb3.toObject = function toObject(message, options) {
            if (!options)
                options = {};
            let object = {};
            if (options.defaults)
                object.string = "";
            if (message.string != null && message.hasOwnProperty("string"))
                object.string = message.string;
            return object;
        };

        /**
         * Converts this keywords_test_pb3 to JSON.
         * @function toJSON
         * @memberof string.keywords_test_pb3
         * @instance
         * @returns {Object.<string,*>} JSON object
         */
        keywords_test_pb3.prototype.toJSON = function toJSON() {
            return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
        };

        /**
         * Gets the default type url for keywords_test_pb3
         * @function getTypeUrl
         * @memberof string.keywords_test_pb3
         * @static
         * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns {string} The default type url
         */
        keywords_test_pb3.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
            if (typeUrlPrefix === undefined) {
                typeUrlPrefix = "type.googleapis.com";
            }
            return typeUrlPrefix + "/string.keywords_test_pb3";
        };

        return keywords_test_pb3;
    })();

    string.string = (function() {

        /**
         * Properties of a string.
         * @memberof string
         * @interface Istring
         * @property {string|null} [string] string string
         * @property {string.Ikeywords_test_pb3_outer_message|null} [outerMessage] string outerMessage
         * @property {string.string.Ikeywords_test_pb3_inner_message|null} [innerMessage] string innerMessage
         */

        /**
         * Constructs a new string.
         * @memberof string
         * @classdesc Represents a string.
         * @implements Istring
         * @constructor
         * @param {string.Istring=} [properties] Properties to set
         */
        function string(properties) {
            if (properties)
                for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                    if (properties[keys[i]] != null)
                        this[keys[i]] = properties[keys[i]];
        }

        /**
         * string string.
         * @member {string} string
         * @memberof string.string
         * @instance
         */
        string.prototype.string = "";

        /**
         * string outerMessage.
         * @member {string.Ikeywords_test_pb3_outer_message|null|undefined} outerMessage
         * @memberof string.string
         * @instance
         */
        string.prototype.outerMessage = null;

        /**
         * string innerMessage.
         * @member {string.string.Ikeywords_test_pb3_inner_message|null|undefined} innerMessage
         * @memberof string.string
         * @instance
         */
        string.prototype.innerMessage = null;

        /**
         * Creates a new string instance using the specified properties.
         * @function create
         * @memberof string.string
         * @static
         * @param {string.Istring=} [properties] Properties to set
         * @returns {string.string} string instance
         */
        string.create = function create(properties) {
            return new string(properties);
        };

        /**
         * Encodes the specified string message. Does not implicitly {@link string.string.verify|verify} messages.
         * @function encode
         * @memberof string.string
         * @static
         * @param {string.Istring} message string message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        string.encode = function encode(message, writer) {
            if (!writer)
                writer = $Writer.create();
            if (message.string != null && Object.hasOwnProperty.call(message, "string"))
                writer.uint32(/* id 1, wireType 2 =*/10).string(message.string);
            if (message.outerMessage != null && Object.hasOwnProperty.call(message, "outerMessage"))
                $root.string.keywords_test_pb3_outer_message.encode(message.outerMessage, writer.uint32(/* id 2, wireType 2 =*/18).fork()).ldelim();
            if (message.innerMessage != null && Object.hasOwnProperty.call(message, "innerMessage"))
                $root.string.string.keywords_test_pb3_inner_message.encode(message.innerMessage, writer.uint32(/* id 3, wireType 2 =*/26).fork()).ldelim();
            return writer;
        };

        /**
         * Encodes the specified string message, length delimited. Does not implicitly {@link string.string.verify|verify} messages.
         * @function encodeDelimited
         * @memberof string.string
         * @static
         * @param {string.Istring} message string message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        string.encodeDelimited = function encodeDelimited(message, writer) {
            return this.encode(message, writer).ldelim();
        };

        /**
         * Decodes a string message from the specified reader or buffer.
         * @function decode
         * @memberof string.string
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @param {number} [length] Message length if known beforehand
         * @returns {string.string} string
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        string.decode = function decode(reader, length, error) {
            if (!(reader instanceof $Reader))
                reader = $Reader.create(reader);
            let end = length === undefined ? reader.len : reader.pos + length, message = new $root.string.string();
            while (reader.pos < end) {
                let tag = reader.uint32();
                if (tag === error)
                    break;
                switch (tag >>> 3) {
                case 1: {
                        message.string = reader.string();
                        break;
                    }
                case 2: {
                        message.outerMessage = $root.string.keywords_test_pb3_outer_message.decode(reader, reader.uint32());
                        break;
                    }
                case 3: {
                        message.innerMessage = $root.string.string.keywords_test_pb3_inner_message.decode(reader, reader.uint32());
                        break;
                    }
                default:
                    reader.skipType(tag & 7);
                    break;
                }
            }
            return message;
        };

        /**
         * Decodes a string message from the specified reader or buffer, length delimited.
         * @function decodeDelimited
         * @memberof string.string
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @returns {string.string} string
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        string.decodeDelimited = function decodeDelimited(reader) {
            if (!(reader instanceof $Reader))
                reader = new $Reader(reader);
            return this.decode(reader, reader.uint32());
        };

        /**
         * Verifies a string message.
         * @function verify
         * @memberof string.string
         * @static
         * @param {Object.<string,*>} message Plain object to verify
         * @returns {string|null} `null` if valid, otherwise the reason why it is not
         */
        string.verify = function verify(message) {
            if (typeof message !== "object" || message === null)
                return "object expected";
            if (message.string != null && message.hasOwnProperty("string"))
                if (!$util.isString(message.string))
                    return "string: string expected";
            if (message.outerMessage != null && message.hasOwnProperty("outerMessage")) {
                let error = $root.string.keywords_test_pb3_outer_message.verify(message.outerMessage);
                if (error)
                    return "outerMessage." + error;
            }
            if (message.innerMessage != null && message.hasOwnProperty("innerMessage")) {
                let error = $root.string.string.keywords_test_pb3_inner_message.verify(message.innerMessage);
                if (error)
                    return "innerMessage." + error;
            }
            return null;
        };

        /**
         * Creates a string message from a plain object. Also converts values to their respective internal types.
         * @function fromObject
         * @memberof string.string
         * @static
         * @param {Object.<string,*>} object Plain object
         * @returns {string.string} string
         */
        string.fromObject = function fromObject(object) {
            if (object instanceof $root.string.string)
                return object;
            let message = new $root.string.string();
            if (object.string != null)
                message.string = String(object.string);
            if (object.outerMessage != null) {
                if (typeof object.outerMessage !== "object")
                    throw TypeError(".string.string.outerMessage: object expected");
                message.outerMessage = $root.string.keywords_test_pb3_outer_message.fromObject(object.outerMessage);
            }
            if (object.innerMessage != null) {
                if (typeof object.innerMessage !== "object")
                    throw TypeError(".string.string.innerMessage: object expected");
                message.innerMessage = $root.string.string.keywords_test_pb3_inner_message.fromObject(object.innerMessage);
            }
            return message;
        };

        /**
         * Creates a plain object from a string message. Also converts values to other types if specified.
         * @function toObject
         * @memberof string.string
         * @static
         * @param {string.string} message string
         * @param {$protobuf.IConversionOptions} [options] Conversion options
         * @returns {Object.<string,*>} Plain object
         */
        string.toObject = function toObject(message, options) {
            if (!options)
                options = {};
            let object = {};
            if (options.defaults) {
                object.string = "";
                object.outerMessage = null;
                object.innerMessage = null;
            }
            if (message.string != null && message.hasOwnProperty("string"))
                object.string = message.string;
            if (message.outerMessage != null && message.hasOwnProperty("outerMessage"))
                object.outerMessage = $root.string.keywords_test_pb3_outer_message.toObject(message.outerMessage, options);
            if (message.innerMessage != null && message.hasOwnProperty("innerMessage"))
                object.innerMessage = $root.string.string.keywords_test_pb3_inner_message.toObject(message.innerMessage, options);
            return object;
        };

        /**
         * Converts this string to JSON.
         * @function toJSON
         * @memberof string.string
         * @instance
         * @returns {Object.<string,*>} JSON object
         */
        string.prototype.toJSON = function toJSON() {
            return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
        };

        /**
         * Gets the default type url for string
         * @function getTypeUrl
         * @memberof string.string
         * @static
         * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns {string} The default type url
         */
        string.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
            if (typeUrlPrefix === undefined) {
                typeUrlPrefix = "type.googleapis.com";
            }
            return typeUrlPrefix + "/string.string";
        };

        string.keywords_test_pb3_inner_message = (function() {

            /**
             * Properties of a keywords_test_pb3_inner_message.
             * @memberof string.string
             * @interface Ikeywords_test_pb3_inner_message
             * @property {string|null} [content] keywords_test_pb3_inner_message content
             */

            /**
             * Constructs a new keywords_test_pb3_inner_message.
             * @memberof string.string
             * @classdesc Represents a keywords_test_pb3_inner_message.
             * @implements Ikeywords_test_pb3_inner_message
             * @constructor
             * @param {string.string.Ikeywords_test_pb3_inner_message=} [properties] Properties to set
             */
            function keywords_test_pb3_inner_message(properties) {
                if (properties)
                    for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                        if (properties[keys[i]] != null)
                            this[keys[i]] = properties[keys[i]];
            }

            /**
             * keywords_test_pb3_inner_message content.
             * @member {string} content
             * @memberof string.string.keywords_test_pb3_inner_message
             * @instance
             */
            keywords_test_pb3_inner_message.prototype.content = "";

            /**
             * Creates a new keywords_test_pb3_inner_message instance using the specified properties.
             * @function create
             * @memberof string.string.keywords_test_pb3_inner_message
             * @static
             * @param {string.string.Ikeywords_test_pb3_inner_message=} [properties] Properties to set
             * @returns {string.string.keywords_test_pb3_inner_message} keywords_test_pb3_inner_message instance
             */
            keywords_test_pb3_inner_message.create = function create(properties) {
                return new keywords_test_pb3_inner_message(properties);
            };

            /**
             * Encodes the specified keywords_test_pb3_inner_message message. Does not implicitly {@link string.string.keywords_test_pb3_inner_message.verify|verify} messages.
             * @function encode
             * @memberof string.string.keywords_test_pb3_inner_message
             * @static
             * @param {string.string.Ikeywords_test_pb3_inner_message} message keywords_test_pb3_inner_message message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            keywords_test_pb3_inner_message.encode = function encode(message, writer) {
                if (!writer)
                    writer = $Writer.create();
                if (message.content != null && Object.hasOwnProperty.call(message, "content"))
                    writer.uint32(/* id 1, wireType 2 =*/10).string(message.content);
                return writer;
            };

            /**
             * Encodes the specified keywords_test_pb3_inner_message message, length delimited. Does not implicitly {@link string.string.keywords_test_pb3_inner_message.verify|verify} messages.
             * @function encodeDelimited
             * @memberof string.string.keywords_test_pb3_inner_message
             * @static
             * @param {string.string.Ikeywords_test_pb3_inner_message} message keywords_test_pb3_inner_message message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            keywords_test_pb3_inner_message.encodeDelimited = function encodeDelimited(message, writer) {
                return this.encode(message, writer).ldelim();
            };

            /**
             * Decodes a keywords_test_pb3_inner_message message from the specified reader or buffer.
             * @function decode
             * @memberof string.string.keywords_test_pb3_inner_message
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @param {number} [length] Message length if known beforehand
             * @returns {string.string.keywords_test_pb3_inner_message} keywords_test_pb3_inner_message
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            keywords_test_pb3_inner_message.decode = function decode(reader, length, error) {
                if (!(reader instanceof $Reader))
                    reader = $Reader.create(reader);
                let end = length === undefined ? reader.len : reader.pos + length, message = new $root.string.string.keywords_test_pb3_inner_message();
                while (reader.pos < end) {
                    let tag = reader.uint32();
                    if (tag === error)
                        break;
                    switch (tag >>> 3) {
                    case 1: {
                            message.content = reader.string();
                            break;
                        }
                    default:
                        reader.skipType(tag & 7);
                        break;
                    }
                }
                return message;
            };

            /**
             * Decodes a keywords_test_pb3_inner_message message from the specified reader or buffer, length delimited.
             * @function decodeDelimited
             * @memberof string.string.keywords_test_pb3_inner_message
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @returns {string.string.keywords_test_pb3_inner_message} keywords_test_pb3_inner_message
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            keywords_test_pb3_inner_message.decodeDelimited = function decodeDelimited(reader) {
                if (!(reader instanceof $Reader))
                    reader = new $Reader(reader);
                return this.decode(reader, reader.uint32());
            };

            /**
             * Verifies a keywords_test_pb3_inner_message message.
             * @function verify
             * @memberof string.string.keywords_test_pb3_inner_message
             * @static
             * @param {Object.<string,*>} message Plain object to verify
             * @returns {string|null} `null` if valid, otherwise the reason why it is not
             */
            keywords_test_pb3_inner_message.verify = function verify(message) {
                if (typeof message !== "object" || message === null)
                    return "object expected";
                if (message.content != null && message.hasOwnProperty("content"))
                    if (!$util.isString(message.content))
                        return "content: string expected";
                return null;
            };

            /**
             * Creates a keywords_test_pb3_inner_message message from a plain object. Also converts values to their respective internal types.
             * @function fromObject
             * @memberof string.string.keywords_test_pb3_inner_message
             * @static
             * @param {Object.<string,*>} object Plain object
             * @returns {string.string.keywords_test_pb3_inner_message} keywords_test_pb3_inner_message
             */
            keywords_test_pb3_inner_message.fromObject = function fromObject(object) {
                if (object instanceof $root.string.string.keywords_test_pb3_inner_message)
                    return object;
                let message = new $root.string.string.keywords_test_pb3_inner_message();
                if (object.content != null)
                    message.content = String(object.content);
                return message;
            };

            /**
             * Creates a plain object from a keywords_test_pb3_inner_message message. Also converts values to other types if specified.
             * @function toObject
             * @memberof string.string.keywords_test_pb3_inner_message
             * @static
             * @param {string.string.keywords_test_pb3_inner_message} message keywords_test_pb3_inner_message
             * @param {$protobuf.IConversionOptions} [options] Conversion options
             * @returns {Object.<string,*>} Plain object
             */
            keywords_test_pb3_inner_message.toObject = function toObject(message, options) {
                if (!options)
                    options = {};
                let object = {};
                if (options.defaults)
                    object.content = "";
                if (message.content != null && message.hasOwnProperty("content"))
                    object.content = message.content;
                return object;
            };

            /**
             * Converts this keywords_test_pb3_inner_message to JSON.
             * @function toJSON
             * @memberof string.string.keywords_test_pb3_inner_message
             * @instance
             * @returns {Object.<string,*>} JSON object
             */
            keywords_test_pb3_inner_message.prototype.toJSON = function toJSON() {
                return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
            };

            /**
             * Gets the default type url for keywords_test_pb3_inner_message
             * @function getTypeUrl
             * @memberof string.string.keywords_test_pb3_inner_message
             * @static
             * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns {string} The default type url
             */
            keywords_test_pb3_inner_message.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
                if (typeUrlPrefix === undefined) {
                    typeUrlPrefix = "type.googleapis.com";
                }
                return typeUrlPrefix + "/string.string.keywords_test_pb3_inner_message";
            };

            return keywords_test_pb3_inner_message;
        })();

        return string;
    })();

    string.PB_string = (function() {

        /**
         * Properties of a PB_string.
         * @memberof string
         * @interface IPB_string
         * @property {string|null} [string] PB_string string
         */

        /**
         * Constructs a new PB_string.
         * @memberof string
         * @classdesc Represents a PB_string.
         * @implements IPB_string
         * @constructor
         * @param {string.IPB_string=} [properties] Properties to set
         */
        function PB_string(properties) {
            if (properties)
                for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                    if (properties[keys[i]] != null)
                        this[keys[i]] = properties[keys[i]];
        }

        /**
         * PB_string string.
         * @member {string} string
         * @memberof string.PB_string
         * @instance
         */
        PB_string.prototype.string = "";

        /**
         * Creates a new PB_string instance using the specified properties.
         * @function create
         * @memberof string.PB_string
         * @static
         * @param {string.IPB_string=} [properties] Properties to set
         * @returns {string.PB_string} PB_string instance
         */
        PB_string.create = function create(properties) {
            return new PB_string(properties);
        };

        /**
         * Encodes the specified PB_string message. Does not implicitly {@link string.PB_string.verify|verify} messages.
         * @function encode
         * @memberof string.PB_string
         * @static
         * @param {string.IPB_string} message PB_string message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        PB_string.encode = function encode(message, writer) {
            if (!writer)
                writer = $Writer.create();
            if (message.string != null && Object.hasOwnProperty.call(message, "string"))
                writer.uint32(/* id 1, wireType 2 =*/10).string(message.string);
            return writer;
        };

        /**
         * Encodes the specified PB_string message, length delimited. Does not implicitly {@link string.PB_string.verify|verify} messages.
         * @function encodeDelimited
         * @memberof string.PB_string
         * @static
         * @param {string.IPB_string} message PB_string message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        PB_string.encodeDelimited = function encodeDelimited(message, writer) {
            return this.encode(message, writer).ldelim();
        };

        /**
         * Decodes a PB_string message from the specified reader or buffer.
         * @function decode
         * @memberof string.PB_string
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @param {number} [length] Message length if known beforehand
         * @returns {string.PB_string} PB_string
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        PB_string.decode = function decode(reader, length, error) {
            if (!(reader instanceof $Reader))
                reader = $Reader.create(reader);
            let end = length === undefined ? reader.len : reader.pos + length, message = new $root.string.PB_string();
            while (reader.pos < end) {
                let tag = reader.uint32();
                if (tag === error)
                    break;
                switch (tag >>> 3) {
                case 1: {
                        message.string = reader.string();
                        break;
                    }
                default:
                    reader.skipType(tag & 7);
                    break;
                }
            }
            return message;
        };

        /**
         * Decodes a PB_string message from the specified reader or buffer, length delimited.
         * @function decodeDelimited
         * @memberof string.PB_string
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @returns {string.PB_string} PB_string
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        PB_string.decodeDelimited = function decodeDelimited(reader) {
            if (!(reader instanceof $Reader))
                reader = new $Reader(reader);
            return this.decode(reader, reader.uint32());
        };

        /**
         * Verifies a PB_string message.
         * @function verify
         * @memberof string.PB_string
         * @static
         * @param {Object.<string,*>} message Plain object to verify
         * @returns {string|null} `null` if valid, otherwise the reason why it is not
         */
        PB_string.verify = function verify(message) {
            if (typeof message !== "object" || message === null)
                return "object expected";
            if (message.string != null && message.hasOwnProperty("string"))
                if (!$util.isString(message.string))
                    return "string: string expected";
            return null;
        };

        /**
         * Creates a PB_string message from a plain object. Also converts values to their respective internal types.
         * @function fromObject
         * @memberof string.PB_string
         * @static
         * @param {Object.<string,*>} object Plain object
         * @returns {string.PB_string} PB_string
         */
        PB_string.fromObject = function fromObject(object) {
            if (object instanceof $root.string.PB_string)
                return object;
            let message = new $root.string.PB_string();
            if (object.string != null)
                message.string = String(object.string);
            return message;
        };

        /**
         * Creates a plain object from a PB_string message. Also converts values to other types if specified.
         * @function toObject
         * @memberof string.PB_string
         * @static
         * @param {string.PB_string} message PB_string
         * @param {$protobuf.IConversionOptions} [options] Conversion options
         * @returns {Object.<string,*>} Plain object
         */
        PB_string.toObject = function toObject(message, options) {
            if (!options)
                options = {};
            let object = {};
            if (options.defaults)
                object.string = "";
            if (message.string != null && message.hasOwnProperty("string"))
                object.string = message.string;
            return object;
        };

        /**
         * Converts this PB_string to JSON.
         * @function toJSON
         * @memberof string.PB_string
         * @instance
         * @returns {Object.<string,*>} JSON object
         */
        PB_string.prototype.toJSON = function toJSON() {
            return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
        };

        /**
         * Gets the default type url for PB_string
         * @function getTypeUrl
         * @memberof string.PB_string
         * @static
         * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns {string} The default type url
         */
        PB_string.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
            if (typeUrlPrefix === undefined) {
                typeUrlPrefix = "type.googleapis.com";
            }
            return typeUrlPrefix + "/string.PB_string";
        };

        return PB_string;
    })();

    return string;
})();

export const map_test_pb3_inner = $root.map_test_pb3_inner = (() => {

    /**
     * Properties of a map_test_pb3_inner.
     * @exports Imap_test_pb3_inner
     * @interface Imap_test_pb3_inner
     * @property {string|null} [content] map_test_pb3_inner content
     */

    /**
     * Constructs a new map_test_pb3_inner.
     * @exports map_test_pb3_inner
     * @classdesc Represents a map_test_pb3_inner.
     * @implements Imap_test_pb3_inner
     * @constructor
     * @param {Imap_test_pb3_inner=} [properties] Properties to set
     */
    function map_test_pb3_inner(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * map_test_pb3_inner content.
     * @member {string} content
     * @memberof map_test_pb3_inner
     * @instance
     */
    map_test_pb3_inner.prototype.content = "";

    /**
     * Creates a new map_test_pb3_inner instance using the specified properties.
     * @function create
     * @memberof map_test_pb3_inner
     * @static
     * @param {Imap_test_pb3_inner=} [properties] Properties to set
     * @returns {map_test_pb3_inner} map_test_pb3_inner instance
     */
    map_test_pb3_inner.create = function create(properties) {
        return new map_test_pb3_inner(properties);
    };

    /**
     * Encodes the specified map_test_pb3_inner message. Does not implicitly {@link map_test_pb3_inner.verify|verify} messages.
     * @function encode
     * @memberof map_test_pb3_inner
     * @static
     * @param {Imap_test_pb3_inner} message map_test_pb3_inner message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    map_test_pb3_inner.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.content != null && Object.hasOwnProperty.call(message, "content"))
            writer.uint32(/* id 1, wireType 2 =*/10).string(message.content);
        return writer;
    };

    /**
     * Encodes the specified map_test_pb3_inner message, length delimited. Does not implicitly {@link map_test_pb3_inner.verify|verify} messages.
     * @function encodeDelimited
     * @memberof map_test_pb3_inner
     * @static
     * @param {Imap_test_pb3_inner} message map_test_pb3_inner message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    map_test_pb3_inner.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a map_test_pb3_inner message from the specified reader or buffer.
     * @function decode
     * @memberof map_test_pb3_inner
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {map_test_pb3_inner} map_test_pb3_inner
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    map_test_pb3_inner.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.map_test_pb3_inner();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.content = reader.string();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes a map_test_pb3_inner message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof map_test_pb3_inner
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {map_test_pb3_inner} map_test_pb3_inner
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    map_test_pb3_inner.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a map_test_pb3_inner message.
     * @function verify
     * @memberof map_test_pb3_inner
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    map_test_pb3_inner.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.content != null && message.hasOwnProperty("content"))
            if (!$util.isString(message.content))
                return "content: string expected";
        return null;
    };

    /**
     * Creates a map_test_pb3_inner message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof map_test_pb3_inner
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {map_test_pb3_inner} map_test_pb3_inner
     */
    map_test_pb3_inner.fromObject = function fromObject(object) {
        if (object instanceof $root.map_test_pb3_inner)
            return object;
        let message = new $root.map_test_pb3_inner();
        if (object.content != null)
            message.content = String(object.content);
        return message;
    };

    /**
     * Creates a plain object from a map_test_pb3_inner message. Also converts values to other types if specified.
     * @function toObject
     * @memberof map_test_pb3_inner
     * @static
     * @param {map_test_pb3_inner} message map_test_pb3_inner
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    map_test_pb3_inner.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults)
            object.content = "";
        if (message.content != null && message.hasOwnProperty("content"))
            object.content = message.content;
        return object;
    };

    /**
     * Converts this map_test_pb3_inner to JSON.
     * @function toJSON
     * @memberof map_test_pb3_inner
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    map_test_pb3_inner.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for map_test_pb3_inner
     * @function getTypeUrl
     * @memberof map_test_pb3_inner
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    map_test_pb3_inner.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/map_test_pb3_inner";
    };

    return map_test_pb3_inner;
})();

/**
 * map_test_pb3_enum enum.
 * @exports map_test_pb3_enum
 * @enum {number}
 * @property {number} UNKNOWN=0 UNKNOWN value
 * @property {number} ACTIVE=1 ACTIVE value
 * @property {number} INACTIVE=2 INACTIVE value
 */
export const map_test_pb3_enum = $root.map_test_pb3_enum = (() => {
    const valuesById = {}, values = Object.create(valuesById);
    values[valuesById[0] = "UNKNOWN"] = 0;
    values[valuesById[1] = "ACTIVE"] = 1;
    values[valuesById[2] = "INACTIVE"] = 2;
    return values;
})();

export const map_test_pb3 = $root.map_test_pb3 = (() => {

    /**
     * Properties of a map_test_pb3.
     * @exports Imap_test_pb3
     * @interface Imap_test_pb3
     * @property {Object.<string,number>|null} [mapInt32Int32] map_test_pb3 mapInt32Int32
     * @property {Object.<string,number|Long>|null} [mapInt64Int64] map_test_pb3 mapInt64Int64
     * @property {Object.<string,number>|null} [mapUint32Uint32] map_test_pb3 mapUint32Uint32
     * @property {Object.<string,number|Long>|null} [mapUint64Uint64] map_test_pb3 mapUint64Uint64
     * @property {Object.<string,number>|null} [mapSint32Sint32] map_test_pb3 mapSint32Sint32
     * @property {Object.<string,number|Long>|null} [mapSint64Sint64] map_test_pb3 mapSint64Sint64
     * @property {Object.<string,number>|null} [mapFixed32Fixed32] map_test_pb3 mapFixed32Fixed32
     * @property {Object.<string,number|Long>|null} [mapFixed64Fixed64] map_test_pb3 mapFixed64Fixed64
     * @property {Object.<string,number>|null} [mapSfixed32Sfixed32] map_test_pb3 mapSfixed32Sfixed32
     * @property {Object.<string,number|Long>|null} [mapSfixed64Sfixed64] map_test_pb3 mapSfixed64Sfixed64
     * @property {Object.<string,boolean>|null} [mapBoolBool] map_test_pb3 mapBoolBool
     * @property {Object.<string,string>|null} [mapStringString] map_test_pb3 mapStringString
     * @property {Object.<string,number>|null} [mapStringFloat] map_test_pb3 mapStringFloat
     * @property {Object.<string,number>|null} [mapStringDouble] map_test_pb3 mapStringDouble
     * @property {Object.<string,Uint8Array>|null} [mapStringBytes] map_test_pb3 mapStringBytes
     * @property {Object.<string,map_test_pb3_enum>|null} [mapStringEnum] map_test_pb3 mapStringEnum
     * @property {Object.<string,Imap_test_pb3_inner>|null} [mapStringMessage] map_test_pb3 mapStringMessage
     */

    /**
     * Constructs a new map_test_pb3.
     * @exports map_test_pb3
     * @classdesc Represents a map_test_pb3.
     * @implements Imap_test_pb3
     * @constructor
     * @param {Imap_test_pb3=} [properties] Properties to set
     */
    function map_test_pb3(properties) {
        this.mapInt32Int32 = {};
        this.mapInt64Int64 = {};
        this.mapUint32Uint32 = {};
        this.mapUint64Uint64 = {};
        this.mapSint32Sint32 = {};
        this.mapSint64Sint64 = {};
        this.mapFixed32Fixed32 = {};
        this.mapFixed64Fixed64 = {};
        this.mapSfixed32Sfixed32 = {};
        this.mapSfixed64Sfixed64 = {};
        this.mapBoolBool = {};
        this.mapStringString = {};
        this.mapStringFloat = {};
        this.mapStringDouble = {};
        this.mapStringBytes = {};
        this.mapStringEnum = {};
        this.mapStringMessage = {};
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * map_test_pb3 mapInt32Int32.
     * @member {Object.<string,number>} mapInt32Int32
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapInt32Int32 = $util.emptyObject;

    /**
     * map_test_pb3 mapInt64Int64.
     * @member {Object.<string,number|Long>} mapInt64Int64
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapInt64Int64 = $util.emptyObject;

    /**
     * map_test_pb3 mapUint32Uint32.
     * @member {Object.<string,number>} mapUint32Uint32
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapUint32Uint32 = $util.emptyObject;

    /**
     * map_test_pb3 mapUint64Uint64.
     * @member {Object.<string,number|Long>} mapUint64Uint64
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapUint64Uint64 = $util.emptyObject;

    /**
     * map_test_pb3 mapSint32Sint32.
     * @member {Object.<string,number>} mapSint32Sint32
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapSint32Sint32 = $util.emptyObject;

    /**
     * map_test_pb3 mapSint64Sint64.
     * @member {Object.<string,number|Long>} mapSint64Sint64
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapSint64Sint64 = $util.emptyObject;

    /**
     * map_test_pb3 mapFixed32Fixed32.
     * @member {Object.<string,number>} mapFixed32Fixed32
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapFixed32Fixed32 = $util.emptyObject;

    /**
     * map_test_pb3 mapFixed64Fixed64.
     * @member {Object.<string,number|Long>} mapFixed64Fixed64
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapFixed64Fixed64 = $util.emptyObject;

    /**
     * map_test_pb3 mapSfixed32Sfixed32.
     * @member {Object.<string,number>} mapSfixed32Sfixed32
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapSfixed32Sfixed32 = $util.emptyObject;

    /**
     * map_test_pb3 mapSfixed64Sfixed64.
     * @member {Object.<string,number|Long>} mapSfixed64Sfixed64
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapSfixed64Sfixed64 = $util.emptyObject;

    /**
     * map_test_pb3 mapBoolBool.
     * @member {Object.<string,boolean>} mapBoolBool
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapBoolBool = $util.emptyObject;

    /**
     * map_test_pb3 mapStringString.
     * @member {Object.<string,string>} mapStringString
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapStringString = $util.emptyObject;

    /**
     * map_test_pb3 mapStringFloat.
     * @member {Object.<string,number>} mapStringFloat
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapStringFloat = $util.emptyObject;

    /**
     * map_test_pb3 mapStringDouble.
     * @member {Object.<string,number>} mapStringDouble
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapStringDouble = $util.emptyObject;

    /**
     * map_test_pb3 mapStringBytes.
     * @member {Object.<string,Uint8Array>} mapStringBytes
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapStringBytes = $util.emptyObject;

    /**
     * map_test_pb3 mapStringEnum.
     * @member {Object.<string,map_test_pb3_enum>} mapStringEnum
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapStringEnum = $util.emptyObject;

    /**
     * map_test_pb3 mapStringMessage.
     * @member {Object.<string,Imap_test_pb3_inner>} mapStringMessage
     * @memberof map_test_pb3
     * @instance
     */
    map_test_pb3.prototype.mapStringMessage = $util.emptyObject;

    /**
     * Creates a new map_test_pb3 instance using the specified properties.
     * @function create
     * @memberof map_test_pb3
     * @static
     * @param {Imap_test_pb3=} [properties] Properties to set
     * @returns {map_test_pb3} map_test_pb3 instance
     */
    map_test_pb3.create = function create(properties) {
        return new map_test_pb3(properties);
    };

    /**
     * Encodes the specified map_test_pb3 message. Does not implicitly {@link map_test_pb3.verify|verify} messages.
     * @function encode
     * @memberof map_test_pb3
     * @static
     * @param {Imap_test_pb3} message map_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    map_test_pb3.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.mapInt32Int32 != null && Object.hasOwnProperty.call(message, "mapInt32Int32"))
            for (let keys = Object.keys(message.mapInt32Int32), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 1, wireType 2 =*/10).fork().uint32(/* id 1, wireType 0 =*/8).int32(keys[i]).uint32(/* id 2, wireType 0 =*/16).int32(message.mapInt32Int32[keys[i]]).ldelim();
        if (message.mapInt64Int64 != null && Object.hasOwnProperty.call(message, "mapInt64Int64"))
            for (let keys = Object.keys(message.mapInt64Int64), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 2, wireType 2 =*/18).fork().uint32(/* id 1, wireType 0 =*/8).int64(keys[i]).uint32(/* id 2, wireType 0 =*/16).int64(message.mapInt64Int64[keys[i]]).ldelim();
        if (message.mapUint32Uint32 != null && Object.hasOwnProperty.call(message, "mapUint32Uint32"))
            for (let keys = Object.keys(message.mapUint32Uint32), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 3, wireType 2 =*/26).fork().uint32(/* id 1, wireType 0 =*/8).uint32(keys[i]).uint32(/* id 2, wireType 0 =*/16).uint32(message.mapUint32Uint32[keys[i]]).ldelim();
        if (message.mapUint64Uint64 != null && Object.hasOwnProperty.call(message, "mapUint64Uint64"))
            for (let keys = Object.keys(message.mapUint64Uint64), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 4, wireType 2 =*/34).fork().uint32(/* id 1, wireType 0 =*/8).uint64(keys[i]).uint32(/* id 2, wireType 0 =*/16).uint64(message.mapUint64Uint64[keys[i]]).ldelim();
        if (message.mapSint32Sint32 != null && Object.hasOwnProperty.call(message, "mapSint32Sint32"))
            for (let keys = Object.keys(message.mapSint32Sint32), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 5, wireType 2 =*/42).fork().uint32(/* id 1, wireType 0 =*/8).sint32(keys[i]).uint32(/* id 2, wireType 0 =*/16).sint32(message.mapSint32Sint32[keys[i]]).ldelim();
        if (message.mapSint64Sint64 != null && Object.hasOwnProperty.call(message, "mapSint64Sint64"))
            for (let keys = Object.keys(message.mapSint64Sint64), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 6, wireType 2 =*/50).fork().uint32(/* id 1, wireType 0 =*/8).sint64(keys[i]).uint32(/* id 2, wireType 0 =*/16).sint64(message.mapSint64Sint64[keys[i]]).ldelim();
        if (message.mapFixed32Fixed32 != null && Object.hasOwnProperty.call(message, "mapFixed32Fixed32"))
            for (let keys = Object.keys(message.mapFixed32Fixed32), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 7, wireType 2 =*/58).fork().uint32(/* id 1, wireType 5 =*/13).fixed32(keys[i]).uint32(/* id 2, wireType 5 =*/21).fixed32(message.mapFixed32Fixed32[keys[i]]).ldelim();
        if (message.mapFixed64Fixed64 != null && Object.hasOwnProperty.call(message, "mapFixed64Fixed64"))
            for (let keys = Object.keys(message.mapFixed64Fixed64), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 8, wireType 2 =*/66).fork().uint32(/* id 1, wireType 1 =*/9).fixed64(keys[i]).uint32(/* id 2, wireType 1 =*/17).fixed64(message.mapFixed64Fixed64[keys[i]]).ldelim();
        if (message.mapSfixed32Sfixed32 != null && Object.hasOwnProperty.call(message, "mapSfixed32Sfixed32"))
            for (let keys = Object.keys(message.mapSfixed32Sfixed32), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 9, wireType 2 =*/74).fork().uint32(/* id 1, wireType 5 =*/13).sfixed32(keys[i]).uint32(/* id 2, wireType 5 =*/21).sfixed32(message.mapSfixed32Sfixed32[keys[i]]).ldelim();
        if (message.mapSfixed64Sfixed64 != null && Object.hasOwnProperty.call(message, "mapSfixed64Sfixed64"))
            for (let keys = Object.keys(message.mapSfixed64Sfixed64), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 10, wireType 2 =*/82).fork().uint32(/* id 1, wireType 1 =*/9).sfixed64(keys[i]).uint32(/* id 2, wireType 1 =*/17).sfixed64(message.mapSfixed64Sfixed64[keys[i]]).ldelim();
        if (message.mapBoolBool != null && Object.hasOwnProperty.call(message, "mapBoolBool"))
            for (let keys = Object.keys(message.mapBoolBool), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 11, wireType 2 =*/90).fork().uint32(/* id 1, wireType 0 =*/8).bool(keys[i]).uint32(/* id 2, wireType 0 =*/16).bool(message.mapBoolBool[keys[i]]).ldelim();
        if (message.mapStringString != null && Object.hasOwnProperty.call(message, "mapStringString"))
            for (let keys = Object.keys(message.mapStringString), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 12, wireType 2 =*/98).fork().uint32(/* id 1, wireType 2 =*/10).string(keys[i]).uint32(/* id 2, wireType 2 =*/18).string(message.mapStringString[keys[i]]).ldelim();
        if (message.mapStringFloat != null && Object.hasOwnProperty.call(message, "mapStringFloat"))
            for (let keys = Object.keys(message.mapStringFloat), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 13, wireType 2 =*/106).fork().uint32(/* id 1, wireType 2 =*/10).string(keys[i]).uint32(/* id 2, wireType 5 =*/21).float(message.mapStringFloat[keys[i]]).ldelim();
        if (message.mapStringDouble != null && Object.hasOwnProperty.call(message, "mapStringDouble"))
            for (let keys = Object.keys(message.mapStringDouble), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 14, wireType 2 =*/114).fork().uint32(/* id 1, wireType 2 =*/10).string(keys[i]).uint32(/* id 2, wireType 1 =*/17).double(message.mapStringDouble[keys[i]]).ldelim();
        if (message.mapStringBytes != null && Object.hasOwnProperty.call(message, "mapStringBytes"))
            for (let keys = Object.keys(message.mapStringBytes), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 15, wireType 2 =*/122).fork().uint32(/* id 1, wireType 2 =*/10).string(keys[i]).uint32(/* id 2, wireType 2 =*/18).bytes(message.mapStringBytes[keys[i]]).ldelim();
        if (message.mapStringEnum != null && Object.hasOwnProperty.call(message, "mapStringEnum"))
            for (let keys = Object.keys(message.mapStringEnum), i = 0; i < keys.length; ++i)
                writer.uint32(/* id 16, wireType 2 =*/130).fork().uint32(/* id 1, wireType 2 =*/10).string(keys[i]).uint32(/* id 2, wireType 0 =*/16).int32(message.mapStringEnum[keys[i]]).ldelim();
        if (message.mapStringMessage != null && Object.hasOwnProperty.call(message, "mapStringMessage"))
            for (let keys = Object.keys(message.mapStringMessage), i = 0; i < keys.length; ++i) {
                writer.uint32(/* id 17, wireType 2 =*/138).fork().uint32(/* id 1, wireType 2 =*/10).string(keys[i]);
                $root.map_test_pb3_inner.encode(message.mapStringMessage[keys[i]], writer.uint32(/* id 2, wireType 2 =*/18).fork()).ldelim().ldelim();
            }
        return writer;
    };

    /**
     * Encodes the specified map_test_pb3 message, length delimited. Does not implicitly {@link map_test_pb3.verify|verify} messages.
     * @function encodeDelimited
     * @memberof map_test_pb3
     * @static
     * @param {Imap_test_pb3} message map_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    map_test_pb3.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a map_test_pb3 message from the specified reader or buffer.
     * @function decode
     * @memberof map_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {map_test_pb3} map_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    map_test_pb3.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.map_test_pb3(), key, value;
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    if (message.mapInt32Int32 === $util.emptyObject)
                        message.mapInt32Int32 = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = 0;
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.int32();
                            break;
                        case 2:
                            value = reader.int32();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapInt32Int32[key] = value;
                    break;
                }
            case 2: {
                    if (message.mapInt64Int64 === $util.emptyObject)
                        message.mapInt64Int64 = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = 0;
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.int64();
                            break;
                        case 2:
                            value = reader.int64();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapInt64Int64[typeof key === "object" ? $util.longToHash(key) : key] = value;
                    break;
                }
            case 3: {
                    if (message.mapUint32Uint32 === $util.emptyObject)
                        message.mapUint32Uint32 = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = 0;
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.uint32();
                            break;
                        case 2:
                            value = reader.uint32();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapUint32Uint32[key] = value;
                    break;
                }
            case 4: {
                    if (message.mapUint64Uint64 === $util.emptyObject)
                        message.mapUint64Uint64 = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = 0;
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.uint64();
                            break;
                        case 2:
                            value = reader.uint64();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapUint64Uint64[typeof key === "object" ? $util.longToHash(key) : key] = value;
                    break;
                }
            case 5: {
                    if (message.mapSint32Sint32 === $util.emptyObject)
                        message.mapSint32Sint32 = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = 0;
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.sint32();
                            break;
                        case 2:
                            value = reader.sint32();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapSint32Sint32[key] = value;
                    break;
                }
            case 6: {
                    if (message.mapSint64Sint64 === $util.emptyObject)
                        message.mapSint64Sint64 = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = 0;
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.sint64();
                            break;
                        case 2:
                            value = reader.sint64();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapSint64Sint64[typeof key === "object" ? $util.longToHash(key) : key] = value;
                    break;
                }
            case 7: {
                    if (message.mapFixed32Fixed32 === $util.emptyObject)
                        message.mapFixed32Fixed32 = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = 0;
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.fixed32();
                            break;
                        case 2:
                            value = reader.fixed32();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapFixed32Fixed32[key] = value;
                    break;
                }
            case 8: {
                    if (message.mapFixed64Fixed64 === $util.emptyObject)
                        message.mapFixed64Fixed64 = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = 0;
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.fixed64();
                            break;
                        case 2:
                            value = reader.fixed64();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapFixed64Fixed64[typeof key === "object" ? $util.longToHash(key) : key] = value;
                    break;
                }
            case 9: {
                    if (message.mapSfixed32Sfixed32 === $util.emptyObject)
                        message.mapSfixed32Sfixed32 = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = 0;
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.sfixed32();
                            break;
                        case 2:
                            value = reader.sfixed32();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapSfixed32Sfixed32[key] = value;
                    break;
                }
            case 10: {
                    if (message.mapSfixed64Sfixed64 === $util.emptyObject)
                        message.mapSfixed64Sfixed64 = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = 0;
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.sfixed64();
                            break;
                        case 2:
                            value = reader.sfixed64();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapSfixed64Sfixed64[typeof key === "object" ? $util.longToHash(key) : key] = value;
                    break;
                }
            case 11: {
                    if (message.mapBoolBool === $util.emptyObject)
                        message.mapBoolBool = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = false;
                    value = false;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.bool();
                            break;
                        case 2:
                            value = reader.bool();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapBoolBool[key] = value;
                    break;
                }
            case 12: {
                    if (message.mapStringString === $util.emptyObject)
                        message.mapStringString = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = "";
                    value = "";
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.string();
                            break;
                        case 2:
                            value = reader.string();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapStringString[key] = value;
                    break;
                }
            case 13: {
                    if (message.mapStringFloat === $util.emptyObject)
                        message.mapStringFloat = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = "";
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.string();
                            break;
                        case 2:
                            value = reader.float();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapStringFloat[key] = value;
                    break;
                }
            case 14: {
                    if (message.mapStringDouble === $util.emptyObject)
                        message.mapStringDouble = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = "";
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.string();
                            break;
                        case 2:
                            value = reader.double();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapStringDouble[key] = value;
                    break;
                }
            case 15: {
                    if (message.mapStringBytes === $util.emptyObject)
                        message.mapStringBytes = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = "";
                    value = [];
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.string();
                            break;
                        case 2:
                            value = reader.bytes();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapStringBytes[key] = value;
                    break;
                }
            case 16: {
                    if (message.mapStringEnum === $util.emptyObject)
                        message.mapStringEnum = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = "";
                    value = 0;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.string();
                            break;
                        case 2:
                            value = reader.int32();
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapStringEnum[key] = value;
                    break;
                }
            case 17: {
                    if (message.mapStringMessage === $util.emptyObject)
                        message.mapStringMessage = {};
                    let end2 = reader.uint32() + reader.pos;
                    key = "";
                    value = null;
                    while (reader.pos < end2) {
                        let tag2 = reader.uint32();
                        switch (tag2 >>> 3) {
                        case 1:
                            key = reader.string();
                            break;
                        case 2:
                            value = $root.map_test_pb3_inner.decode(reader, reader.uint32());
                            break;
                        default:
                            reader.skipType(tag2 & 7);
                            break;
                        }
                    }
                    message.mapStringMessage[key] = value;
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes a map_test_pb3 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof map_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {map_test_pb3} map_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    map_test_pb3.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a map_test_pb3 message.
     * @function verify
     * @memberof map_test_pb3
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    map_test_pb3.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.mapInt32Int32 != null && message.hasOwnProperty("mapInt32Int32")) {
            if (!$util.isObject(message.mapInt32Int32))
                return "mapInt32Int32: object expected";
            let key = Object.keys(message.mapInt32Int32);
            for (let i = 0; i < key.length; ++i) {
                if (!$util.key32Re.test(key[i]))
                    return "mapInt32Int32: integer key{k:int32} expected";
                if (!$util.isInteger(message.mapInt32Int32[key[i]]))
                    return "mapInt32Int32: integer{k:int32} expected";
            }
        }
        if (message.mapInt64Int64 != null && message.hasOwnProperty("mapInt64Int64")) {
            if (!$util.isObject(message.mapInt64Int64))
                return "mapInt64Int64: object expected";
            let key = Object.keys(message.mapInt64Int64);
            for (let i = 0; i < key.length; ++i) {
                if (!$util.key64Re.test(key[i]))
                    return "mapInt64Int64: integer|Long key{k:int64} expected";
                if (!$util.isInteger(message.mapInt64Int64[key[i]]) && !(message.mapInt64Int64[key[i]] && $util.isInteger(message.mapInt64Int64[key[i]].low) && $util.isInteger(message.mapInt64Int64[key[i]].high)))
                    return "mapInt64Int64: integer|Long{k:int64} expected";
            }
        }
        if (message.mapUint32Uint32 != null && message.hasOwnProperty("mapUint32Uint32")) {
            if (!$util.isObject(message.mapUint32Uint32))
                return "mapUint32Uint32: object expected";
            let key = Object.keys(message.mapUint32Uint32);
            for (let i = 0; i < key.length; ++i) {
                if (!$util.key32Re.test(key[i]))
                    return "mapUint32Uint32: integer key{k:uint32} expected";
                if (!$util.isInteger(message.mapUint32Uint32[key[i]]))
                    return "mapUint32Uint32: integer{k:uint32} expected";
            }
        }
        if (message.mapUint64Uint64 != null && message.hasOwnProperty("mapUint64Uint64")) {
            if (!$util.isObject(message.mapUint64Uint64))
                return "mapUint64Uint64: object expected";
            let key = Object.keys(message.mapUint64Uint64);
            for (let i = 0; i < key.length; ++i) {
                if (!$util.key64Re.test(key[i]))
                    return "mapUint64Uint64: integer|Long key{k:uint64} expected";
                if (!$util.isInteger(message.mapUint64Uint64[key[i]]) && !(message.mapUint64Uint64[key[i]] && $util.isInteger(message.mapUint64Uint64[key[i]].low) && $util.isInteger(message.mapUint64Uint64[key[i]].high)))
                    return "mapUint64Uint64: integer|Long{k:uint64} expected";
            }
        }
        if (message.mapSint32Sint32 != null && message.hasOwnProperty("mapSint32Sint32")) {
            if (!$util.isObject(message.mapSint32Sint32))
                return "mapSint32Sint32: object expected";
            let key = Object.keys(message.mapSint32Sint32);
            for (let i = 0; i < key.length; ++i) {
                if (!$util.key32Re.test(key[i]))
                    return "mapSint32Sint32: integer key{k:sint32} expected";
                if (!$util.isInteger(message.mapSint32Sint32[key[i]]))
                    return "mapSint32Sint32: integer{k:sint32} expected";
            }
        }
        if (message.mapSint64Sint64 != null && message.hasOwnProperty("mapSint64Sint64")) {
            if (!$util.isObject(message.mapSint64Sint64))
                return "mapSint64Sint64: object expected";
            let key = Object.keys(message.mapSint64Sint64);
            for (let i = 0; i < key.length; ++i) {
                if (!$util.key64Re.test(key[i]))
                    return "mapSint64Sint64: integer|Long key{k:sint64} expected";
                if (!$util.isInteger(message.mapSint64Sint64[key[i]]) && !(message.mapSint64Sint64[key[i]] && $util.isInteger(message.mapSint64Sint64[key[i]].low) && $util.isInteger(message.mapSint64Sint64[key[i]].high)))
                    return "mapSint64Sint64: integer|Long{k:sint64} expected";
            }
        }
        if (message.mapFixed32Fixed32 != null && message.hasOwnProperty("mapFixed32Fixed32")) {
            if (!$util.isObject(message.mapFixed32Fixed32))
                return "mapFixed32Fixed32: object expected";
            let key = Object.keys(message.mapFixed32Fixed32);
            for (let i = 0; i < key.length; ++i) {
                if (!$util.key32Re.test(key[i]))
                    return "mapFixed32Fixed32: integer key{k:fixed32} expected";
                if (!$util.isInteger(message.mapFixed32Fixed32[key[i]]))
                    return "mapFixed32Fixed32: integer{k:fixed32} expected";
            }
        }
        if (message.mapFixed64Fixed64 != null && message.hasOwnProperty("mapFixed64Fixed64")) {
            if (!$util.isObject(message.mapFixed64Fixed64))
                return "mapFixed64Fixed64: object expected";
            let key = Object.keys(message.mapFixed64Fixed64);
            for (let i = 0; i < key.length; ++i) {
                if (!$util.key64Re.test(key[i]))
                    return "mapFixed64Fixed64: integer|Long key{k:fixed64} expected";
                if (!$util.isInteger(message.mapFixed64Fixed64[key[i]]) && !(message.mapFixed64Fixed64[key[i]] && $util.isInteger(message.mapFixed64Fixed64[key[i]].low) && $util.isInteger(message.mapFixed64Fixed64[key[i]].high)))
                    return "mapFixed64Fixed64: integer|Long{k:fixed64} expected";
            }
        }
        if (message.mapSfixed32Sfixed32 != null && message.hasOwnProperty("mapSfixed32Sfixed32")) {
            if (!$util.isObject(message.mapSfixed32Sfixed32))
                return "mapSfixed32Sfixed32: object expected";
            let key = Object.keys(message.mapSfixed32Sfixed32);
            for (let i = 0; i < key.length; ++i) {
                if (!$util.key32Re.test(key[i]))
                    return "mapSfixed32Sfixed32: integer key{k:sfixed32} expected";
                if (!$util.isInteger(message.mapSfixed32Sfixed32[key[i]]))
                    return "mapSfixed32Sfixed32: integer{k:sfixed32} expected";
            }
        }
        if (message.mapSfixed64Sfixed64 != null && message.hasOwnProperty("mapSfixed64Sfixed64")) {
            if (!$util.isObject(message.mapSfixed64Sfixed64))
                return "mapSfixed64Sfixed64: object expected";
            let key = Object.keys(message.mapSfixed64Sfixed64);
            for (let i = 0; i < key.length; ++i) {
                if (!$util.key64Re.test(key[i]))
                    return "mapSfixed64Sfixed64: integer|Long key{k:sfixed64} expected";
                if (!$util.isInteger(message.mapSfixed64Sfixed64[key[i]]) && !(message.mapSfixed64Sfixed64[key[i]] && $util.isInteger(message.mapSfixed64Sfixed64[key[i]].low) && $util.isInteger(message.mapSfixed64Sfixed64[key[i]].high)))
                    return "mapSfixed64Sfixed64: integer|Long{k:sfixed64} expected";
            }
        }
        if (message.mapBoolBool != null && message.hasOwnProperty("mapBoolBool")) {
            if (!$util.isObject(message.mapBoolBool))
                return "mapBoolBool: object expected";
            let key = Object.keys(message.mapBoolBool);
            for (let i = 0; i < key.length; ++i) {
                if (!$util.key2Re.test(key[i]))
                    return "mapBoolBool: boolean key{k:bool} expected";
                if (typeof message.mapBoolBool[key[i]] !== "boolean")
                    return "mapBoolBool: boolean{k:bool} expected";
            }
        }
        if (message.mapStringString != null && message.hasOwnProperty("mapStringString")) {
            if (!$util.isObject(message.mapStringString))
                return "mapStringString: object expected";
            let key = Object.keys(message.mapStringString);
            for (let i = 0; i < key.length; ++i)
                if (!$util.isString(message.mapStringString[key[i]]))
                    return "mapStringString: string{k:string} expected";
        }
        if (message.mapStringFloat != null && message.hasOwnProperty("mapStringFloat")) {
            if (!$util.isObject(message.mapStringFloat))
                return "mapStringFloat: object expected";
            let key = Object.keys(message.mapStringFloat);
            for (let i = 0; i < key.length; ++i)
                if (typeof message.mapStringFloat[key[i]] !== "number")
                    return "mapStringFloat: number{k:string} expected";
        }
        if (message.mapStringDouble != null && message.hasOwnProperty("mapStringDouble")) {
            if (!$util.isObject(message.mapStringDouble))
                return "mapStringDouble: object expected";
            let key = Object.keys(message.mapStringDouble);
            for (let i = 0; i < key.length; ++i)
                if (typeof message.mapStringDouble[key[i]] !== "number")
                    return "mapStringDouble: number{k:string} expected";
        }
        if (message.mapStringBytes != null && message.hasOwnProperty("mapStringBytes")) {
            if (!$util.isObject(message.mapStringBytes))
                return "mapStringBytes: object expected";
            let key = Object.keys(message.mapStringBytes);
            for (let i = 0; i < key.length; ++i)
                if (!(message.mapStringBytes[key[i]] && typeof message.mapStringBytes[key[i]].length === "number" || $util.isString(message.mapStringBytes[key[i]])))
                    return "mapStringBytes: buffer{k:string} expected";
        }
        if (message.mapStringEnum != null && message.hasOwnProperty("mapStringEnum")) {
            if (!$util.isObject(message.mapStringEnum))
                return "mapStringEnum: object expected";
            let key = Object.keys(message.mapStringEnum);
            for (let i = 0; i < key.length; ++i)
                switch (message.mapStringEnum[key[i]]) {
                default:
                    return "mapStringEnum: enum value{k:string} expected";
                case 0:
                case 1:
                case 2:
                    break;
                }
        }
        if (message.mapStringMessage != null && message.hasOwnProperty("mapStringMessage")) {
            if (!$util.isObject(message.mapStringMessage))
                return "mapStringMessage: object expected";
            let key = Object.keys(message.mapStringMessage);
            for (let i = 0; i < key.length; ++i) {
                let error = $root.map_test_pb3_inner.verify(message.mapStringMessage[key[i]]);
                if (error)
                    return "mapStringMessage." + error;
            }
        }
        return null;
    };

    /**
     * Creates a map_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof map_test_pb3
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {map_test_pb3} map_test_pb3
     */
    map_test_pb3.fromObject = function fromObject(object) {
        if (object instanceof $root.map_test_pb3)
            return object;
        let message = new $root.map_test_pb3();
        if (object.mapInt32Int32) {
            if (typeof object.mapInt32Int32 !== "object")
                throw TypeError(".map_test_pb3.mapInt32Int32: object expected");
            message.mapInt32Int32 = {};
            for (let keys = Object.keys(object.mapInt32Int32), i = 0; i < keys.length; ++i)
                message.mapInt32Int32[keys[i]] = object.mapInt32Int32[keys[i]] | 0;
        }
        if (object.mapInt64Int64) {
            if (typeof object.mapInt64Int64 !== "object")
                throw TypeError(".map_test_pb3.mapInt64Int64: object expected");
            message.mapInt64Int64 = {};
            for (let keys = Object.keys(object.mapInt64Int64), i = 0; i < keys.length; ++i)
                if ($util.Long)
                    (message.mapInt64Int64[keys[i]] = $util.Long.fromValue(object.mapInt64Int64[keys[i]])).unsigned = false;
                else if (typeof object.mapInt64Int64[keys[i]] === "string")
                    message.mapInt64Int64[keys[i]] = parseInt(object.mapInt64Int64[keys[i]], 10);
                else if (typeof object.mapInt64Int64[keys[i]] === "number")
                    message.mapInt64Int64[keys[i]] = object.mapInt64Int64[keys[i]];
                else if (typeof object.mapInt64Int64[keys[i]] === "object")
                    message.mapInt64Int64[keys[i]] = new $util.LongBits(object.mapInt64Int64[keys[i]].low >>> 0, object.mapInt64Int64[keys[i]].high >>> 0).toNumber();
        }
        if (object.mapUint32Uint32) {
            if (typeof object.mapUint32Uint32 !== "object")
                throw TypeError(".map_test_pb3.mapUint32Uint32: object expected");
            message.mapUint32Uint32 = {};
            for (let keys = Object.keys(object.mapUint32Uint32), i = 0; i < keys.length; ++i)
                message.mapUint32Uint32[keys[i]] = object.mapUint32Uint32[keys[i]] >>> 0;
        }
        if (object.mapUint64Uint64) {
            if (typeof object.mapUint64Uint64 !== "object")
                throw TypeError(".map_test_pb3.mapUint64Uint64: object expected");
            message.mapUint64Uint64 = {};
            for (let keys = Object.keys(object.mapUint64Uint64), i = 0; i < keys.length; ++i)
                if ($util.Long)
                    (message.mapUint64Uint64[keys[i]] = $util.Long.fromValue(object.mapUint64Uint64[keys[i]])).unsigned = true;
                else if (typeof object.mapUint64Uint64[keys[i]] === "string")
                    message.mapUint64Uint64[keys[i]] = parseInt(object.mapUint64Uint64[keys[i]], 10);
                else if (typeof object.mapUint64Uint64[keys[i]] === "number")
                    message.mapUint64Uint64[keys[i]] = object.mapUint64Uint64[keys[i]];
                else if (typeof object.mapUint64Uint64[keys[i]] === "object")
                    message.mapUint64Uint64[keys[i]] = new $util.LongBits(object.mapUint64Uint64[keys[i]].low >>> 0, object.mapUint64Uint64[keys[i]].high >>> 0).toNumber(true);
        }
        if (object.mapSint32Sint32) {
            if (typeof object.mapSint32Sint32 !== "object")
                throw TypeError(".map_test_pb3.mapSint32Sint32: object expected");
            message.mapSint32Sint32 = {};
            for (let keys = Object.keys(object.mapSint32Sint32), i = 0; i < keys.length; ++i)
                message.mapSint32Sint32[keys[i]] = object.mapSint32Sint32[keys[i]] | 0;
        }
        if (object.mapSint64Sint64) {
            if (typeof object.mapSint64Sint64 !== "object")
                throw TypeError(".map_test_pb3.mapSint64Sint64: object expected");
            message.mapSint64Sint64 = {};
            for (let keys = Object.keys(object.mapSint64Sint64), i = 0; i < keys.length; ++i)
                if ($util.Long)
                    (message.mapSint64Sint64[keys[i]] = $util.Long.fromValue(object.mapSint64Sint64[keys[i]])).unsigned = false;
                else if (typeof object.mapSint64Sint64[keys[i]] === "string")
                    message.mapSint64Sint64[keys[i]] = parseInt(object.mapSint64Sint64[keys[i]], 10);
                else if (typeof object.mapSint64Sint64[keys[i]] === "number")
                    message.mapSint64Sint64[keys[i]] = object.mapSint64Sint64[keys[i]];
                else if (typeof object.mapSint64Sint64[keys[i]] === "object")
                    message.mapSint64Sint64[keys[i]] = new $util.LongBits(object.mapSint64Sint64[keys[i]].low >>> 0, object.mapSint64Sint64[keys[i]].high >>> 0).toNumber();
        }
        if (object.mapFixed32Fixed32) {
            if (typeof object.mapFixed32Fixed32 !== "object")
                throw TypeError(".map_test_pb3.mapFixed32Fixed32: object expected");
            message.mapFixed32Fixed32 = {};
            for (let keys = Object.keys(object.mapFixed32Fixed32), i = 0; i < keys.length; ++i)
                message.mapFixed32Fixed32[keys[i]] = object.mapFixed32Fixed32[keys[i]] >>> 0;
        }
        if (object.mapFixed64Fixed64) {
            if (typeof object.mapFixed64Fixed64 !== "object")
                throw TypeError(".map_test_pb3.mapFixed64Fixed64: object expected");
            message.mapFixed64Fixed64 = {};
            for (let keys = Object.keys(object.mapFixed64Fixed64), i = 0; i < keys.length; ++i)
                if ($util.Long)
                    (message.mapFixed64Fixed64[keys[i]] = $util.Long.fromValue(object.mapFixed64Fixed64[keys[i]])).unsigned = false;
                else if (typeof object.mapFixed64Fixed64[keys[i]] === "string")
                    message.mapFixed64Fixed64[keys[i]] = parseInt(object.mapFixed64Fixed64[keys[i]], 10);
                else if (typeof object.mapFixed64Fixed64[keys[i]] === "number")
                    message.mapFixed64Fixed64[keys[i]] = object.mapFixed64Fixed64[keys[i]];
                else if (typeof object.mapFixed64Fixed64[keys[i]] === "object")
                    message.mapFixed64Fixed64[keys[i]] = new $util.LongBits(object.mapFixed64Fixed64[keys[i]].low >>> 0, object.mapFixed64Fixed64[keys[i]].high >>> 0).toNumber();
        }
        if (object.mapSfixed32Sfixed32) {
            if (typeof object.mapSfixed32Sfixed32 !== "object")
                throw TypeError(".map_test_pb3.mapSfixed32Sfixed32: object expected");
            message.mapSfixed32Sfixed32 = {};
            for (let keys = Object.keys(object.mapSfixed32Sfixed32), i = 0; i < keys.length; ++i)
                message.mapSfixed32Sfixed32[keys[i]] = object.mapSfixed32Sfixed32[keys[i]] | 0;
        }
        if (object.mapSfixed64Sfixed64) {
            if (typeof object.mapSfixed64Sfixed64 !== "object")
                throw TypeError(".map_test_pb3.mapSfixed64Sfixed64: object expected");
            message.mapSfixed64Sfixed64 = {};
            for (let keys = Object.keys(object.mapSfixed64Sfixed64), i = 0; i < keys.length; ++i)
                if ($util.Long)
                    (message.mapSfixed64Sfixed64[keys[i]] = $util.Long.fromValue(object.mapSfixed64Sfixed64[keys[i]])).unsigned = false;
                else if (typeof object.mapSfixed64Sfixed64[keys[i]] === "string")
                    message.mapSfixed64Sfixed64[keys[i]] = parseInt(object.mapSfixed64Sfixed64[keys[i]], 10);
                else if (typeof object.mapSfixed64Sfixed64[keys[i]] === "number")
                    message.mapSfixed64Sfixed64[keys[i]] = object.mapSfixed64Sfixed64[keys[i]];
                else if (typeof object.mapSfixed64Sfixed64[keys[i]] === "object")
                    message.mapSfixed64Sfixed64[keys[i]] = new $util.LongBits(object.mapSfixed64Sfixed64[keys[i]].low >>> 0, object.mapSfixed64Sfixed64[keys[i]].high >>> 0).toNumber();
        }
        if (object.mapBoolBool) {
            if (typeof object.mapBoolBool !== "object")
                throw TypeError(".map_test_pb3.mapBoolBool: object expected");
            message.mapBoolBool = {};
            for (let keys = Object.keys(object.mapBoolBool), i = 0; i < keys.length; ++i)
                message.mapBoolBool[keys[i]] = Boolean(object.mapBoolBool[keys[i]]);
        }
        if (object.mapStringString) {
            if (typeof object.mapStringString !== "object")
                throw TypeError(".map_test_pb3.mapStringString: object expected");
            message.mapStringString = {};
            for (let keys = Object.keys(object.mapStringString), i = 0; i < keys.length; ++i)
                message.mapStringString[keys[i]] = String(object.mapStringString[keys[i]]);
        }
        if (object.mapStringFloat) {
            if (typeof object.mapStringFloat !== "object")
                throw TypeError(".map_test_pb3.mapStringFloat: object expected");
            message.mapStringFloat = {};
            for (let keys = Object.keys(object.mapStringFloat), i = 0; i < keys.length; ++i)
                message.mapStringFloat[keys[i]] = Number(object.mapStringFloat[keys[i]]);
        }
        if (object.mapStringDouble) {
            if (typeof object.mapStringDouble !== "object")
                throw TypeError(".map_test_pb3.mapStringDouble: object expected");
            message.mapStringDouble = {};
            for (let keys = Object.keys(object.mapStringDouble), i = 0; i < keys.length; ++i)
                message.mapStringDouble[keys[i]] = Number(object.mapStringDouble[keys[i]]);
        }
        if (object.mapStringBytes) {
            if (typeof object.mapStringBytes !== "object")
                throw TypeError(".map_test_pb3.mapStringBytes: object expected");
            message.mapStringBytes = {};
            for (let keys = Object.keys(object.mapStringBytes), i = 0; i < keys.length; ++i)
                if (typeof object.mapStringBytes[keys[i]] === "string")
                    $util.base64.decode(object.mapStringBytes[keys[i]], message.mapStringBytes[keys[i]] = $util.newBuffer($util.base64.length(object.mapStringBytes[keys[i]])), 0);
                else if (object.mapStringBytes[keys[i]].length >= 0)
                    message.mapStringBytes[keys[i]] = object.mapStringBytes[keys[i]];
        }
        if (object.mapStringEnum) {
            if (typeof object.mapStringEnum !== "object")
                throw TypeError(".map_test_pb3.mapStringEnum: object expected");
            message.mapStringEnum = {};
            for (let keys = Object.keys(object.mapStringEnum), i = 0; i < keys.length; ++i)
                switch (object.mapStringEnum[keys[i]]) {
                default:
                    if (typeof object.mapStringEnum[keys[i]] === "number") {
                        message.mapStringEnum[keys[i]] = object.mapStringEnum[keys[i]];
                        break;
                    }
                    break;
                case "UNKNOWN":
                case 0:
                    message.mapStringEnum[keys[i]] = 0;
                    break;
                case "ACTIVE":
                case 1:
                    message.mapStringEnum[keys[i]] = 1;
                    break;
                case "INACTIVE":
                case 2:
                    message.mapStringEnum[keys[i]] = 2;
                    break;
                }
        }
        if (object.mapStringMessage) {
            if (typeof object.mapStringMessage !== "object")
                throw TypeError(".map_test_pb3.mapStringMessage: object expected");
            message.mapStringMessage = {};
            for (let keys = Object.keys(object.mapStringMessage), i = 0; i < keys.length; ++i) {
                if (typeof object.mapStringMessage[keys[i]] !== "object")
                    throw TypeError(".map_test_pb3.mapStringMessage: object expected");
                message.mapStringMessage[keys[i]] = $root.map_test_pb3_inner.fromObject(object.mapStringMessage[keys[i]]);
            }
        }
        return message;
    };

    /**
     * Creates a plain object from a map_test_pb3 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof map_test_pb3
     * @static
     * @param {map_test_pb3} message map_test_pb3
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    map_test_pb3.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.objects || options.defaults) {
            object.mapInt32Int32 = {};
            object.mapInt64Int64 = {};
            object.mapUint32Uint32 = {};
            object.mapUint64Uint64 = {};
            object.mapSint32Sint32 = {};
            object.mapSint64Sint64 = {};
            object.mapFixed32Fixed32 = {};
            object.mapFixed64Fixed64 = {};
            object.mapSfixed32Sfixed32 = {};
            object.mapSfixed64Sfixed64 = {};
            object.mapBoolBool = {};
            object.mapStringString = {};
            object.mapStringFloat = {};
            object.mapStringDouble = {};
            object.mapStringBytes = {};
            object.mapStringEnum = {};
            object.mapStringMessage = {};
        }
        let keys2;
        if (message.mapInt32Int32 && (keys2 = Object.keys(message.mapInt32Int32)).length) {
            object.mapInt32Int32 = {};
            for (let j = 0; j < keys2.length; ++j)
                object.mapInt32Int32[keys2[j]] = message.mapInt32Int32[keys2[j]];
        }
        if (message.mapInt64Int64 && (keys2 = Object.keys(message.mapInt64Int64)).length) {
            object.mapInt64Int64 = {};
            for (let j = 0; j < keys2.length; ++j)
                if (typeof message.mapInt64Int64[keys2[j]] === "number")
                    object.mapInt64Int64[keys2[j]] = options.longs === String ? String(message.mapInt64Int64[keys2[j]]) : message.mapInt64Int64[keys2[j]];
                else
                    object.mapInt64Int64[keys2[j]] = options.longs === String ? $util.Long.prototype.toString.call(message.mapInt64Int64[keys2[j]]) : options.longs === Number ? new $util.LongBits(message.mapInt64Int64[keys2[j]].low >>> 0, message.mapInt64Int64[keys2[j]].high >>> 0).toNumber() : message.mapInt64Int64[keys2[j]];
        }
        if (message.mapUint32Uint32 && (keys2 = Object.keys(message.mapUint32Uint32)).length) {
            object.mapUint32Uint32 = {};
            for (let j = 0; j < keys2.length; ++j)
                object.mapUint32Uint32[keys2[j]] = message.mapUint32Uint32[keys2[j]];
        }
        if (message.mapUint64Uint64 && (keys2 = Object.keys(message.mapUint64Uint64)).length) {
            object.mapUint64Uint64 = {};
            for (let j = 0; j < keys2.length; ++j)
                if (typeof message.mapUint64Uint64[keys2[j]] === "number")
                    object.mapUint64Uint64[keys2[j]] = options.longs === String ? String(message.mapUint64Uint64[keys2[j]]) : message.mapUint64Uint64[keys2[j]];
                else
                    object.mapUint64Uint64[keys2[j]] = options.longs === String ? $util.Long.prototype.toString.call(message.mapUint64Uint64[keys2[j]]) : options.longs === Number ? new $util.LongBits(message.mapUint64Uint64[keys2[j]].low >>> 0, message.mapUint64Uint64[keys2[j]].high >>> 0).toNumber(true) : message.mapUint64Uint64[keys2[j]];
        }
        if (message.mapSint32Sint32 && (keys2 = Object.keys(message.mapSint32Sint32)).length) {
            object.mapSint32Sint32 = {};
            for (let j = 0; j < keys2.length; ++j)
                object.mapSint32Sint32[keys2[j]] = message.mapSint32Sint32[keys2[j]];
        }
        if (message.mapSint64Sint64 && (keys2 = Object.keys(message.mapSint64Sint64)).length) {
            object.mapSint64Sint64 = {};
            for (let j = 0; j < keys2.length; ++j)
                if (typeof message.mapSint64Sint64[keys2[j]] === "number")
                    object.mapSint64Sint64[keys2[j]] = options.longs === String ? String(message.mapSint64Sint64[keys2[j]]) : message.mapSint64Sint64[keys2[j]];
                else
                    object.mapSint64Sint64[keys2[j]] = options.longs === String ? $util.Long.prototype.toString.call(message.mapSint64Sint64[keys2[j]]) : options.longs === Number ? new $util.LongBits(message.mapSint64Sint64[keys2[j]].low >>> 0, message.mapSint64Sint64[keys2[j]].high >>> 0).toNumber() : message.mapSint64Sint64[keys2[j]];
        }
        if (message.mapFixed32Fixed32 && (keys2 = Object.keys(message.mapFixed32Fixed32)).length) {
            object.mapFixed32Fixed32 = {};
            for (let j = 0; j < keys2.length; ++j)
                object.mapFixed32Fixed32[keys2[j]] = message.mapFixed32Fixed32[keys2[j]];
        }
        if (message.mapFixed64Fixed64 && (keys2 = Object.keys(message.mapFixed64Fixed64)).length) {
            object.mapFixed64Fixed64 = {};
            for (let j = 0; j < keys2.length; ++j)
                if (typeof message.mapFixed64Fixed64[keys2[j]] === "number")
                    object.mapFixed64Fixed64[keys2[j]] = options.longs === String ? String(message.mapFixed64Fixed64[keys2[j]]) : message.mapFixed64Fixed64[keys2[j]];
                else
                    object.mapFixed64Fixed64[keys2[j]] = options.longs === String ? $util.Long.prototype.toString.call(message.mapFixed64Fixed64[keys2[j]]) : options.longs === Number ? new $util.LongBits(message.mapFixed64Fixed64[keys2[j]].low >>> 0, message.mapFixed64Fixed64[keys2[j]].high >>> 0).toNumber() : message.mapFixed64Fixed64[keys2[j]];
        }
        if (message.mapSfixed32Sfixed32 && (keys2 = Object.keys(message.mapSfixed32Sfixed32)).length) {
            object.mapSfixed32Sfixed32 = {};
            for (let j = 0; j < keys2.length; ++j)
                object.mapSfixed32Sfixed32[keys2[j]] = message.mapSfixed32Sfixed32[keys2[j]];
        }
        if (message.mapSfixed64Sfixed64 && (keys2 = Object.keys(message.mapSfixed64Sfixed64)).length) {
            object.mapSfixed64Sfixed64 = {};
            for (let j = 0; j < keys2.length; ++j)
                if (typeof message.mapSfixed64Sfixed64[keys2[j]] === "number")
                    object.mapSfixed64Sfixed64[keys2[j]] = options.longs === String ? String(message.mapSfixed64Sfixed64[keys2[j]]) : message.mapSfixed64Sfixed64[keys2[j]];
                else
                    object.mapSfixed64Sfixed64[keys2[j]] = options.longs === String ? $util.Long.prototype.toString.call(message.mapSfixed64Sfixed64[keys2[j]]) : options.longs === Number ? new $util.LongBits(message.mapSfixed64Sfixed64[keys2[j]].low >>> 0, message.mapSfixed64Sfixed64[keys2[j]].high >>> 0).toNumber() : message.mapSfixed64Sfixed64[keys2[j]];
        }
        if (message.mapBoolBool && (keys2 = Object.keys(message.mapBoolBool)).length) {
            object.mapBoolBool = {};
            for (let j = 0; j < keys2.length; ++j)
                object.mapBoolBool[keys2[j]] = message.mapBoolBool[keys2[j]];
        }
        if (message.mapStringString && (keys2 = Object.keys(message.mapStringString)).length) {
            object.mapStringString = {};
            for (let j = 0; j < keys2.length; ++j)
                object.mapStringString[keys2[j]] = message.mapStringString[keys2[j]];
        }
        if (message.mapStringFloat && (keys2 = Object.keys(message.mapStringFloat)).length) {
            object.mapStringFloat = {};
            for (let j = 0; j < keys2.length; ++j)
                object.mapStringFloat[keys2[j]] = options.json && !isFinite(message.mapStringFloat[keys2[j]]) ? String(message.mapStringFloat[keys2[j]]) : message.mapStringFloat[keys2[j]];
        }
        if (message.mapStringDouble && (keys2 = Object.keys(message.mapStringDouble)).length) {
            object.mapStringDouble = {};
            for (let j = 0; j < keys2.length; ++j)
                object.mapStringDouble[keys2[j]] = options.json && !isFinite(message.mapStringDouble[keys2[j]]) ? String(message.mapStringDouble[keys2[j]]) : message.mapStringDouble[keys2[j]];
        }
        if (message.mapStringBytes && (keys2 = Object.keys(message.mapStringBytes)).length) {
            object.mapStringBytes = {};
            for (let j = 0; j < keys2.length; ++j)
                object.mapStringBytes[keys2[j]] = options.bytes === String ? $util.base64.encode(message.mapStringBytes[keys2[j]], 0, message.mapStringBytes[keys2[j]].length) : options.bytes === Array ? Array.prototype.slice.call(message.mapStringBytes[keys2[j]]) : message.mapStringBytes[keys2[j]];
        }
        if (message.mapStringEnum && (keys2 = Object.keys(message.mapStringEnum)).length) {
            object.mapStringEnum = {};
            for (let j = 0; j < keys2.length; ++j)
                object.mapStringEnum[keys2[j]] = options.enums === String ? $root.map_test_pb3_enum[message.mapStringEnum[keys2[j]]] === undefined ? message.mapStringEnum[keys2[j]] : $root.map_test_pb3_enum[message.mapStringEnum[keys2[j]]] : message.mapStringEnum[keys2[j]];
        }
        if (message.mapStringMessage && (keys2 = Object.keys(message.mapStringMessage)).length) {
            object.mapStringMessage = {};
            for (let j = 0; j < keys2.length; ++j)
                object.mapStringMessage[keys2[j]] = $root.map_test_pb3_inner.toObject(message.mapStringMessage[keys2[j]], options);
        }
        return object;
    };

    /**
     * Converts this map_test_pb3 to JSON.
     * @function toJSON
     * @memberof map_test_pb3
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    map_test_pb3.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for map_test_pb3
     * @function getTypeUrl
     * @memberof map_test_pb3
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    map_test_pb3.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/map_test_pb3";
    };

    return map_test_pb3;
})();

export const nested_test_pb3 = $root.nested_test_pb3 = (() => {

    /**
     * Properties of a nested_test_pb3.
     * @exports Inested_test_pb3
     * @interface Inested_test_pb3
     * @property {nested_test_pb3.Inested_test_pb3_message|null} [nestedMessage] nested_test_pb3 nestedMessage
     * @property {nested_test_pb3.nested_test_pb3_enum|null} [nestedEnum] nested_test_pb3 nestedEnum
     */

    /**
     * Constructs a new nested_test_pb3.
     * @exports nested_test_pb3
     * @classdesc Represents a nested_test_pb3.
     * @implements Inested_test_pb3
     * @constructor
     * @param {Inested_test_pb3=} [properties] Properties to set
     */
    function nested_test_pb3(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * nested_test_pb3 nestedMessage.
     * @member {nested_test_pb3.Inested_test_pb3_message|null|undefined} nestedMessage
     * @memberof nested_test_pb3
     * @instance
     */
    nested_test_pb3.prototype.nestedMessage = null;

    /**
     * nested_test_pb3 nestedEnum.
     * @member {nested_test_pb3.nested_test_pb3_enum} nestedEnum
     * @memberof nested_test_pb3
     * @instance
     */
    nested_test_pb3.prototype.nestedEnum = 0;

    /**
     * Creates a new nested_test_pb3 instance using the specified properties.
     * @function create
     * @memberof nested_test_pb3
     * @static
     * @param {Inested_test_pb3=} [properties] Properties to set
     * @returns {nested_test_pb3} nested_test_pb3 instance
     */
    nested_test_pb3.create = function create(properties) {
        return new nested_test_pb3(properties);
    };

    /**
     * Encodes the specified nested_test_pb3 message. Does not implicitly {@link nested_test_pb3.verify|verify} messages.
     * @function encode
     * @memberof nested_test_pb3
     * @static
     * @param {Inested_test_pb3} message nested_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    nested_test_pb3.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.nestedMessage != null && Object.hasOwnProperty.call(message, "nestedMessage"))
            $root.nested_test_pb3.nested_test_pb3_message.encode(message.nestedMessage, writer.uint32(/* id 1, wireType 2 =*/10).fork()).ldelim();
        if (message.nestedEnum != null && Object.hasOwnProperty.call(message, "nestedEnum"))
            writer.uint32(/* id 2, wireType 0 =*/16).int32(message.nestedEnum);
        return writer;
    };

    /**
     * Encodes the specified nested_test_pb3 message, length delimited. Does not implicitly {@link nested_test_pb3.verify|verify} messages.
     * @function encodeDelimited
     * @memberof nested_test_pb3
     * @static
     * @param {Inested_test_pb3} message nested_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    nested_test_pb3.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a nested_test_pb3 message from the specified reader or buffer.
     * @function decode
     * @memberof nested_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {nested_test_pb3} nested_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    nested_test_pb3.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.nested_test_pb3();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.nestedMessage = $root.nested_test_pb3.nested_test_pb3_message.decode(reader, reader.uint32());
                    break;
                }
            case 2: {
                    message.nestedEnum = reader.int32();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes a nested_test_pb3 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof nested_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {nested_test_pb3} nested_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    nested_test_pb3.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a nested_test_pb3 message.
     * @function verify
     * @memberof nested_test_pb3
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    nested_test_pb3.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.nestedMessage != null && message.hasOwnProperty("nestedMessage")) {
            let error = $root.nested_test_pb3.nested_test_pb3_message.verify(message.nestedMessage);
            if (error)
                return "nestedMessage." + error;
        }
        if (message.nestedEnum != null && message.hasOwnProperty("nestedEnum"))
            switch (message.nestedEnum) {
            default:
                return "nestedEnum: enum value expected";
            case 0:
            case 1:
            case 2:
                break;
            }
        return null;
    };

    /**
     * Creates a nested_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof nested_test_pb3
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {nested_test_pb3} nested_test_pb3
     */
    nested_test_pb3.fromObject = function fromObject(object) {
        if (object instanceof $root.nested_test_pb3)
            return object;
        let message = new $root.nested_test_pb3();
        if (object.nestedMessage != null) {
            if (typeof object.nestedMessage !== "object")
                throw TypeError(".nested_test_pb3.nestedMessage: object expected");
            message.nestedMessage = $root.nested_test_pb3.nested_test_pb3_message.fromObject(object.nestedMessage);
        }
        switch (object.nestedEnum) {
        default:
            if (typeof object.nestedEnum === "number") {
                message.nestedEnum = object.nestedEnum;
                break;
            }
            break;
        case "UNKNOWN":
        case 0:
            message.nestedEnum = 0;
            break;
        case "ACTIVE":
        case 1:
            message.nestedEnum = 1;
            break;
        case "INACTIVE":
        case 2:
            message.nestedEnum = 2;
            break;
        }
        return message;
    };

    /**
     * Creates a plain object from a nested_test_pb3 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof nested_test_pb3
     * @static
     * @param {nested_test_pb3} message nested_test_pb3
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    nested_test_pb3.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults) {
            object.nestedMessage = null;
            object.nestedEnum = options.enums === String ? "UNKNOWN" : 0;
        }
        if (message.nestedMessage != null && message.hasOwnProperty("nestedMessage"))
            object.nestedMessage = $root.nested_test_pb3.nested_test_pb3_message.toObject(message.nestedMessage, options);
        if (message.nestedEnum != null && message.hasOwnProperty("nestedEnum"))
            object.nestedEnum = options.enums === String ? $root.nested_test_pb3.nested_test_pb3_enum[message.nestedEnum] === undefined ? message.nestedEnum : $root.nested_test_pb3.nested_test_pb3_enum[message.nestedEnum] : message.nestedEnum;
        return object;
    };

    /**
     * Converts this nested_test_pb3 to JSON.
     * @function toJSON
     * @memberof nested_test_pb3
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    nested_test_pb3.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for nested_test_pb3
     * @function getTypeUrl
     * @memberof nested_test_pb3
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    nested_test_pb3.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/nested_test_pb3";
    };

    nested_test_pb3.nested_test_pb3_message = (function() {

        /**
         * Properties of a nested_test_pb3_message.
         * @memberof nested_test_pb3
         * @interface Inested_test_pb3_message
         * @property {string|null} [content] nested_test_pb3_message content
         */

        /**
         * Constructs a new nested_test_pb3_message.
         * @memberof nested_test_pb3
         * @classdesc Represents a nested_test_pb3_message.
         * @implements Inested_test_pb3_message
         * @constructor
         * @param {nested_test_pb3.Inested_test_pb3_message=} [properties] Properties to set
         */
        function nested_test_pb3_message(properties) {
            if (properties)
                for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                    if (properties[keys[i]] != null)
                        this[keys[i]] = properties[keys[i]];
        }

        /**
         * nested_test_pb3_message content.
         * @member {string} content
         * @memberof nested_test_pb3.nested_test_pb3_message
         * @instance
         */
        nested_test_pb3_message.prototype.content = "";

        /**
         * Creates a new nested_test_pb3_message instance using the specified properties.
         * @function create
         * @memberof nested_test_pb3.nested_test_pb3_message
         * @static
         * @param {nested_test_pb3.Inested_test_pb3_message=} [properties] Properties to set
         * @returns {nested_test_pb3.nested_test_pb3_message} nested_test_pb3_message instance
         */
        nested_test_pb3_message.create = function create(properties) {
            return new nested_test_pb3_message(properties);
        };

        /**
         * Encodes the specified nested_test_pb3_message message. Does not implicitly {@link nested_test_pb3.nested_test_pb3_message.verify|verify} messages.
         * @function encode
         * @memberof nested_test_pb3.nested_test_pb3_message
         * @static
         * @param {nested_test_pb3.Inested_test_pb3_message} message nested_test_pb3_message message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        nested_test_pb3_message.encode = function encode(message, writer) {
            if (!writer)
                writer = $Writer.create();
            if (message.content != null && Object.hasOwnProperty.call(message, "content"))
                writer.uint32(/* id 1, wireType 2 =*/10).string(message.content);
            return writer;
        };

        /**
         * Encodes the specified nested_test_pb3_message message, length delimited. Does not implicitly {@link nested_test_pb3.nested_test_pb3_message.verify|verify} messages.
         * @function encodeDelimited
         * @memberof nested_test_pb3.nested_test_pb3_message
         * @static
         * @param {nested_test_pb3.Inested_test_pb3_message} message nested_test_pb3_message message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        nested_test_pb3_message.encodeDelimited = function encodeDelimited(message, writer) {
            return this.encode(message, writer).ldelim();
        };

        /**
         * Decodes a nested_test_pb3_message message from the specified reader or buffer.
         * @function decode
         * @memberof nested_test_pb3.nested_test_pb3_message
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @param {number} [length] Message length if known beforehand
         * @returns {nested_test_pb3.nested_test_pb3_message} nested_test_pb3_message
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        nested_test_pb3_message.decode = function decode(reader, length, error) {
            if (!(reader instanceof $Reader))
                reader = $Reader.create(reader);
            let end = length === undefined ? reader.len : reader.pos + length, message = new $root.nested_test_pb3.nested_test_pb3_message();
            while (reader.pos < end) {
                let tag = reader.uint32();
                if (tag === error)
                    break;
                switch (tag >>> 3) {
                case 1: {
                        message.content = reader.string();
                        break;
                    }
                default:
                    reader.skipType(tag & 7);
                    break;
                }
            }
            return message;
        };

        /**
         * Decodes a nested_test_pb3_message message from the specified reader or buffer, length delimited.
         * @function decodeDelimited
         * @memberof nested_test_pb3.nested_test_pb3_message
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @returns {nested_test_pb3.nested_test_pb3_message} nested_test_pb3_message
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        nested_test_pb3_message.decodeDelimited = function decodeDelimited(reader) {
            if (!(reader instanceof $Reader))
                reader = new $Reader(reader);
            return this.decode(reader, reader.uint32());
        };

        /**
         * Verifies a nested_test_pb3_message message.
         * @function verify
         * @memberof nested_test_pb3.nested_test_pb3_message
         * @static
         * @param {Object.<string,*>} message Plain object to verify
         * @returns {string|null} `null` if valid, otherwise the reason why it is not
         */
        nested_test_pb3_message.verify = function verify(message) {
            if (typeof message !== "object" || message === null)
                return "object expected";
            if (message.content != null && message.hasOwnProperty("content"))
                if (!$util.isString(message.content))
                    return "content: string expected";
            return null;
        };

        /**
         * Creates a nested_test_pb3_message message from a plain object. Also converts values to their respective internal types.
         * @function fromObject
         * @memberof nested_test_pb3.nested_test_pb3_message
         * @static
         * @param {Object.<string,*>} object Plain object
         * @returns {nested_test_pb3.nested_test_pb3_message} nested_test_pb3_message
         */
        nested_test_pb3_message.fromObject = function fromObject(object) {
            if (object instanceof $root.nested_test_pb3.nested_test_pb3_message)
                return object;
            let message = new $root.nested_test_pb3.nested_test_pb3_message();
            if (object.content != null)
                message.content = String(object.content);
            return message;
        };

        /**
         * Creates a plain object from a nested_test_pb3_message message. Also converts values to other types if specified.
         * @function toObject
         * @memberof nested_test_pb3.nested_test_pb3_message
         * @static
         * @param {nested_test_pb3.nested_test_pb3_message} message nested_test_pb3_message
         * @param {$protobuf.IConversionOptions} [options] Conversion options
         * @returns {Object.<string,*>} Plain object
         */
        nested_test_pb3_message.toObject = function toObject(message, options) {
            if (!options)
                options = {};
            let object = {};
            if (options.defaults)
                object.content = "";
            if (message.content != null && message.hasOwnProperty("content"))
                object.content = message.content;
            return object;
        };

        /**
         * Converts this nested_test_pb3_message to JSON.
         * @function toJSON
         * @memberof nested_test_pb3.nested_test_pb3_message
         * @instance
         * @returns {Object.<string,*>} JSON object
         */
        nested_test_pb3_message.prototype.toJSON = function toJSON() {
            return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
        };

        /**
         * Gets the default type url for nested_test_pb3_message
         * @function getTypeUrl
         * @memberof nested_test_pb3.nested_test_pb3_message
         * @static
         * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns {string} The default type url
         */
        nested_test_pb3_message.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
            if (typeUrlPrefix === undefined) {
                typeUrlPrefix = "type.googleapis.com";
            }
            return typeUrlPrefix + "/nested_test_pb3.nested_test_pb3_message";
        };

        return nested_test_pb3_message;
    })();

    /**
     * nested_test_pb3_enum enum.
     * @name nested_test_pb3.nested_test_pb3_enum
     * @enum {number}
     * @property {number} UNKNOWN=0 UNKNOWN value
     * @property {number} ACTIVE=1 ACTIVE value
     * @property {number} INACTIVE=2 INACTIVE value
     */
    nested_test_pb3.nested_test_pb3_enum = (function() {
        const valuesById = {}, values = Object.create(valuesById);
        values[valuesById[0] = "UNKNOWN"] = 0;
        values[valuesById[1] = "ACTIVE"] = 1;
        values[valuesById[2] = "INACTIVE"] = 2;
        return values;
    })();

    return nested_test_pb3;
})();

/**
 * oneof_test_pb3_enum enum.
 * @exports oneof_test_pb3_enum
 * @enum {number}
 * @property {number} ONEOF_TEST_PB3_UNKNOWN=0 ONEOF_TEST_PB3_UNKNOWN value
 * @property {number} ONEOF_TEST_PB3_ACTIVE=1 ONEOF_TEST_PB3_ACTIVE value
 * @property {number} ONEOF_TEST_PB3_INACTIVE=2 ONEOF_TEST_PB3_INACTIVE value
 */
export const oneof_test_pb3_enum = $root.oneof_test_pb3_enum = (() => {
    const valuesById = {}, values = Object.create(valuesById);
    values[valuesById[0] = "ONEOF_TEST_PB3_UNKNOWN"] = 0;
    values[valuesById[1] = "ONEOF_TEST_PB3_ACTIVE"] = 1;
    values[valuesById[2] = "ONEOF_TEST_PB3_INACTIVE"] = 2;
    return values;
})();

export const oneof_test_pb3_message = $root.oneof_test_pb3_message = (() => {

    /**
     * Properties of an oneof_test_pb3_message.
     * @exports Ioneof_test_pb3_message
     * @interface Ioneof_test_pb3_message
     * @property {string|null} [content] oneof_test_pb3_message content
     */

    /**
     * Constructs a new oneof_test_pb3_message.
     * @exports oneof_test_pb3_message
     * @classdesc Represents an oneof_test_pb3_message.
     * @implements Ioneof_test_pb3_message
     * @constructor
     * @param {Ioneof_test_pb3_message=} [properties] Properties to set
     */
    function oneof_test_pb3_message(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * oneof_test_pb3_message content.
     * @member {string} content
     * @memberof oneof_test_pb3_message
     * @instance
     */
    oneof_test_pb3_message.prototype.content = "";

    /**
     * Creates a new oneof_test_pb3_message instance using the specified properties.
     * @function create
     * @memberof oneof_test_pb3_message
     * @static
     * @param {Ioneof_test_pb3_message=} [properties] Properties to set
     * @returns {oneof_test_pb3_message} oneof_test_pb3_message instance
     */
    oneof_test_pb3_message.create = function create(properties) {
        return new oneof_test_pb3_message(properties);
    };

    /**
     * Encodes the specified oneof_test_pb3_message message. Does not implicitly {@link oneof_test_pb3_message.verify|verify} messages.
     * @function encode
     * @memberof oneof_test_pb3_message
     * @static
     * @param {Ioneof_test_pb3_message} message oneof_test_pb3_message message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    oneof_test_pb3_message.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.content != null && Object.hasOwnProperty.call(message, "content"))
            writer.uint32(/* id 1, wireType 2 =*/10).string(message.content);
        return writer;
    };

    /**
     * Encodes the specified oneof_test_pb3_message message, length delimited. Does not implicitly {@link oneof_test_pb3_message.verify|verify} messages.
     * @function encodeDelimited
     * @memberof oneof_test_pb3_message
     * @static
     * @param {Ioneof_test_pb3_message} message oneof_test_pb3_message message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    oneof_test_pb3_message.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes an oneof_test_pb3_message message from the specified reader or buffer.
     * @function decode
     * @memberof oneof_test_pb3_message
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {oneof_test_pb3_message} oneof_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    oneof_test_pb3_message.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.oneof_test_pb3_message();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.content = reader.string();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes an oneof_test_pb3_message message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof oneof_test_pb3_message
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {oneof_test_pb3_message} oneof_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    oneof_test_pb3_message.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies an oneof_test_pb3_message message.
     * @function verify
     * @memberof oneof_test_pb3_message
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    oneof_test_pb3_message.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.content != null && message.hasOwnProperty("content"))
            if (!$util.isString(message.content))
                return "content: string expected";
        return null;
    };

    /**
     * Creates an oneof_test_pb3_message message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof oneof_test_pb3_message
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {oneof_test_pb3_message} oneof_test_pb3_message
     */
    oneof_test_pb3_message.fromObject = function fromObject(object) {
        if (object instanceof $root.oneof_test_pb3_message)
            return object;
        let message = new $root.oneof_test_pb3_message();
        if (object.content != null)
            message.content = String(object.content);
        return message;
    };

    /**
     * Creates a plain object from an oneof_test_pb3_message message. Also converts values to other types if specified.
     * @function toObject
     * @memberof oneof_test_pb3_message
     * @static
     * @param {oneof_test_pb3_message} message oneof_test_pb3_message
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    oneof_test_pb3_message.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults)
            object.content = "";
        if (message.content != null && message.hasOwnProperty("content"))
            object.content = message.content;
        return object;
    };

    /**
     * Converts this oneof_test_pb3_message to JSON.
     * @function toJSON
     * @memberof oneof_test_pb3_message
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    oneof_test_pb3_message.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for oneof_test_pb3_message
     * @function getTypeUrl
     * @memberof oneof_test_pb3_message
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    oneof_test_pb3_message.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/oneof_test_pb3_message";
    };

    return oneof_test_pb3_message;
})();

export const oneof_test_pb3 = $root.oneof_test_pb3 = (() => {

    /**
     * Properties of an oneof_test_pb3.
     * @exports Ioneof_test_pb3
     * @interface Ioneof_test_pb3
     * @property {string|null} [stringInt32_0] oneof_test_pb3 stringInt32_0
     * @property {number|null} [stringInt32_1] oneof_test_pb3 stringInt32_1
     * @property {string|null} [stringEnum_0] oneof_test_pb3 stringEnum_0
     * @property {oneof_test_pb3_enum|null} [stringEnum_1] oneof_test_pb3 stringEnum_1
     * @property {string|null} [stringMessage_0] oneof_test_pb3 stringMessage_0
     * @property {Ioneof_test_pb3_message|null} [stringMessage_1] oneof_test_pb3 stringMessage_1
     * @property {string|null} [onlyone_0] oneof_test_pb3 onlyone_0
     */

    /**
     * Constructs a new oneof_test_pb3.
     * @exports oneof_test_pb3
     * @classdesc Represents an oneof_test_pb3.
     * @implements Ioneof_test_pb3
     * @constructor
     * @param {Ioneof_test_pb3=} [properties] Properties to set
     */
    function oneof_test_pb3(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * oneof_test_pb3 stringInt32_0.
     * @member {string|null|undefined} stringInt32_0
     * @memberof oneof_test_pb3
     * @instance
     */
    oneof_test_pb3.prototype.stringInt32_0 = null;

    /**
     * oneof_test_pb3 stringInt32_1.
     * @member {number|null|undefined} stringInt32_1
     * @memberof oneof_test_pb3
     * @instance
     */
    oneof_test_pb3.prototype.stringInt32_1 = null;

    /**
     * oneof_test_pb3 stringEnum_0.
     * @member {string|null|undefined} stringEnum_0
     * @memberof oneof_test_pb3
     * @instance
     */
    oneof_test_pb3.prototype.stringEnum_0 = null;

    /**
     * oneof_test_pb3 stringEnum_1.
     * @member {oneof_test_pb3_enum|null|undefined} stringEnum_1
     * @memberof oneof_test_pb3
     * @instance
     */
    oneof_test_pb3.prototype.stringEnum_1 = null;

    /**
     * oneof_test_pb3 stringMessage_0.
     * @member {string|null|undefined} stringMessage_0
     * @memberof oneof_test_pb3
     * @instance
     */
    oneof_test_pb3.prototype.stringMessage_0 = null;

    /**
     * oneof_test_pb3 stringMessage_1.
     * @member {Ioneof_test_pb3_message|null|undefined} stringMessage_1
     * @memberof oneof_test_pb3
     * @instance
     */
    oneof_test_pb3.prototype.stringMessage_1 = null;

    /**
     * oneof_test_pb3 onlyone_0.
     * @member {string|null|undefined} onlyone_0
     * @memberof oneof_test_pb3
     * @instance
     */
    oneof_test_pb3.prototype.onlyone_0 = null;

    // OneOf field names bound to virtual getters and setters
    let $oneOfFields;

    /**
     * oneof_test_pb3 stringInt32.
     * @member {"stringInt32_0"|"stringInt32_1"|undefined} stringInt32
     * @memberof oneof_test_pb3
     * @instance
     */
    Object.defineProperty(oneof_test_pb3.prototype, "stringInt32", {
        get: $util.oneOfGetter($oneOfFields = ["stringInt32_0", "stringInt32_1"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * oneof_test_pb3 stringEnum.
     * @member {"stringEnum_0"|"stringEnum_1"|undefined} stringEnum
     * @memberof oneof_test_pb3
     * @instance
     */
    Object.defineProperty(oneof_test_pb3.prototype, "stringEnum", {
        get: $util.oneOfGetter($oneOfFields = ["stringEnum_0", "stringEnum_1"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * oneof_test_pb3 stringMessage.
     * @member {"stringMessage_0"|"stringMessage_1"|undefined} stringMessage
     * @memberof oneof_test_pb3
     * @instance
     */
    Object.defineProperty(oneof_test_pb3.prototype, "stringMessage", {
        get: $util.oneOfGetter($oneOfFields = ["stringMessage_0", "stringMessage_1"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * oneof_test_pb3 onlyone.
     * @member {"onlyone_0"|undefined} onlyone
     * @memberof oneof_test_pb3
     * @instance
     */
    Object.defineProperty(oneof_test_pb3.prototype, "onlyone", {
        get: $util.oneOfGetter($oneOfFields = ["onlyone_0"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * Creates a new oneof_test_pb3 instance using the specified properties.
     * @function create
     * @memberof oneof_test_pb3
     * @static
     * @param {Ioneof_test_pb3=} [properties] Properties to set
     * @returns {oneof_test_pb3} oneof_test_pb3 instance
     */
    oneof_test_pb3.create = function create(properties) {
        return new oneof_test_pb3(properties);
    };

    /**
     * Encodes the specified oneof_test_pb3 message. Does not implicitly {@link oneof_test_pb3.verify|verify} messages.
     * @function encode
     * @memberof oneof_test_pb3
     * @static
     * @param {Ioneof_test_pb3} message oneof_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    oneof_test_pb3.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.stringInt32_0 != null && Object.hasOwnProperty.call(message, "stringInt32_0"))
            writer.uint32(/* id 1, wireType 2 =*/10).string(message.stringInt32_0);
        if (message.stringInt32_1 != null && Object.hasOwnProperty.call(message, "stringInt32_1"))
            writer.uint32(/* id 2, wireType 0 =*/16).int32(message.stringInt32_1);
        if (message.stringEnum_0 != null && Object.hasOwnProperty.call(message, "stringEnum_0"))
            writer.uint32(/* id 3, wireType 2 =*/26).string(message.stringEnum_0);
        if (message.stringEnum_1 != null && Object.hasOwnProperty.call(message, "stringEnum_1"))
            writer.uint32(/* id 4, wireType 0 =*/32).int32(message.stringEnum_1);
        if (message.stringMessage_0 != null && Object.hasOwnProperty.call(message, "stringMessage_0"))
            writer.uint32(/* id 7, wireType 2 =*/58).string(message.stringMessage_0);
        if (message.stringMessage_1 != null && Object.hasOwnProperty.call(message, "stringMessage_1"))
            $root.oneof_test_pb3_message.encode(message.stringMessage_1, writer.uint32(/* id 8, wireType 2 =*/66).fork()).ldelim();
        if (message.onlyone_0 != null && Object.hasOwnProperty.call(message, "onlyone_0"))
            writer.uint32(/* id 9, wireType 2 =*/74).string(message.onlyone_0);
        return writer;
    };

    /**
     * Encodes the specified oneof_test_pb3 message, length delimited. Does not implicitly {@link oneof_test_pb3.verify|verify} messages.
     * @function encodeDelimited
     * @memberof oneof_test_pb3
     * @static
     * @param {Ioneof_test_pb3} message oneof_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    oneof_test_pb3.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes an oneof_test_pb3 message from the specified reader or buffer.
     * @function decode
     * @memberof oneof_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {oneof_test_pb3} oneof_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    oneof_test_pb3.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.oneof_test_pb3();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.stringInt32_0 = reader.string();
                    break;
                }
            case 2: {
                    message.stringInt32_1 = reader.int32();
                    break;
                }
            case 3: {
                    message.stringEnum_0 = reader.string();
                    break;
                }
            case 4: {
                    message.stringEnum_1 = reader.int32();
                    break;
                }
            case 7: {
                    message.stringMessage_0 = reader.string();
                    break;
                }
            case 8: {
                    message.stringMessage_1 = $root.oneof_test_pb3_message.decode(reader, reader.uint32());
                    break;
                }
            case 9: {
                    message.onlyone_0 = reader.string();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes an oneof_test_pb3 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof oneof_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {oneof_test_pb3} oneof_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    oneof_test_pb3.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies an oneof_test_pb3 message.
     * @function verify
     * @memberof oneof_test_pb3
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    oneof_test_pb3.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        let properties = {};
        if (message.stringInt32_0 != null && message.hasOwnProperty("stringInt32_0")) {
            properties.stringInt32 = 1;
            if (!$util.isString(message.stringInt32_0))
                return "stringInt32_0: string expected";
        }
        if (message.stringInt32_1 != null && message.hasOwnProperty("stringInt32_1")) {
            if (properties.stringInt32 === 1)
                return "stringInt32: multiple values";
            properties.stringInt32 = 1;
            if (!$util.isInteger(message.stringInt32_1))
                return "stringInt32_1: integer expected";
        }
        if (message.stringEnum_0 != null && message.hasOwnProperty("stringEnum_0")) {
            properties.stringEnum = 1;
            if (!$util.isString(message.stringEnum_0))
                return "stringEnum_0: string expected";
        }
        if (message.stringEnum_1 != null && message.hasOwnProperty("stringEnum_1")) {
            if (properties.stringEnum === 1)
                return "stringEnum: multiple values";
            properties.stringEnum = 1;
            switch (message.stringEnum_1) {
            default:
                return "stringEnum_1: enum value expected";
            case 0:
            case 1:
            case 2:
                break;
            }
        }
        if (message.stringMessage_0 != null && message.hasOwnProperty("stringMessage_0")) {
            properties.stringMessage = 1;
            if (!$util.isString(message.stringMessage_0))
                return "stringMessage_0: string expected";
        }
        if (message.stringMessage_1 != null && message.hasOwnProperty("stringMessage_1")) {
            if (properties.stringMessage === 1)
                return "stringMessage: multiple values";
            properties.stringMessage = 1;
            {
                let error = $root.oneof_test_pb3_message.verify(message.stringMessage_1);
                if (error)
                    return "stringMessage_1." + error;
            }
        }
        if (message.onlyone_0 != null && message.hasOwnProperty("onlyone_0")) {
            properties.onlyone = 1;
            if (!$util.isString(message.onlyone_0))
                return "onlyone_0: string expected";
        }
        return null;
    };

    /**
     * Creates an oneof_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof oneof_test_pb3
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {oneof_test_pb3} oneof_test_pb3
     */
    oneof_test_pb3.fromObject = function fromObject(object) {
        if (object instanceof $root.oneof_test_pb3)
            return object;
        let message = new $root.oneof_test_pb3();
        if (object.stringInt32_0 != null)
            message.stringInt32_0 = String(object.stringInt32_0);
        if (object.stringInt32_1 != null)
            message.stringInt32_1 = object.stringInt32_1 | 0;
        if (object.stringEnum_0 != null)
            message.stringEnum_0 = String(object.stringEnum_0);
        switch (object.stringEnum_1) {
        default:
            if (typeof object.stringEnum_1 === "number") {
                message.stringEnum_1 = object.stringEnum_1;
                break;
            }
            break;
        case "ONEOF_TEST_PB3_UNKNOWN":
        case 0:
            message.stringEnum_1 = 0;
            break;
        case "ONEOF_TEST_PB3_ACTIVE":
        case 1:
            message.stringEnum_1 = 1;
            break;
        case "ONEOF_TEST_PB3_INACTIVE":
        case 2:
            message.stringEnum_1 = 2;
            break;
        }
        if (object.stringMessage_0 != null)
            message.stringMessage_0 = String(object.stringMessage_0);
        if (object.stringMessage_1 != null) {
            if (typeof object.stringMessage_1 !== "object")
                throw TypeError(".oneof_test_pb3.stringMessage_1: object expected");
            message.stringMessage_1 = $root.oneof_test_pb3_message.fromObject(object.stringMessage_1);
        }
        if (object.onlyone_0 != null)
            message.onlyone_0 = String(object.onlyone_0);
        return message;
    };

    /**
     * Creates a plain object from an oneof_test_pb3 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof oneof_test_pb3
     * @static
     * @param {oneof_test_pb3} message oneof_test_pb3
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    oneof_test_pb3.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (message.stringInt32_0 != null && message.hasOwnProperty("stringInt32_0")) {
            object.stringInt32_0 = message.stringInt32_0;
            if (options.oneofs)
                object.stringInt32 = "stringInt32_0";
        }
        if (message.stringInt32_1 != null && message.hasOwnProperty("stringInt32_1")) {
            object.stringInt32_1 = message.stringInt32_1;
            if (options.oneofs)
                object.stringInt32 = "stringInt32_1";
        }
        if (message.stringEnum_0 != null && message.hasOwnProperty("stringEnum_0")) {
            object.stringEnum_0 = message.stringEnum_0;
            if (options.oneofs)
                object.stringEnum = "stringEnum_0";
        }
        if (message.stringEnum_1 != null && message.hasOwnProperty("stringEnum_1")) {
            object.stringEnum_1 = options.enums === String ? $root.oneof_test_pb3_enum[message.stringEnum_1] === undefined ? message.stringEnum_1 : $root.oneof_test_pb3_enum[message.stringEnum_1] : message.stringEnum_1;
            if (options.oneofs)
                object.stringEnum = "stringEnum_1";
        }
        if (message.stringMessage_0 != null && message.hasOwnProperty("stringMessage_0")) {
            object.stringMessage_0 = message.stringMessage_0;
            if (options.oneofs)
                object.stringMessage = "stringMessage_0";
        }
        if (message.stringMessage_1 != null && message.hasOwnProperty("stringMessage_1")) {
            object.stringMessage_1 = $root.oneof_test_pb3_message.toObject(message.stringMessage_1, options);
            if (options.oneofs)
                object.stringMessage = "stringMessage_1";
        }
        if (message.onlyone_0 != null && message.hasOwnProperty("onlyone_0")) {
            object.onlyone_0 = message.onlyone_0;
            if (options.oneofs)
                object.onlyone = "onlyone_0";
        }
        return object;
    };

    /**
     * Converts this oneof_test_pb3 to JSON.
     * @function toJSON
     * @memberof oneof_test_pb3
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    oneof_test_pb3.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for oneof_test_pb3
     * @function getTypeUrl
     * @memberof oneof_test_pb3
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    oneof_test_pb3.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/oneof_test_pb3";
    };

    return oneof_test_pb3;
})();

/**
 * optional_test_pb2_enum enum.
 * @exports optional_test_pb2_enum
 * @enum {number}
 * @property {number} OPTIONAL_TEST_PB2_UNKNOWN=0 OPTIONAL_TEST_PB2_UNKNOWN value
 * @property {number} OPTIONAL_TEST_PB2_ACTIVE=1 OPTIONAL_TEST_PB2_ACTIVE value
 * @property {number} OPTIONAL_TEST_PB2_INACTIVE=2 OPTIONAL_TEST_PB2_INACTIVE value
 */
export const optional_test_pb2_enum = $root.optional_test_pb2_enum = (() => {
    const valuesById = {}, values = Object.create(valuesById);
    values[valuesById[0] = "OPTIONAL_TEST_PB2_UNKNOWN"] = 0;
    values[valuesById[1] = "OPTIONAL_TEST_PB2_ACTIVE"] = 1;
    values[valuesById[2] = "OPTIONAL_TEST_PB2_INACTIVE"] = 2;
    return values;
})();

export const optional_test_pb2_message = $root.optional_test_pb2_message = (() => {

    /**
     * Properties of an optional_test_pb2_message.
     * @exports Ioptional_test_pb2_message
     * @interface Ioptional_test_pb2_message
     * @property {string|null} [content] optional_test_pb2_message content
     */

    /**
     * Constructs a new optional_test_pb2_message.
     * @exports optional_test_pb2_message
     * @classdesc Represents an optional_test_pb2_message.
     * @implements Ioptional_test_pb2_message
     * @constructor
     * @param {Ioptional_test_pb2_message=} [properties] Properties to set
     */
    function optional_test_pb2_message(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * optional_test_pb2_message content.
     * @member {string} content
     * @memberof optional_test_pb2_message
     * @instance
     */
    optional_test_pb2_message.prototype.content = "";

    /**
     * Creates a new optional_test_pb2_message instance using the specified properties.
     * @function create
     * @memberof optional_test_pb2_message
     * @static
     * @param {Ioptional_test_pb2_message=} [properties] Properties to set
     * @returns {optional_test_pb2_message} optional_test_pb2_message instance
     */
    optional_test_pb2_message.create = function create(properties) {
        return new optional_test_pb2_message(properties);
    };

    /**
     * Encodes the specified optional_test_pb2_message message. Does not implicitly {@link optional_test_pb2_message.verify|verify} messages.
     * @function encode
     * @memberof optional_test_pb2_message
     * @static
     * @param {Ioptional_test_pb2_message} message optional_test_pb2_message message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    optional_test_pb2_message.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.content != null && Object.hasOwnProperty.call(message, "content"))
            writer.uint32(/* id 1, wireType 2 =*/10).string(message.content);
        return writer;
    };

    /**
     * Encodes the specified optional_test_pb2_message message, length delimited. Does not implicitly {@link optional_test_pb2_message.verify|verify} messages.
     * @function encodeDelimited
     * @memberof optional_test_pb2_message
     * @static
     * @param {Ioptional_test_pb2_message} message optional_test_pb2_message message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    optional_test_pb2_message.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes an optional_test_pb2_message message from the specified reader or buffer.
     * @function decode
     * @memberof optional_test_pb2_message
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {optional_test_pb2_message} optional_test_pb2_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    optional_test_pb2_message.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.optional_test_pb2_message();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.content = reader.string();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes an optional_test_pb2_message message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof optional_test_pb2_message
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {optional_test_pb2_message} optional_test_pb2_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    optional_test_pb2_message.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies an optional_test_pb2_message message.
     * @function verify
     * @memberof optional_test_pb2_message
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    optional_test_pb2_message.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.content != null && message.hasOwnProperty("content"))
            if (!$util.isString(message.content))
                return "content: string expected";
        return null;
    };

    /**
     * Creates an optional_test_pb2_message message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof optional_test_pb2_message
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {optional_test_pb2_message} optional_test_pb2_message
     */
    optional_test_pb2_message.fromObject = function fromObject(object) {
        if (object instanceof $root.optional_test_pb2_message)
            return object;
        let message = new $root.optional_test_pb2_message();
        if (object.content != null)
            message.content = String(object.content);
        return message;
    };

    /**
     * Creates a plain object from an optional_test_pb2_message message. Also converts values to other types if specified.
     * @function toObject
     * @memberof optional_test_pb2_message
     * @static
     * @param {optional_test_pb2_message} message optional_test_pb2_message
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    optional_test_pb2_message.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults)
            object.content = "";
        if (message.content != null && message.hasOwnProperty("content"))
            object.content = message.content;
        return object;
    };

    /**
     * Converts this optional_test_pb2_message to JSON.
     * @function toJSON
     * @memberof optional_test_pb2_message
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    optional_test_pb2_message.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for optional_test_pb2_message
     * @function getTypeUrl
     * @memberof optional_test_pb2_message
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    optional_test_pb2_message.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/optional_test_pb2_message";
    };

    return optional_test_pb2_message;
})();

export const optional_test_pb2 = $root.optional_test_pb2 = (() => {

    /**
     * Properties of an optional_test_pb2.
     * @exports Ioptional_test_pb2
     * @interface Ioptional_test_pb2
     * @property {string|null} [optionalStringNoDefault] optional_test_pb2 optionalStringNoDefault
     * @property {string|null} [optionalStringHasDefault] optional_test_pb2 optionalStringHasDefault
     * @property {optional_test_pb2_enum|null} [optionalEnumNoDefault] optional_test_pb2 optionalEnumNoDefault
     * @property {optional_test_pb2_enum|null} [optionalEnumHasDefault] optional_test_pb2 optionalEnumHasDefault
     * @property {Ioptional_test_pb2_message|null} [optionalMessage] optional_test_pb2 optionalMessage
     * @property {number|Long|null} [optionalInt64NoDefault] optional_test_pb2 optionalInt64NoDefault
     * @property {number|Long|null} [optionalInt64HasDefault] optional_test_pb2 optionalInt64HasDefault
     */

    /**
     * Constructs a new optional_test_pb2.
     * @exports optional_test_pb2
     * @classdesc Represents an optional_test_pb2.
     * @implements Ioptional_test_pb2
     * @constructor
     * @param {Ioptional_test_pb2=} [properties] Properties to set
     */
    function optional_test_pb2(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * optional_test_pb2 optionalStringNoDefault.
     * @member {string} optionalStringNoDefault
     * @memberof optional_test_pb2
     * @instance
     */
    optional_test_pb2.prototype.optionalStringNoDefault = "";

    /**
     * optional_test_pb2 optionalStringHasDefault.
     * @member {string} optionalStringHasDefault
     * @memberof optional_test_pb2
     * @instance
     */
    optional_test_pb2.prototype.optionalStringHasDefault = "default_string";

    /**
     * optional_test_pb2 optionalEnumNoDefault.
     * @member {optional_test_pb2_enum} optionalEnumNoDefault
     * @memberof optional_test_pb2
     * @instance
     */
    optional_test_pb2.prototype.optionalEnumNoDefault = 0;

    /**
     * optional_test_pb2 optionalEnumHasDefault.
     * @member {optional_test_pb2_enum} optionalEnumHasDefault
     * @memberof optional_test_pb2
     * @instance
     */
    optional_test_pb2.prototype.optionalEnumHasDefault = 1;

    /**
     * optional_test_pb2 optionalMessage.
     * @member {Ioptional_test_pb2_message|null|undefined} optionalMessage
     * @memberof optional_test_pb2
     * @instance
     */
    optional_test_pb2.prototype.optionalMessage = null;

    /**
     * optional_test_pb2 optionalInt64NoDefault.
     * @member {number|Long} optionalInt64NoDefault
     * @memberof optional_test_pb2
     * @instance
     */
    optional_test_pb2.prototype.optionalInt64NoDefault = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * optional_test_pb2 optionalInt64HasDefault.
     * @member {number|Long} optionalInt64HasDefault
     * @memberof optional_test_pb2
     * @instance
     */
    optional_test_pb2.prototype.optionalInt64HasDefault = $util.Long ? $util.Long.fromBits(-1,2147483647,false) : 9223372036854776000;

    /**
     * Creates a new optional_test_pb2 instance using the specified properties.
     * @function create
     * @memberof optional_test_pb2
     * @static
     * @param {Ioptional_test_pb2=} [properties] Properties to set
     * @returns {optional_test_pb2} optional_test_pb2 instance
     */
    optional_test_pb2.create = function create(properties) {
        return new optional_test_pb2(properties);
    };

    /**
     * Encodes the specified optional_test_pb2 message. Does not implicitly {@link optional_test_pb2.verify|verify} messages.
     * @function encode
     * @memberof optional_test_pb2
     * @static
     * @param {Ioptional_test_pb2} message optional_test_pb2 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    optional_test_pb2.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.optionalStringNoDefault != null && Object.hasOwnProperty.call(message, "optionalStringNoDefault"))
            writer.uint32(/* id 1, wireType 2 =*/10).string(message.optionalStringNoDefault);
        if (message.optionalStringHasDefault != null && Object.hasOwnProperty.call(message, "optionalStringHasDefault"))
            writer.uint32(/* id 2, wireType 2 =*/18).string(message.optionalStringHasDefault);
        if (message.optionalEnumNoDefault != null && Object.hasOwnProperty.call(message, "optionalEnumNoDefault"))
            writer.uint32(/* id 3, wireType 0 =*/24).int32(message.optionalEnumNoDefault);
        if (message.optionalEnumHasDefault != null && Object.hasOwnProperty.call(message, "optionalEnumHasDefault"))
            writer.uint32(/* id 4, wireType 0 =*/32).int32(message.optionalEnumHasDefault);
        if (message.optionalMessage != null && Object.hasOwnProperty.call(message, "optionalMessage"))
            $root.optional_test_pb2_message.encode(message.optionalMessage, writer.uint32(/* id 5, wireType 2 =*/42).fork()).ldelim();
        if (message.optionalInt64NoDefault != null && Object.hasOwnProperty.call(message, "optionalInt64NoDefault"))
            writer.uint32(/* id 6, wireType 0 =*/48).int64(message.optionalInt64NoDefault);
        if (message.optionalInt64HasDefault != null && Object.hasOwnProperty.call(message, "optionalInt64HasDefault"))
            writer.uint32(/* id 7, wireType 0 =*/56).int64(message.optionalInt64HasDefault);
        return writer;
    };

    /**
     * Encodes the specified optional_test_pb2 message, length delimited. Does not implicitly {@link optional_test_pb2.verify|verify} messages.
     * @function encodeDelimited
     * @memberof optional_test_pb2
     * @static
     * @param {Ioptional_test_pb2} message optional_test_pb2 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    optional_test_pb2.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes an optional_test_pb2 message from the specified reader or buffer.
     * @function decode
     * @memberof optional_test_pb2
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {optional_test_pb2} optional_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    optional_test_pb2.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.optional_test_pb2();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.optionalStringNoDefault = reader.string();
                    break;
                }
            case 2: {
                    message.optionalStringHasDefault = reader.string();
                    break;
                }
            case 3: {
                    message.optionalEnumNoDefault = reader.int32();
                    break;
                }
            case 4: {
                    message.optionalEnumHasDefault = reader.int32();
                    break;
                }
            case 5: {
                    message.optionalMessage = $root.optional_test_pb2_message.decode(reader, reader.uint32());
                    break;
                }
            case 6: {
                    message.optionalInt64NoDefault = reader.int64();
                    break;
                }
            case 7: {
                    message.optionalInt64HasDefault = reader.int64();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes an optional_test_pb2 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof optional_test_pb2
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {optional_test_pb2} optional_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    optional_test_pb2.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies an optional_test_pb2 message.
     * @function verify
     * @memberof optional_test_pb2
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    optional_test_pb2.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.optionalStringNoDefault != null && message.hasOwnProperty("optionalStringNoDefault"))
            if (!$util.isString(message.optionalStringNoDefault))
                return "optionalStringNoDefault: string expected";
        if (message.optionalStringHasDefault != null && message.hasOwnProperty("optionalStringHasDefault"))
            if (!$util.isString(message.optionalStringHasDefault))
                return "optionalStringHasDefault: string expected";
        if (message.optionalEnumNoDefault != null && message.hasOwnProperty("optionalEnumNoDefault"))
            switch (message.optionalEnumNoDefault) {
            default:
                return "optionalEnumNoDefault: enum value expected";
            case 0:
            case 1:
            case 2:
                break;
            }
        if (message.optionalEnumHasDefault != null && message.hasOwnProperty("optionalEnumHasDefault"))
            switch (message.optionalEnumHasDefault) {
            default:
                return "optionalEnumHasDefault: enum value expected";
            case 0:
            case 1:
            case 2:
                break;
            }
        if (message.optionalMessage != null && message.hasOwnProperty("optionalMessage")) {
            let error = $root.optional_test_pb2_message.verify(message.optionalMessage);
            if (error)
                return "optionalMessage." + error;
        }
        if (message.optionalInt64NoDefault != null && message.hasOwnProperty("optionalInt64NoDefault"))
            if (!$util.isInteger(message.optionalInt64NoDefault) && !(message.optionalInt64NoDefault && $util.isInteger(message.optionalInt64NoDefault.low) && $util.isInteger(message.optionalInt64NoDefault.high)))
                return "optionalInt64NoDefault: integer|Long expected";
        if (message.optionalInt64HasDefault != null && message.hasOwnProperty("optionalInt64HasDefault"))
            if (!$util.isInteger(message.optionalInt64HasDefault) && !(message.optionalInt64HasDefault && $util.isInteger(message.optionalInt64HasDefault.low) && $util.isInteger(message.optionalInt64HasDefault.high)))
                return "optionalInt64HasDefault: integer|Long expected";
        return null;
    };

    /**
     * Creates an optional_test_pb2 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof optional_test_pb2
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {optional_test_pb2} optional_test_pb2
     */
    optional_test_pb2.fromObject = function fromObject(object) {
        if (object instanceof $root.optional_test_pb2)
            return object;
        let message = new $root.optional_test_pb2();
        if (object.optionalStringNoDefault != null)
            message.optionalStringNoDefault = String(object.optionalStringNoDefault);
        if (object.optionalStringHasDefault != null)
            message.optionalStringHasDefault = String(object.optionalStringHasDefault);
        switch (object.optionalEnumNoDefault) {
        default:
            if (typeof object.optionalEnumNoDefault === "number") {
                message.optionalEnumNoDefault = object.optionalEnumNoDefault;
                break;
            }
            break;
        case "OPTIONAL_TEST_PB2_UNKNOWN":
        case 0:
            message.optionalEnumNoDefault = 0;
            break;
        case "OPTIONAL_TEST_PB2_ACTIVE":
        case 1:
            message.optionalEnumNoDefault = 1;
            break;
        case "OPTIONAL_TEST_PB2_INACTIVE":
        case 2:
            message.optionalEnumNoDefault = 2;
            break;
        }
        switch (object.optionalEnumHasDefault) {
        case "OPTIONAL_TEST_PB2_UNKNOWN":
        case 0:
            message.optionalEnumHasDefault = 0;
            break;
        default:
            if (typeof object.optionalEnumHasDefault === "number") {
                message.optionalEnumHasDefault = object.optionalEnumHasDefault;
                break;
            }
            break;
        case "OPTIONAL_TEST_PB2_ACTIVE":
        case 1:
            message.optionalEnumHasDefault = 1;
            break;
        case "OPTIONAL_TEST_PB2_INACTIVE":
        case 2:
            message.optionalEnumHasDefault = 2;
            break;
        }
        if (object.optionalMessage != null) {
            if (typeof object.optionalMessage !== "object")
                throw TypeError(".optional_test_pb2.optionalMessage: object expected");
            message.optionalMessage = $root.optional_test_pb2_message.fromObject(object.optionalMessage);
        }
        if (object.optionalInt64NoDefault != null)
            if ($util.Long)
                (message.optionalInt64NoDefault = $util.Long.fromValue(object.optionalInt64NoDefault)).unsigned = false;
            else if (typeof object.optionalInt64NoDefault === "string")
                message.optionalInt64NoDefault = parseInt(object.optionalInt64NoDefault, 10);
            else if (typeof object.optionalInt64NoDefault === "number")
                message.optionalInt64NoDefault = object.optionalInt64NoDefault;
            else if (typeof object.optionalInt64NoDefault === "object")
                message.optionalInt64NoDefault = new $util.LongBits(object.optionalInt64NoDefault.low >>> 0, object.optionalInt64NoDefault.high >>> 0).toNumber();
        if (object.optionalInt64HasDefault != null)
            if ($util.Long)
                (message.optionalInt64HasDefault = $util.Long.fromValue(object.optionalInt64HasDefault)).unsigned = false;
            else if (typeof object.optionalInt64HasDefault === "string")
                message.optionalInt64HasDefault = parseInt(object.optionalInt64HasDefault, 10);
            else if (typeof object.optionalInt64HasDefault === "number")
                message.optionalInt64HasDefault = object.optionalInt64HasDefault;
            else if (typeof object.optionalInt64HasDefault === "object")
                message.optionalInt64HasDefault = new $util.LongBits(object.optionalInt64HasDefault.low >>> 0, object.optionalInt64HasDefault.high >>> 0).toNumber();
        return message;
    };

    /**
     * Creates a plain object from an optional_test_pb2 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof optional_test_pb2
     * @static
     * @param {optional_test_pb2} message optional_test_pb2
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    optional_test_pb2.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults) {
            object.optionalStringNoDefault = "";
            object.optionalStringHasDefault = "default_string";
            object.optionalEnumNoDefault = options.enums === String ? "OPTIONAL_TEST_PB2_UNKNOWN" : 0;
            object.optionalEnumHasDefault = options.enums === String ? "OPTIONAL_TEST_PB2_ACTIVE" : 1;
            object.optionalMessage = null;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.optionalInt64NoDefault = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.optionalInt64NoDefault = options.longs === String ? "0" : 0;
            if ($util.Long) {
                let long = new $util.Long(-1, 2147483647, false);
                object.optionalInt64HasDefault = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.optionalInt64HasDefault = options.longs === String ? "9223372036854775807" : 9223372036854776000;
        }
        if (message.optionalStringNoDefault != null && message.hasOwnProperty("optionalStringNoDefault"))
            object.optionalStringNoDefault = message.optionalStringNoDefault;
        if (message.optionalStringHasDefault != null && message.hasOwnProperty("optionalStringHasDefault"))
            object.optionalStringHasDefault = message.optionalStringHasDefault;
        if (message.optionalEnumNoDefault != null && message.hasOwnProperty("optionalEnumNoDefault"))
            object.optionalEnumNoDefault = options.enums === String ? $root.optional_test_pb2_enum[message.optionalEnumNoDefault] === undefined ? message.optionalEnumNoDefault : $root.optional_test_pb2_enum[message.optionalEnumNoDefault] : message.optionalEnumNoDefault;
        if (message.optionalEnumHasDefault != null && message.hasOwnProperty("optionalEnumHasDefault"))
            object.optionalEnumHasDefault = options.enums === String ? $root.optional_test_pb2_enum[message.optionalEnumHasDefault] === undefined ? message.optionalEnumHasDefault : $root.optional_test_pb2_enum[message.optionalEnumHasDefault] : message.optionalEnumHasDefault;
        if (message.optionalMessage != null && message.hasOwnProperty("optionalMessage"))
            object.optionalMessage = $root.optional_test_pb2_message.toObject(message.optionalMessage, options);
        if (message.optionalInt64NoDefault != null && message.hasOwnProperty("optionalInt64NoDefault"))
            if (typeof message.optionalInt64NoDefault === "number")
                object.optionalInt64NoDefault = options.longs === String ? String(message.optionalInt64NoDefault) : message.optionalInt64NoDefault;
            else
                object.optionalInt64NoDefault = options.longs === String ? $util.Long.prototype.toString.call(message.optionalInt64NoDefault) : options.longs === Number ? new $util.LongBits(message.optionalInt64NoDefault.low >>> 0, message.optionalInt64NoDefault.high >>> 0).toNumber() : message.optionalInt64NoDefault;
        if (message.optionalInt64HasDefault != null && message.hasOwnProperty("optionalInt64HasDefault"))
            if (typeof message.optionalInt64HasDefault === "number")
                object.optionalInt64HasDefault = options.longs === String ? String(message.optionalInt64HasDefault) : message.optionalInt64HasDefault;
            else
                object.optionalInt64HasDefault = options.longs === String ? $util.Long.prototype.toString.call(message.optionalInt64HasDefault) : options.longs === Number ? new $util.LongBits(message.optionalInt64HasDefault.low >>> 0, message.optionalInt64HasDefault.high >>> 0).toNumber() : message.optionalInt64HasDefault;
        return object;
    };

    /**
     * Converts this optional_test_pb2 to JSON.
     * @function toJSON
     * @memberof optional_test_pb2
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    optional_test_pb2.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for optional_test_pb2
     * @function getTypeUrl
     * @memberof optional_test_pb2
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    optional_test_pb2.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/optional_test_pb2";
    };

    return optional_test_pb2;
})();

/**
 * optional_test_pb3_enum enum.
 * @exports optional_test_pb3_enum
 * @enum {number}
 * @property {number} OPTIONAL_TEST_PB3_UNKNOWN=0 OPTIONAL_TEST_PB3_UNKNOWN value
 * @property {number} OPTIONAL_TEST_PB3_ACTIVE=1 OPTIONAL_TEST_PB3_ACTIVE value
 * @property {number} OPTIONAL_TEST_PB3_INACTIVE=2 OPTIONAL_TEST_PB3_INACTIVE value
 */
export const optional_test_pb3_enum = $root.optional_test_pb3_enum = (() => {
    const valuesById = {}, values = Object.create(valuesById);
    values[valuesById[0] = "OPTIONAL_TEST_PB3_UNKNOWN"] = 0;
    values[valuesById[1] = "OPTIONAL_TEST_PB3_ACTIVE"] = 1;
    values[valuesById[2] = "OPTIONAL_TEST_PB3_INACTIVE"] = 2;
    return values;
})();

export const optional_test_pb3_message = $root.optional_test_pb3_message = (() => {

    /**
     * Properties of an optional_test_pb3_message.
     * @exports Ioptional_test_pb3_message
     * @interface Ioptional_test_pb3_message
     * @property {string|null} [content] optional_test_pb3_message content
     */

    /**
     * Constructs a new optional_test_pb3_message.
     * @exports optional_test_pb3_message
     * @classdesc Represents an optional_test_pb3_message.
     * @implements Ioptional_test_pb3_message
     * @constructor
     * @param {Ioptional_test_pb3_message=} [properties] Properties to set
     */
    function optional_test_pb3_message(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * optional_test_pb3_message content.
     * @member {string} content
     * @memberof optional_test_pb3_message
     * @instance
     */
    optional_test_pb3_message.prototype.content = "";

    /**
     * Creates a new optional_test_pb3_message instance using the specified properties.
     * @function create
     * @memberof optional_test_pb3_message
     * @static
     * @param {Ioptional_test_pb3_message=} [properties] Properties to set
     * @returns {optional_test_pb3_message} optional_test_pb3_message instance
     */
    optional_test_pb3_message.create = function create(properties) {
        return new optional_test_pb3_message(properties);
    };

    /**
     * Encodes the specified optional_test_pb3_message message. Does not implicitly {@link optional_test_pb3_message.verify|verify} messages.
     * @function encode
     * @memberof optional_test_pb3_message
     * @static
     * @param {Ioptional_test_pb3_message} message optional_test_pb3_message message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    optional_test_pb3_message.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.content != null && Object.hasOwnProperty.call(message, "content"))
            writer.uint32(/* id 1, wireType 2 =*/10).string(message.content);
        return writer;
    };

    /**
     * Encodes the specified optional_test_pb3_message message, length delimited. Does not implicitly {@link optional_test_pb3_message.verify|verify} messages.
     * @function encodeDelimited
     * @memberof optional_test_pb3_message
     * @static
     * @param {Ioptional_test_pb3_message} message optional_test_pb3_message message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    optional_test_pb3_message.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes an optional_test_pb3_message message from the specified reader or buffer.
     * @function decode
     * @memberof optional_test_pb3_message
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {optional_test_pb3_message} optional_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    optional_test_pb3_message.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.optional_test_pb3_message();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.content = reader.string();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes an optional_test_pb3_message message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof optional_test_pb3_message
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {optional_test_pb3_message} optional_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    optional_test_pb3_message.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies an optional_test_pb3_message message.
     * @function verify
     * @memberof optional_test_pb3_message
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    optional_test_pb3_message.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.content != null && message.hasOwnProperty("content"))
            if (!$util.isString(message.content))
                return "content: string expected";
        return null;
    };

    /**
     * Creates an optional_test_pb3_message message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof optional_test_pb3_message
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {optional_test_pb3_message} optional_test_pb3_message
     */
    optional_test_pb3_message.fromObject = function fromObject(object) {
        if (object instanceof $root.optional_test_pb3_message)
            return object;
        let message = new $root.optional_test_pb3_message();
        if (object.content != null)
            message.content = String(object.content);
        return message;
    };

    /**
     * Creates a plain object from an optional_test_pb3_message message. Also converts values to other types if specified.
     * @function toObject
     * @memberof optional_test_pb3_message
     * @static
     * @param {optional_test_pb3_message} message optional_test_pb3_message
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    optional_test_pb3_message.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults)
            object.content = "";
        if (message.content != null && message.hasOwnProperty("content"))
            object.content = message.content;
        return object;
    };

    /**
     * Converts this optional_test_pb3_message to JSON.
     * @function toJSON
     * @memberof optional_test_pb3_message
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    optional_test_pb3_message.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for optional_test_pb3_message
     * @function getTypeUrl
     * @memberof optional_test_pb3_message
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    optional_test_pb3_message.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/optional_test_pb3_message";
    };

    return optional_test_pb3_message;
})();

export const optional_test_pb3 = $root.optional_test_pb3 = (() => {

    /**
     * Properties of an optional_test_pb3.
     * @exports Ioptional_test_pb3
     * @interface Ioptional_test_pb3
     * @property {string|null} [optionalString] optional_test_pb3 optionalString
     * @property {optional_test_pb3_enum|null} [optionalEnum] optional_test_pb3 optionalEnum
     * @property {Ioptional_test_pb3_message|null} [optionalMessage] optional_test_pb3 optionalMessage
     */

    /**
     * Constructs a new optional_test_pb3.
     * @exports optional_test_pb3
     * @classdesc Represents an optional_test_pb3.
     * @implements Ioptional_test_pb3
     * @constructor
     * @param {Ioptional_test_pb3=} [properties] Properties to set
     */
    function optional_test_pb3(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * optional_test_pb3 optionalString.
     * @member {string|null|undefined} optionalString
     * @memberof optional_test_pb3
     * @instance
     */
    optional_test_pb3.prototype.optionalString = null;

    /**
     * optional_test_pb3 optionalEnum.
     * @member {optional_test_pb3_enum|null|undefined} optionalEnum
     * @memberof optional_test_pb3
     * @instance
     */
    optional_test_pb3.prototype.optionalEnum = null;

    /**
     * optional_test_pb3 optionalMessage.
     * @member {Ioptional_test_pb3_message|null|undefined} optionalMessage
     * @memberof optional_test_pb3
     * @instance
     */
    optional_test_pb3.prototype.optionalMessage = null;

    // OneOf field names bound to virtual getters and setters
    let $oneOfFields;

    /**
     * optional_test_pb3 _optionalString.
     * @member {"optionalString"|undefined} _optionalString
     * @memberof optional_test_pb3
     * @instance
     */
    Object.defineProperty(optional_test_pb3.prototype, "_optionalString", {
        get: $util.oneOfGetter($oneOfFields = ["optionalString"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * optional_test_pb3 _optionalEnum.
     * @member {"optionalEnum"|undefined} _optionalEnum
     * @memberof optional_test_pb3
     * @instance
     */
    Object.defineProperty(optional_test_pb3.prototype, "_optionalEnum", {
        get: $util.oneOfGetter($oneOfFields = ["optionalEnum"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * optional_test_pb3 _optionalMessage.
     * @member {"optionalMessage"|undefined} _optionalMessage
     * @memberof optional_test_pb3
     * @instance
     */
    Object.defineProperty(optional_test_pb3.prototype, "_optionalMessage", {
        get: $util.oneOfGetter($oneOfFields = ["optionalMessage"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * Creates a new optional_test_pb3 instance using the specified properties.
     * @function create
     * @memberof optional_test_pb3
     * @static
     * @param {Ioptional_test_pb3=} [properties] Properties to set
     * @returns {optional_test_pb3} optional_test_pb3 instance
     */
    optional_test_pb3.create = function create(properties) {
        return new optional_test_pb3(properties);
    };

    /**
     * Encodes the specified optional_test_pb3 message. Does not implicitly {@link optional_test_pb3.verify|verify} messages.
     * @function encode
     * @memberof optional_test_pb3
     * @static
     * @param {Ioptional_test_pb3} message optional_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    optional_test_pb3.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.optionalString != null && Object.hasOwnProperty.call(message, "optionalString"))
            writer.uint32(/* id 1, wireType 2 =*/10).string(message.optionalString);
        if (message.optionalEnum != null && Object.hasOwnProperty.call(message, "optionalEnum"))
            writer.uint32(/* id 2, wireType 0 =*/16).int32(message.optionalEnum);
        if (message.optionalMessage != null && Object.hasOwnProperty.call(message, "optionalMessage"))
            $root.optional_test_pb3_message.encode(message.optionalMessage, writer.uint32(/* id 3, wireType 2 =*/26).fork()).ldelim();
        return writer;
    };

    /**
     * Encodes the specified optional_test_pb3 message, length delimited. Does not implicitly {@link optional_test_pb3.verify|verify} messages.
     * @function encodeDelimited
     * @memberof optional_test_pb3
     * @static
     * @param {Ioptional_test_pb3} message optional_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    optional_test_pb3.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes an optional_test_pb3 message from the specified reader or buffer.
     * @function decode
     * @memberof optional_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {optional_test_pb3} optional_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    optional_test_pb3.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.optional_test_pb3();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.optionalString = reader.string();
                    break;
                }
            case 2: {
                    message.optionalEnum = reader.int32();
                    break;
                }
            case 3: {
                    message.optionalMessage = $root.optional_test_pb3_message.decode(reader, reader.uint32());
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes an optional_test_pb3 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof optional_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {optional_test_pb3} optional_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    optional_test_pb3.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies an optional_test_pb3 message.
     * @function verify
     * @memberof optional_test_pb3
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    optional_test_pb3.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        let properties = {};
        if (message.optionalString != null && message.hasOwnProperty("optionalString")) {
            properties._optionalString = 1;
            if (!$util.isString(message.optionalString))
                return "optionalString: string expected";
        }
        if (message.optionalEnum != null && message.hasOwnProperty("optionalEnum")) {
            properties._optionalEnum = 1;
            switch (message.optionalEnum) {
            default:
                return "optionalEnum: enum value expected";
            case 0:
            case 1:
            case 2:
                break;
            }
        }
        if (message.optionalMessage != null && message.hasOwnProperty("optionalMessage")) {
            properties._optionalMessage = 1;
            {
                let error = $root.optional_test_pb3_message.verify(message.optionalMessage);
                if (error)
                    return "optionalMessage." + error;
            }
        }
        return null;
    };

    /**
     * Creates an optional_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof optional_test_pb3
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {optional_test_pb3} optional_test_pb3
     */
    optional_test_pb3.fromObject = function fromObject(object) {
        if (object instanceof $root.optional_test_pb3)
            return object;
        let message = new $root.optional_test_pb3();
        if (object.optionalString != null)
            message.optionalString = String(object.optionalString);
        switch (object.optionalEnum) {
        default:
            if (typeof object.optionalEnum === "number") {
                message.optionalEnum = object.optionalEnum;
                break;
            }
            break;
        case "OPTIONAL_TEST_PB3_UNKNOWN":
        case 0:
            message.optionalEnum = 0;
            break;
        case "OPTIONAL_TEST_PB3_ACTIVE":
        case 1:
            message.optionalEnum = 1;
            break;
        case "OPTIONAL_TEST_PB3_INACTIVE":
        case 2:
            message.optionalEnum = 2;
            break;
        }
        if (object.optionalMessage != null) {
            if (typeof object.optionalMessage !== "object")
                throw TypeError(".optional_test_pb3.optionalMessage: object expected");
            message.optionalMessage = $root.optional_test_pb3_message.fromObject(object.optionalMessage);
        }
        return message;
    };

    /**
     * Creates a plain object from an optional_test_pb3 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof optional_test_pb3
     * @static
     * @param {optional_test_pb3} message optional_test_pb3
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    optional_test_pb3.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (message.optionalString != null && message.hasOwnProperty("optionalString")) {
            object.optionalString = message.optionalString;
            if (options.oneofs)
                object._optionalString = "optionalString";
        }
        if (message.optionalEnum != null && message.hasOwnProperty("optionalEnum")) {
            object.optionalEnum = options.enums === String ? $root.optional_test_pb3_enum[message.optionalEnum] === undefined ? message.optionalEnum : $root.optional_test_pb3_enum[message.optionalEnum] : message.optionalEnum;
            if (options.oneofs)
                object._optionalEnum = "optionalEnum";
        }
        if (message.optionalMessage != null && message.hasOwnProperty("optionalMessage")) {
            object.optionalMessage = $root.optional_test_pb3_message.toObject(message.optionalMessage, options);
            if (options.oneofs)
                object._optionalMessage = "optionalMessage";
        }
        return object;
    };

    /**
     * Converts this optional_test_pb3 to JSON.
     * @function toJSON
     * @memberof optional_test_pb3
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    optional_test_pb3.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for optional_test_pb3
     * @function getTypeUrl
     * @memberof optional_test_pb3
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    optional_test_pb3.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/optional_test_pb3";
    };

    return optional_test_pb3;
})();

export const hmprotobuf = $root.hmprotobuf = (() => {

    /**
     * Namespace hmprotobuf.
     * @exports hmprotobuf
     * @namespace
     */
    const hmprotobuf = {};

    /**
     * Status enum.
     * @name hmprotobuf.Status
     * @enum {number}
     * @property {number} UNKNOWN=0 UNKNOWN value
     * @property {number} ACTIVE=1 ACTIVE value
     * @property {number} INACTIVE=2 INACTIVE value
     */
    hmprotobuf.Status = (function() {
        const valuesById = {}, values = Object.create(valuesById);
        values[valuesById[0] = "UNKNOWN"] = 0;
        values[valuesById[1] = "ACTIVE"] = 1;
        values[valuesById[2] = "INACTIVE"] = 2;
        return values;
    })();

    hmprotobuf.other_person = (function() {

        /**
         * Properties of an other_person.
         * @memberof hmprotobuf
         * @interface Iother_person
         * @property {string|null} [content] other_person content
         */

        /**
         * Constructs a new other_person.
         * @memberof hmprotobuf
         * @classdesc Represents an other_person.
         * @implements Iother_person
         * @constructor
         * @param {hmprotobuf.Iother_person=} [properties] Properties to set
         */
        function other_person(properties) {
            if (properties)
                for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                    if (properties[keys[i]] != null)
                        this[keys[i]] = properties[keys[i]];
        }

        /**
         * other_person content.
         * @member {string} content
         * @memberof hmprotobuf.other_person
         * @instance
         */
        other_person.prototype.content = "";

        /**
         * Creates a new other_person instance using the specified properties.
         * @function create
         * @memberof hmprotobuf.other_person
         * @static
         * @param {hmprotobuf.Iother_person=} [properties] Properties to set
         * @returns {hmprotobuf.other_person} other_person instance
         */
        other_person.create = function create(properties) {
            return new other_person(properties);
        };

        /**
         * Encodes the specified other_person message. Does not implicitly {@link hmprotobuf.other_person.verify|verify} messages.
         * @function encode
         * @memberof hmprotobuf.other_person
         * @static
         * @param {hmprotobuf.Iother_person} message other_person message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        other_person.encode = function encode(message, writer) {
            if (!writer)
                writer = $Writer.create();
            if (message.content != null && Object.hasOwnProperty.call(message, "content"))
                writer.uint32(/* id 1, wireType 2 =*/10).string(message.content);
            return writer;
        };

        /**
         * Encodes the specified other_person message, length delimited. Does not implicitly {@link hmprotobuf.other_person.verify|verify} messages.
         * @function encodeDelimited
         * @memberof hmprotobuf.other_person
         * @static
         * @param {hmprotobuf.Iother_person} message other_person message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        other_person.encodeDelimited = function encodeDelimited(message, writer) {
            return this.encode(message, writer).ldelim();
        };

        /**
         * Decodes an other_person message from the specified reader or buffer.
         * @function decode
         * @memberof hmprotobuf.other_person
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @param {number} [length] Message length if known beforehand
         * @returns {hmprotobuf.other_person} other_person
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        other_person.decode = function decode(reader, length, error) {
            if (!(reader instanceof $Reader))
                reader = $Reader.create(reader);
            let end = length === undefined ? reader.len : reader.pos + length, message = new $root.hmprotobuf.other_person();
            while (reader.pos < end) {
                let tag = reader.uint32();
                if (tag === error)
                    break;
                switch (tag >>> 3) {
                case 1: {
                        message.content = reader.string();
                        break;
                    }
                default:
                    reader.skipType(tag & 7);
                    break;
                }
            }
            return message;
        };

        /**
         * Decodes an other_person message from the specified reader or buffer, length delimited.
         * @function decodeDelimited
         * @memberof hmprotobuf.other_person
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @returns {hmprotobuf.other_person} other_person
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        other_person.decodeDelimited = function decodeDelimited(reader) {
            if (!(reader instanceof $Reader))
                reader = new $Reader(reader);
            return this.decode(reader, reader.uint32());
        };

        /**
         * Verifies an other_person message.
         * @function verify
         * @memberof hmprotobuf.other_person
         * @static
         * @param {Object.<string,*>} message Plain object to verify
         * @returns {string|null} `null` if valid, otherwise the reason why it is not
         */
        other_person.verify = function verify(message) {
            if (typeof message !== "object" || message === null)
                return "object expected";
            if (message.content != null && message.hasOwnProperty("content"))
                if (!$util.isString(message.content))
                    return "content: string expected";
            return null;
        };

        /**
         * Creates an other_person message from a plain object. Also converts values to their respective internal types.
         * @function fromObject
         * @memberof hmprotobuf.other_person
         * @static
         * @param {Object.<string,*>} object Plain object
         * @returns {hmprotobuf.other_person} other_person
         */
        other_person.fromObject = function fromObject(object) {
            if (object instanceof $root.hmprotobuf.other_person)
                return object;
            let message = new $root.hmprotobuf.other_person();
            if (object.content != null)
                message.content = String(object.content);
            return message;
        };

        /**
         * Creates a plain object from an other_person message. Also converts values to other types if specified.
         * @function toObject
         * @memberof hmprotobuf.other_person
         * @static
         * @param {hmprotobuf.other_person} message other_person
         * @param {$protobuf.IConversionOptions} [options] Conversion options
         * @returns {Object.<string,*>} Plain object
         */
        other_person.toObject = function toObject(message, options) {
            if (!options)
                options = {};
            let object = {};
            if (options.defaults)
                object.content = "";
            if (message.content != null && message.hasOwnProperty("content"))
                object.content = message.content;
            return object;
        };

        /**
         * Converts this other_person to JSON.
         * @function toJSON
         * @memberof hmprotobuf.other_person
         * @instance
         * @returns {Object.<string,*>} JSON object
         */
        other_person.prototype.toJSON = function toJSON() {
            return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
        };

        /**
         * Gets the default type url for other_person
         * @function getTypeUrl
         * @memberof hmprotobuf.other_person
         * @static
         * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns {string} The default type url
         */
        other_person.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
            if (typeUrlPrefix === undefined) {
                typeUrlPrefix = "type.googleapis.com";
            }
            return typeUrlPrefix + "/hmprotobuf.other_person";
        };

        return other_person;
    })();

    hmprotobuf.person = (function() {

        /**
         * Properties of a person.
         * @memberof hmprotobuf
         * @interface Iperson
         * @property {number|null} [singularInt32NoDefault] person singularInt32NoDefault
         * @property {number|Long|null} [singularInt64NoDefault] person singularInt64NoDefault
         * @property {number|null} [singularSint32NoDefault] person singularSint32NoDefault
         * @property {number|Long|null} [singularSint64NoDefault] person singularSint64NoDefault
         * @property {number|null} [singularUint32NoDefault] person singularUint32NoDefault
         * @property {number|Long|null} [singularUint64NoDefault] person singularUint64NoDefault
         * @property {number|null} [singularFixed32NoDefault] person singularFixed32NoDefault
         * @property {number|Long|null} [singularFixed64NoDefault] person singularFixed64NoDefault
         * @property {number|null} [singularSfixed32NoDefault] person singularSfixed32NoDefault
         * @property {number|Long|null} [singularSfixed64NoDefault] person singularSfixed64NoDefault
         * @property {number|null} [singularFloatNoDefault] person singularFloatNoDefault
         * @property {number|null} [singularDoubleNoDefault] person singularDoubleNoDefault
         * @property {boolean|null} [singularBoolNoDefault] person singularBoolNoDefault
         * @property {string|null} [singularStringNoDefault] person singularStringNoDefault
         * @property {Uint8Array|null} [singularBytesNoDefault] person singularBytesNoDefault
         * @property {hmprotobuf.Status|null} [singularEnum] person singularEnum
         * @property {pkg1.pkg2.Iuser|null} [singularMessage] person singularMessage
         * @property {Object.<string,number>|null} [singularMapNoDefault] person singularMapNoDefault
         * @property {google.protobuf.IAny|null} [singularAny] person singularAny
         * @property {string|null} [singularOneof0_1] person singularOneof0_1
         * @property {number|null} [singularOneof0_2] person singularOneof0_2
         * @property {number|null} [singularOneof1_1] person singularOneof1_1
         * @property {number|null} [singularOneof1_2] person singularOneof1_2
         * @property {number|null} [singularOneof1_3] person singularOneof1_3
         * @property {hmprotobuf.Iother_person|null} [otherPerson_] person otherPerson_
         * @property {string|null} [optionalStringNoDefault] person optionalStringNoDefault
         * @property {hmprotobuf.Status|null} [optionalEnum] person optionalEnum
         * @property {pkg1.pkg2.Iuser|null} [optionalMessage] person optionalMessage
         * @property {Array.<string>|null} [repeatedStringNoDefault] person repeatedStringNoDefault
         * @property {Array.<hmprotobuf.Status>|null} [repeatedEnum] person repeatedEnum
         * @property {Array.<pkg1.pkg2.Iuser>|null} [repeatedMessage] person repeatedMessage
         */

        /**
         * Constructs a new person.
         * @memberof hmprotobuf
         * @classdesc Represents a person.
         * @implements Iperson
         * @constructor
         * @param {hmprotobuf.Iperson=} [properties] Properties to set
         */
        function person(properties) {
            this.singularMapNoDefault = {};
            this.repeatedStringNoDefault = [];
            this.repeatedEnum = [];
            this.repeatedMessage = [];
            if (properties)
                for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                    if (properties[keys[i]] != null)
                        this[keys[i]] = properties[keys[i]];
        }

        /**
         * person singularInt32NoDefault.
         * @member {number} singularInt32NoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularInt32NoDefault = 0;

        /**
         * person singularInt64NoDefault.
         * @member {number|Long} singularInt64NoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularInt64NoDefault = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

        /**
         * person singularSint32NoDefault.
         * @member {number} singularSint32NoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularSint32NoDefault = 0;

        /**
         * person singularSint64NoDefault.
         * @member {number|Long} singularSint64NoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularSint64NoDefault = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

        /**
         * person singularUint32NoDefault.
         * @member {number} singularUint32NoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularUint32NoDefault = 0;

        /**
         * person singularUint64NoDefault.
         * @member {number|Long} singularUint64NoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularUint64NoDefault = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

        /**
         * person singularFixed32NoDefault.
         * @member {number} singularFixed32NoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularFixed32NoDefault = 0;

        /**
         * person singularFixed64NoDefault.
         * @member {number|Long} singularFixed64NoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularFixed64NoDefault = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

        /**
         * person singularSfixed32NoDefault.
         * @member {number} singularSfixed32NoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularSfixed32NoDefault = 0;

        /**
         * person singularSfixed64NoDefault.
         * @member {number|Long} singularSfixed64NoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularSfixed64NoDefault = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

        /**
         * person singularFloatNoDefault.
         * @member {number} singularFloatNoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularFloatNoDefault = 0;

        /**
         * person singularDoubleNoDefault.
         * @member {number} singularDoubleNoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularDoubleNoDefault = 0;

        /**
         * person singularBoolNoDefault.
         * @member {boolean} singularBoolNoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularBoolNoDefault = false;

        /**
         * person singularStringNoDefault.
         * @member {string} singularStringNoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularStringNoDefault = "";

        /**
         * person singularBytesNoDefault.
         * @member {Uint8Array} singularBytesNoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularBytesNoDefault = $util.newBuffer([]);

        /**
         * person singularEnum.
         * @member {hmprotobuf.Status} singularEnum
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularEnum = 0;

        /**
         * person singularMessage.
         * @member {pkg1.pkg2.Iuser|null|undefined} singularMessage
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularMessage = null;

        /**
         * person singularMapNoDefault.
         * @member {Object.<string,number>} singularMapNoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularMapNoDefault = $util.emptyObject;

        /**
         * person singularAny.
         * @member {google.protobuf.IAny|null|undefined} singularAny
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularAny = null;

        /**
         * person singularOneof0_1.
         * @member {string|null|undefined} singularOneof0_1
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularOneof0_1 = null;

        /**
         * person singularOneof0_2.
         * @member {number|null|undefined} singularOneof0_2
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularOneof0_2 = null;

        /**
         * person singularOneof1_1.
         * @member {number|null|undefined} singularOneof1_1
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularOneof1_1 = null;

        /**
         * person singularOneof1_2.
         * @member {number|null|undefined} singularOneof1_2
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularOneof1_2 = null;

        /**
         * person singularOneof1_3.
         * @member {number|null|undefined} singularOneof1_3
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.singularOneof1_3 = null;

        /**
         * person otherPerson_.
         * @member {hmprotobuf.Iother_person|null|undefined} otherPerson_
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.otherPerson_ = null;

        /**
         * person optionalStringNoDefault.
         * @member {string|null|undefined} optionalStringNoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.optionalStringNoDefault = null;

        /**
         * person optionalEnum.
         * @member {hmprotobuf.Status|null|undefined} optionalEnum
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.optionalEnum = null;

        /**
         * person optionalMessage.
         * @member {pkg1.pkg2.Iuser|null|undefined} optionalMessage
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.optionalMessage = null;

        /**
         * person repeatedStringNoDefault.
         * @member {Array.<string>} repeatedStringNoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.repeatedStringNoDefault = $util.emptyArray;

        /**
         * person repeatedEnum.
         * @member {Array.<hmprotobuf.Status>} repeatedEnum
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.repeatedEnum = $util.emptyArray;

        /**
         * person repeatedMessage.
         * @member {Array.<pkg1.pkg2.Iuser>} repeatedMessage
         * @memberof hmprotobuf.person
         * @instance
         */
        person.prototype.repeatedMessage = $util.emptyArray;

        // OneOf field names bound to virtual getters and setters
        let $oneOfFields;

        /**
         * person result.
         * @member {"singularOneof0_1"|"singularOneof0_2"|undefined} result
         * @memberof hmprotobuf.person
         * @instance
         */
        Object.defineProperty(person.prototype, "result", {
            get: $util.oneOfGetter($oneOfFields = ["singularOneof0_1", "singularOneof0_2"]),
            set: $util.oneOfSetter($oneOfFields)
        });

        /**
         * person pagination.
         * @member {"singularOneof1_1"|"singularOneof1_2"|"singularOneof1_3"|undefined} pagination
         * @memberof hmprotobuf.person
         * @instance
         */
        Object.defineProperty(person.prototype, "pagination", {
            get: $util.oneOfGetter($oneOfFields = ["singularOneof1_1", "singularOneof1_2", "singularOneof1_3"]),
            set: $util.oneOfSetter($oneOfFields)
        });

        /**
         * person _optionalStringNoDefault.
         * @member {"optionalStringNoDefault"|undefined} _optionalStringNoDefault
         * @memberof hmprotobuf.person
         * @instance
         */
        Object.defineProperty(person.prototype, "_optionalStringNoDefault", {
            get: $util.oneOfGetter($oneOfFields = ["optionalStringNoDefault"]),
            set: $util.oneOfSetter($oneOfFields)
        });

        /**
         * person _optionalEnum.
         * @member {"optionalEnum"|undefined} _optionalEnum
         * @memberof hmprotobuf.person
         * @instance
         */
        Object.defineProperty(person.prototype, "_optionalEnum", {
            get: $util.oneOfGetter($oneOfFields = ["optionalEnum"]),
            set: $util.oneOfSetter($oneOfFields)
        });

        /**
         * person _optionalMessage.
         * @member {"optionalMessage"|undefined} _optionalMessage
         * @memberof hmprotobuf.person
         * @instance
         */
        Object.defineProperty(person.prototype, "_optionalMessage", {
            get: $util.oneOfGetter($oneOfFields = ["optionalMessage"]),
            set: $util.oneOfSetter($oneOfFields)
        });

        /**
         * Creates a new person instance using the specified properties.
         * @function create
         * @memberof hmprotobuf.person
         * @static
         * @param {hmprotobuf.Iperson=} [properties] Properties to set
         * @returns {hmprotobuf.person} person instance
         */
        person.create = function create(properties) {
            return new person(properties);
        };

        /**
         * Encodes the specified person message. Does not implicitly {@link hmprotobuf.person.verify|verify} messages.
         * @function encode
         * @memberof hmprotobuf.person
         * @static
         * @param {hmprotobuf.Iperson} message person message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        person.encode = function encode(message, writer) {
            if (!writer)
                writer = $Writer.create();
            if (message.singularInt32NoDefault != null && Object.hasOwnProperty.call(message, "singularInt32NoDefault"))
                writer.uint32(/* id 1, wireType 0 =*/8).int32(message.singularInt32NoDefault);
            if (message.singularInt64NoDefault != null && Object.hasOwnProperty.call(message, "singularInt64NoDefault"))
                writer.uint32(/* id 2, wireType 0 =*/16).int64(message.singularInt64NoDefault);
            if (message.singularSint32NoDefault != null && Object.hasOwnProperty.call(message, "singularSint32NoDefault"))
                writer.uint32(/* id 3, wireType 0 =*/24).sint32(message.singularSint32NoDefault);
            if (message.singularSint64NoDefault != null && Object.hasOwnProperty.call(message, "singularSint64NoDefault"))
                writer.uint32(/* id 4, wireType 0 =*/32).sint64(message.singularSint64NoDefault);
            if (message.singularUint32NoDefault != null && Object.hasOwnProperty.call(message, "singularUint32NoDefault"))
                writer.uint32(/* id 5, wireType 0 =*/40).uint32(message.singularUint32NoDefault);
            if (message.singularUint64NoDefault != null && Object.hasOwnProperty.call(message, "singularUint64NoDefault"))
                writer.uint32(/* id 6, wireType 0 =*/48).uint64(message.singularUint64NoDefault);
            if (message.singularFixed32NoDefault != null && Object.hasOwnProperty.call(message, "singularFixed32NoDefault"))
                writer.uint32(/* id 7, wireType 5 =*/61).fixed32(message.singularFixed32NoDefault);
            if (message.singularFixed64NoDefault != null && Object.hasOwnProperty.call(message, "singularFixed64NoDefault"))
                writer.uint32(/* id 8, wireType 1 =*/65).fixed64(message.singularFixed64NoDefault);
            if (message.singularSfixed32NoDefault != null && Object.hasOwnProperty.call(message, "singularSfixed32NoDefault"))
                writer.uint32(/* id 9, wireType 5 =*/77).sfixed32(message.singularSfixed32NoDefault);
            if (message.singularSfixed64NoDefault != null && Object.hasOwnProperty.call(message, "singularSfixed64NoDefault"))
                writer.uint32(/* id 10, wireType 1 =*/81).sfixed64(message.singularSfixed64NoDefault);
            if (message.singularFloatNoDefault != null && Object.hasOwnProperty.call(message, "singularFloatNoDefault"))
                writer.uint32(/* id 11, wireType 5 =*/93).float(message.singularFloatNoDefault);
            if (message.singularDoubleNoDefault != null && Object.hasOwnProperty.call(message, "singularDoubleNoDefault"))
                writer.uint32(/* id 12, wireType 1 =*/97).double(message.singularDoubleNoDefault);
            if (message.singularBoolNoDefault != null && Object.hasOwnProperty.call(message, "singularBoolNoDefault"))
                writer.uint32(/* id 13, wireType 0 =*/104).bool(message.singularBoolNoDefault);
            if (message.singularStringNoDefault != null && Object.hasOwnProperty.call(message, "singularStringNoDefault"))
                writer.uint32(/* id 14, wireType 2 =*/114).string(message.singularStringNoDefault);
            if (message.singularBytesNoDefault != null && Object.hasOwnProperty.call(message, "singularBytesNoDefault"))
                writer.uint32(/* id 15, wireType 2 =*/122).bytes(message.singularBytesNoDefault);
            if (message.singularEnum != null && Object.hasOwnProperty.call(message, "singularEnum"))
                writer.uint32(/* id 16, wireType 0 =*/128).int32(message.singularEnum);
            if (message.singularMessage != null && Object.hasOwnProperty.call(message, "singularMessage"))
                $root.pkg1.pkg2.user.encode(message.singularMessage, writer.uint32(/* id 17, wireType 2 =*/138).fork()).ldelim();
            if (message.singularMapNoDefault != null && Object.hasOwnProperty.call(message, "singularMapNoDefault"))
                for (let keys = Object.keys(message.singularMapNoDefault), i = 0; i < keys.length; ++i)
                    writer.uint32(/* id 18, wireType 2 =*/146).fork().uint32(/* id 1, wireType 2 =*/10).string(keys[i]).uint32(/* id 2, wireType 0 =*/16).int32(message.singularMapNoDefault[keys[i]]).ldelim();
            if (message.singularAny != null && Object.hasOwnProperty.call(message, "singularAny"))
                $root.google.protobuf.Any.encode(message.singularAny, writer.uint32(/* id 19, wireType 2 =*/154).fork()).ldelim();
            if (message.singularOneof0_1 != null && Object.hasOwnProperty.call(message, "singularOneof0_1"))
                writer.uint32(/* id 20, wireType 2 =*/162).string(message.singularOneof0_1);
            if (message.singularOneof0_2 != null && Object.hasOwnProperty.call(message, "singularOneof0_2"))
                writer.uint32(/* id 21, wireType 0 =*/168).int32(message.singularOneof0_2);
            if (message.singularOneof1_1 != null && Object.hasOwnProperty.call(message, "singularOneof1_1"))
                writer.uint32(/* id 22, wireType 0 =*/176).int32(message.singularOneof1_1);
            if (message.singularOneof1_2 != null && Object.hasOwnProperty.call(message, "singularOneof1_2"))
                writer.uint32(/* id 23, wireType 0 =*/184).int32(message.singularOneof1_2);
            if (message.singularOneof1_3 != null && Object.hasOwnProperty.call(message, "singularOneof1_3"))
                writer.uint32(/* id 24, wireType 0 =*/192).int32(message.singularOneof1_3);
            if (message.otherPerson_ != null && Object.hasOwnProperty.call(message, "otherPerson_"))
                $root.hmprotobuf.other_person.encode(message.otherPerson_, writer.uint32(/* id 26, wireType 2 =*/210).fork()).ldelim();
            if (message.optionalStringNoDefault != null && Object.hasOwnProperty.call(message, "optionalStringNoDefault"))
                writer.uint32(/* id 27, wireType 2 =*/218).string(message.optionalStringNoDefault);
            if (message.optionalEnum != null && Object.hasOwnProperty.call(message, "optionalEnum"))
                writer.uint32(/* id 28, wireType 0 =*/224).int32(message.optionalEnum);
            if (message.optionalMessage != null && Object.hasOwnProperty.call(message, "optionalMessage"))
                $root.pkg1.pkg2.user.encode(message.optionalMessage, writer.uint32(/* id 29, wireType 2 =*/234).fork()).ldelim();
            if (message.repeatedStringNoDefault != null && message.repeatedStringNoDefault.length)
                for (let i = 0; i < message.repeatedStringNoDefault.length; ++i)
                    writer.uint32(/* id 30, wireType 2 =*/242).string(message.repeatedStringNoDefault[i]);
            if (message.repeatedEnum != null && message.repeatedEnum.length) {
                writer.uint32(/* id 31, wireType 2 =*/250).fork();
                for (let i = 0; i < message.repeatedEnum.length; ++i)
                    writer.int32(message.repeatedEnum[i]);
                writer.ldelim();
            }
            if (message.repeatedMessage != null && message.repeatedMessage.length)
                for (let i = 0; i < message.repeatedMessage.length; ++i)
                    $root.pkg1.pkg2.user.encode(message.repeatedMessage[i], writer.uint32(/* id 32, wireType 2 =*/258).fork()).ldelim();
            return writer;
        };

        /**
         * Encodes the specified person message, length delimited. Does not implicitly {@link hmprotobuf.person.verify|verify} messages.
         * @function encodeDelimited
         * @memberof hmprotobuf.person
         * @static
         * @param {hmprotobuf.Iperson} message person message or plain object to encode
         * @param {$protobuf.Writer} [writer] Writer to encode to
         * @returns {$protobuf.Writer} Writer
         */
        person.encodeDelimited = function encodeDelimited(message, writer) {
            return this.encode(message, writer).ldelim();
        };

        /**
         * Decodes a person message from the specified reader or buffer.
         * @function decode
         * @memberof hmprotobuf.person
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @param {number} [length] Message length if known beforehand
         * @returns {hmprotobuf.person} person
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        person.decode = function decode(reader, length, error) {
            if (!(reader instanceof $Reader))
                reader = $Reader.create(reader);
            let end = length === undefined ? reader.len : reader.pos + length, message = new $root.hmprotobuf.person(), key, value;
            while (reader.pos < end) {
                let tag = reader.uint32();
                if (tag === error)
                    break;
                switch (tag >>> 3) {
                case 1: {
                        message.singularInt32NoDefault = reader.int32();
                        break;
                    }
                case 2: {
                        message.singularInt64NoDefault = reader.int64();
                        break;
                    }
                case 3: {
                        message.singularSint32NoDefault = reader.sint32();
                        break;
                    }
                case 4: {
                        message.singularSint64NoDefault = reader.sint64();
                        break;
                    }
                case 5: {
                        message.singularUint32NoDefault = reader.uint32();
                        break;
                    }
                case 6: {
                        message.singularUint64NoDefault = reader.uint64();
                        break;
                    }
                case 7: {
                        message.singularFixed32NoDefault = reader.fixed32();
                        break;
                    }
                case 8: {
                        message.singularFixed64NoDefault = reader.fixed64();
                        break;
                    }
                case 9: {
                        message.singularSfixed32NoDefault = reader.sfixed32();
                        break;
                    }
                case 10: {
                        message.singularSfixed64NoDefault = reader.sfixed64();
                        break;
                    }
                case 11: {
                        message.singularFloatNoDefault = reader.float();
                        break;
                    }
                case 12: {
                        message.singularDoubleNoDefault = reader.double();
                        break;
                    }
                case 13: {
                        message.singularBoolNoDefault = reader.bool();
                        break;
                    }
                case 14: {
                        message.singularStringNoDefault = reader.string();
                        break;
                    }
                case 15: {
                        message.singularBytesNoDefault = reader.bytes();
                        break;
                    }
                case 16: {
                        message.singularEnum = reader.int32();
                        break;
                    }
                case 17: {
                        message.singularMessage = $root.pkg1.pkg2.user.decode(reader, reader.uint32());
                        break;
                    }
                case 18: {
                        if (message.singularMapNoDefault === $util.emptyObject)
                            message.singularMapNoDefault = {};
                        let end2 = reader.uint32() + reader.pos;
                        key = "";
                        value = 0;
                        while (reader.pos < end2) {
                            let tag2 = reader.uint32();
                            switch (tag2 >>> 3) {
                            case 1:
                                key = reader.string();
                                break;
                            case 2:
                                value = reader.int32();
                                break;
                            default:
                                reader.skipType(tag2 & 7);
                                break;
                            }
                        }
                        message.singularMapNoDefault[key] = value;
                        break;
                    }
                case 19: {
                        message.singularAny = $root.google.protobuf.Any.decode(reader, reader.uint32());
                        break;
                    }
                case 20: {
                        message.singularOneof0_1 = reader.string();
                        break;
                    }
                case 21: {
                        message.singularOneof0_2 = reader.int32();
                        break;
                    }
                case 22: {
                        message.singularOneof1_1 = reader.int32();
                        break;
                    }
                case 23: {
                        message.singularOneof1_2 = reader.int32();
                        break;
                    }
                case 24: {
                        message.singularOneof1_3 = reader.int32();
                        break;
                    }
                case 26: {
                        message.otherPerson_ = $root.hmprotobuf.other_person.decode(reader, reader.uint32());
                        break;
                    }
                case 27: {
                        message.optionalStringNoDefault = reader.string();
                        break;
                    }
                case 28: {
                        message.optionalEnum = reader.int32();
                        break;
                    }
                case 29: {
                        message.optionalMessage = $root.pkg1.pkg2.user.decode(reader, reader.uint32());
                        break;
                    }
                case 30: {
                        if (!(message.repeatedStringNoDefault && message.repeatedStringNoDefault.length))
                            message.repeatedStringNoDefault = [];
                        message.repeatedStringNoDefault.push(reader.string());
                        break;
                    }
                case 31: {
                        if (!(message.repeatedEnum && message.repeatedEnum.length))
                            message.repeatedEnum = [];
                        if ((tag & 7) === 2) {
                            let end2 = reader.uint32() + reader.pos;
                            while (reader.pos < end2)
                                message.repeatedEnum.push(reader.int32());
                        } else
                            message.repeatedEnum.push(reader.int32());
                        break;
                    }
                case 32: {
                        if (!(message.repeatedMessage && message.repeatedMessage.length))
                            message.repeatedMessage = [];
                        message.repeatedMessage.push($root.pkg1.pkg2.user.decode(reader, reader.uint32()));
                        break;
                    }
                default:
                    reader.skipType(tag & 7);
                    break;
                }
            }
            return message;
        };

        /**
         * Decodes a person message from the specified reader or buffer, length delimited.
         * @function decodeDelimited
         * @memberof hmprotobuf.person
         * @static
         * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
         * @returns {hmprotobuf.person} person
         * @throws {Error} If the payload is not a reader or valid buffer
         * @throws {$protobuf.util.ProtocolError} If required fields are missing
         */
        person.decodeDelimited = function decodeDelimited(reader) {
            if (!(reader instanceof $Reader))
                reader = new $Reader(reader);
            return this.decode(reader, reader.uint32());
        };

        /**
         * Verifies a person message.
         * @function verify
         * @memberof hmprotobuf.person
         * @static
         * @param {Object.<string,*>} message Plain object to verify
         * @returns {string|null} `null` if valid, otherwise the reason why it is not
         */
        person.verify = function verify(message) {
            if (typeof message !== "object" || message === null)
                return "object expected";
            let properties = {};
            if (message.singularInt32NoDefault != null && message.hasOwnProperty("singularInt32NoDefault"))
                if (!$util.isInteger(message.singularInt32NoDefault))
                    return "singularInt32NoDefault: integer expected";
            if (message.singularInt64NoDefault != null && message.hasOwnProperty("singularInt64NoDefault"))
                if (!$util.isInteger(message.singularInt64NoDefault) && !(message.singularInt64NoDefault && $util.isInteger(message.singularInt64NoDefault.low) && $util.isInteger(message.singularInt64NoDefault.high)))
                    return "singularInt64NoDefault: integer|Long expected";
            if (message.singularSint32NoDefault != null && message.hasOwnProperty("singularSint32NoDefault"))
                if (!$util.isInteger(message.singularSint32NoDefault))
                    return "singularSint32NoDefault: integer expected";
            if (message.singularSint64NoDefault != null && message.hasOwnProperty("singularSint64NoDefault"))
                if (!$util.isInteger(message.singularSint64NoDefault) && !(message.singularSint64NoDefault && $util.isInteger(message.singularSint64NoDefault.low) && $util.isInteger(message.singularSint64NoDefault.high)))
                    return "singularSint64NoDefault: integer|Long expected";
            if (message.singularUint32NoDefault != null && message.hasOwnProperty("singularUint32NoDefault"))
                if (!$util.isInteger(message.singularUint32NoDefault))
                    return "singularUint32NoDefault: integer expected";
            if (message.singularUint64NoDefault != null && message.hasOwnProperty("singularUint64NoDefault"))
                if (!$util.isInteger(message.singularUint64NoDefault) && !(message.singularUint64NoDefault && $util.isInteger(message.singularUint64NoDefault.low) && $util.isInteger(message.singularUint64NoDefault.high)))
                    return "singularUint64NoDefault: integer|Long expected";
            if (message.singularFixed32NoDefault != null && message.hasOwnProperty("singularFixed32NoDefault"))
                if (!$util.isInteger(message.singularFixed32NoDefault))
                    return "singularFixed32NoDefault: integer expected";
            if (message.singularFixed64NoDefault != null && message.hasOwnProperty("singularFixed64NoDefault"))
                if (!$util.isInteger(message.singularFixed64NoDefault) && !(message.singularFixed64NoDefault && $util.isInteger(message.singularFixed64NoDefault.low) && $util.isInteger(message.singularFixed64NoDefault.high)))
                    return "singularFixed64NoDefault: integer|Long expected";
            if (message.singularSfixed32NoDefault != null && message.hasOwnProperty("singularSfixed32NoDefault"))
                if (!$util.isInteger(message.singularSfixed32NoDefault))
                    return "singularSfixed32NoDefault: integer expected";
            if (message.singularSfixed64NoDefault != null && message.hasOwnProperty("singularSfixed64NoDefault"))
                if (!$util.isInteger(message.singularSfixed64NoDefault) && !(message.singularSfixed64NoDefault && $util.isInteger(message.singularSfixed64NoDefault.low) && $util.isInteger(message.singularSfixed64NoDefault.high)))
                    return "singularSfixed64NoDefault: integer|Long expected";
            if (message.singularFloatNoDefault != null && message.hasOwnProperty("singularFloatNoDefault"))
                if (typeof message.singularFloatNoDefault !== "number")
                    return "singularFloatNoDefault: number expected";
            if (message.singularDoubleNoDefault != null && message.hasOwnProperty("singularDoubleNoDefault"))
                if (typeof message.singularDoubleNoDefault !== "number")
                    return "singularDoubleNoDefault: number expected";
            if (message.singularBoolNoDefault != null && message.hasOwnProperty("singularBoolNoDefault"))
                if (typeof message.singularBoolNoDefault !== "boolean")
                    return "singularBoolNoDefault: boolean expected";
            if (message.singularStringNoDefault != null && message.hasOwnProperty("singularStringNoDefault"))
                if (!$util.isString(message.singularStringNoDefault))
                    return "singularStringNoDefault: string expected";
            if (message.singularBytesNoDefault != null && message.hasOwnProperty("singularBytesNoDefault"))
                if (!(message.singularBytesNoDefault && typeof message.singularBytesNoDefault.length === "number" || $util.isString(message.singularBytesNoDefault)))
                    return "singularBytesNoDefault: buffer expected";
            if (message.singularEnum != null && message.hasOwnProperty("singularEnum"))
                switch (message.singularEnum) {
                default:
                    return "singularEnum: enum value expected";
                case 0:
                case 1:
                case 2:
                    break;
                }
            if (message.singularMessage != null && message.hasOwnProperty("singularMessage")) {
                let error = $root.pkg1.pkg2.user.verify(message.singularMessage);
                if (error)
                    return "singularMessage." + error;
            }
            if (message.singularMapNoDefault != null && message.hasOwnProperty("singularMapNoDefault")) {
                if (!$util.isObject(message.singularMapNoDefault))
                    return "singularMapNoDefault: object expected";
                let key = Object.keys(message.singularMapNoDefault);
                for (let i = 0; i < key.length; ++i)
                    if (!$util.isInteger(message.singularMapNoDefault[key[i]]))
                        return "singularMapNoDefault: integer{k:string} expected";
            }
            if (message.singularAny != null && message.hasOwnProperty("singularAny")) {
                let error = $root.google.protobuf.Any.verify(message.singularAny);
                if (error)
                    return "singularAny." + error;
            }
            if (message.singularOneof0_1 != null && message.hasOwnProperty("singularOneof0_1")) {
                properties.result = 1;
                if (!$util.isString(message.singularOneof0_1))
                    return "singularOneof0_1: string expected";
            }
            if (message.singularOneof0_2 != null && message.hasOwnProperty("singularOneof0_2")) {
                if (properties.result === 1)
                    return "result: multiple values";
                properties.result = 1;
                if (!$util.isInteger(message.singularOneof0_2))
                    return "singularOneof0_2: integer expected";
            }
            if (message.singularOneof1_1 != null && message.hasOwnProperty("singularOneof1_1")) {
                properties.pagination = 1;
                if (!$util.isInteger(message.singularOneof1_1))
                    return "singularOneof1_1: integer expected";
            }
            if (message.singularOneof1_2 != null && message.hasOwnProperty("singularOneof1_2")) {
                if (properties.pagination === 1)
                    return "pagination: multiple values";
                properties.pagination = 1;
                if (!$util.isInteger(message.singularOneof1_2))
                    return "singularOneof1_2: integer expected";
            }
            if (message.singularOneof1_3 != null && message.hasOwnProperty("singularOneof1_3")) {
                if (properties.pagination === 1)
                    return "pagination: multiple values";
                properties.pagination = 1;
                if (!$util.isInteger(message.singularOneof1_3))
                    return "singularOneof1_3: integer expected";
            }
            if (message.otherPerson_ != null && message.hasOwnProperty("otherPerson_")) {
                let error = $root.hmprotobuf.other_person.verify(message.otherPerson_);
                if (error)
                    return "otherPerson_." + error;
            }
            if (message.optionalStringNoDefault != null && message.hasOwnProperty("optionalStringNoDefault")) {
                properties._optionalStringNoDefault = 1;
                if (!$util.isString(message.optionalStringNoDefault))
                    return "optionalStringNoDefault: string expected";
            }
            if (message.optionalEnum != null && message.hasOwnProperty("optionalEnum")) {
                properties._optionalEnum = 1;
                switch (message.optionalEnum) {
                default:
                    return "optionalEnum: enum value expected";
                case 0:
                case 1:
                case 2:
                    break;
                }
            }
            if (message.optionalMessage != null && message.hasOwnProperty("optionalMessage")) {
                properties._optionalMessage = 1;
                {
                    let error = $root.pkg1.pkg2.user.verify(message.optionalMessage);
                    if (error)
                        return "optionalMessage." + error;
                }
            }
            if (message.repeatedStringNoDefault != null && message.hasOwnProperty("repeatedStringNoDefault")) {
                if (!Array.isArray(message.repeatedStringNoDefault))
                    return "repeatedStringNoDefault: array expected";
                for (let i = 0; i < message.repeatedStringNoDefault.length; ++i)
                    if (!$util.isString(message.repeatedStringNoDefault[i]))
                        return "repeatedStringNoDefault: string[] expected";
            }
            if (message.repeatedEnum != null && message.hasOwnProperty("repeatedEnum")) {
                if (!Array.isArray(message.repeatedEnum))
                    return "repeatedEnum: array expected";
                for (let i = 0; i < message.repeatedEnum.length; ++i)
                    switch (message.repeatedEnum[i]) {
                    default:
                        return "repeatedEnum: enum value[] expected";
                    case 0:
                    case 1:
                    case 2:
                        break;
                    }
            }
            if (message.repeatedMessage != null && message.hasOwnProperty("repeatedMessage")) {
                if (!Array.isArray(message.repeatedMessage))
                    return "repeatedMessage: array expected";
                for (let i = 0; i < message.repeatedMessage.length; ++i) {
                    let error = $root.pkg1.pkg2.user.verify(message.repeatedMessage[i]);
                    if (error)
                        return "repeatedMessage." + error;
                }
            }
            return null;
        };

        /**
         * Creates a person message from a plain object. Also converts values to their respective internal types.
         * @function fromObject
         * @memberof hmprotobuf.person
         * @static
         * @param {Object.<string,*>} object Plain object
         * @returns {hmprotobuf.person} person
         */
        person.fromObject = function fromObject(object) {
            if (object instanceof $root.hmprotobuf.person)
                return object;
            let message = new $root.hmprotobuf.person();
            if (object.singularInt32NoDefault != null)
                message.singularInt32NoDefault = object.singularInt32NoDefault | 0;
            if (object.singularInt64NoDefault != null)
                if ($util.Long)
                    (message.singularInt64NoDefault = $util.Long.fromValue(object.singularInt64NoDefault)).unsigned = false;
                else if (typeof object.singularInt64NoDefault === "string")
                    message.singularInt64NoDefault = parseInt(object.singularInt64NoDefault, 10);
                else if (typeof object.singularInt64NoDefault === "number")
                    message.singularInt64NoDefault = object.singularInt64NoDefault;
                else if (typeof object.singularInt64NoDefault === "object")
                    message.singularInt64NoDefault = new $util.LongBits(object.singularInt64NoDefault.low >>> 0, object.singularInt64NoDefault.high >>> 0).toNumber();
            if (object.singularSint32NoDefault != null)
                message.singularSint32NoDefault = object.singularSint32NoDefault | 0;
            if (object.singularSint64NoDefault != null)
                if ($util.Long)
                    (message.singularSint64NoDefault = $util.Long.fromValue(object.singularSint64NoDefault)).unsigned = false;
                else if (typeof object.singularSint64NoDefault === "string")
                    message.singularSint64NoDefault = parseInt(object.singularSint64NoDefault, 10);
                else if (typeof object.singularSint64NoDefault === "number")
                    message.singularSint64NoDefault = object.singularSint64NoDefault;
                else if (typeof object.singularSint64NoDefault === "object")
                    message.singularSint64NoDefault = new $util.LongBits(object.singularSint64NoDefault.low >>> 0, object.singularSint64NoDefault.high >>> 0).toNumber();
            if (object.singularUint32NoDefault != null)
                message.singularUint32NoDefault = object.singularUint32NoDefault >>> 0;
            if (object.singularUint64NoDefault != null)
                if ($util.Long)
                    (message.singularUint64NoDefault = $util.Long.fromValue(object.singularUint64NoDefault)).unsigned = true;
                else if (typeof object.singularUint64NoDefault === "string")
                    message.singularUint64NoDefault = parseInt(object.singularUint64NoDefault, 10);
                else if (typeof object.singularUint64NoDefault === "number")
                    message.singularUint64NoDefault = object.singularUint64NoDefault;
                else if (typeof object.singularUint64NoDefault === "object")
                    message.singularUint64NoDefault = new $util.LongBits(object.singularUint64NoDefault.low >>> 0, object.singularUint64NoDefault.high >>> 0).toNumber(true);
            if (object.singularFixed32NoDefault != null)
                message.singularFixed32NoDefault = object.singularFixed32NoDefault >>> 0;
            if (object.singularFixed64NoDefault != null)
                if ($util.Long)
                    (message.singularFixed64NoDefault = $util.Long.fromValue(object.singularFixed64NoDefault)).unsigned = false;
                else if (typeof object.singularFixed64NoDefault === "string")
                    message.singularFixed64NoDefault = parseInt(object.singularFixed64NoDefault, 10);
                else if (typeof object.singularFixed64NoDefault === "number")
                    message.singularFixed64NoDefault = object.singularFixed64NoDefault;
                else if (typeof object.singularFixed64NoDefault === "object")
                    message.singularFixed64NoDefault = new $util.LongBits(object.singularFixed64NoDefault.low >>> 0, object.singularFixed64NoDefault.high >>> 0).toNumber();
            if (object.singularSfixed32NoDefault != null)
                message.singularSfixed32NoDefault = object.singularSfixed32NoDefault | 0;
            if (object.singularSfixed64NoDefault != null)
                if ($util.Long)
                    (message.singularSfixed64NoDefault = $util.Long.fromValue(object.singularSfixed64NoDefault)).unsigned = false;
                else if (typeof object.singularSfixed64NoDefault === "string")
                    message.singularSfixed64NoDefault = parseInt(object.singularSfixed64NoDefault, 10);
                else if (typeof object.singularSfixed64NoDefault === "number")
                    message.singularSfixed64NoDefault = object.singularSfixed64NoDefault;
                else if (typeof object.singularSfixed64NoDefault === "object")
                    message.singularSfixed64NoDefault = new $util.LongBits(object.singularSfixed64NoDefault.low >>> 0, object.singularSfixed64NoDefault.high >>> 0).toNumber();
            if (object.singularFloatNoDefault != null)
                message.singularFloatNoDefault = Number(object.singularFloatNoDefault);
            if (object.singularDoubleNoDefault != null)
                message.singularDoubleNoDefault = Number(object.singularDoubleNoDefault);
            if (object.singularBoolNoDefault != null)
                message.singularBoolNoDefault = Boolean(object.singularBoolNoDefault);
            if (object.singularStringNoDefault != null)
                message.singularStringNoDefault = String(object.singularStringNoDefault);
            if (object.singularBytesNoDefault != null)
                if (typeof object.singularBytesNoDefault === "string")
                    $util.base64.decode(object.singularBytesNoDefault, message.singularBytesNoDefault = $util.newBuffer($util.base64.length(object.singularBytesNoDefault)), 0);
                else if (object.singularBytesNoDefault.length >= 0)
                    message.singularBytesNoDefault = object.singularBytesNoDefault;
            switch (object.singularEnum) {
            default:
                if (typeof object.singularEnum === "number") {
                    message.singularEnum = object.singularEnum;
                    break;
                }
                break;
            case "UNKNOWN":
            case 0:
                message.singularEnum = 0;
                break;
            case "ACTIVE":
            case 1:
                message.singularEnum = 1;
                break;
            case "INACTIVE":
            case 2:
                message.singularEnum = 2;
                break;
            }
            if (object.singularMessage != null) {
                if (typeof object.singularMessage !== "object")
                    throw TypeError(".hmprotobuf.person.singularMessage: object expected");
                message.singularMessage = $root.pkg1.pkg2.user.fromObject(object.singularMessage);
            }
            if (object.singularMapNoDefault) {
                if (typeof object.singularMapNoDefault !== "object")
                    throw TypeError(".hmprotobuf.person.singularMapNoDefault: object expected");
                message.singularMapNoDefault = {};
                for (let keys = Object.keys(object.singularMapNoDefault), i = 0; i < keys.length; ++i)
                    message.singularMapNoDefault[keys[i]] = object.singularMapNoDefault[keys[i]] | 0;
            }
            if (object.singularAny != null) {
                if (typeof object.singularAny !== "object")
                    throw TypeError(".hmprotobuf.person.singularAny: object expected");
                message.singularAny = $root.google.protobuf.Any.fromObject(object.singularAny);
            }
            if (object.singularOneof0_1 != null)
                message.singularOneof0_1 = String(object.singularOneof0_1);
            if (object.singularOneof0_2 != null)
                message.singularOneof0_2 = object.singularOneof0_2 | 0;
            if (object.singularOneof1_1 != null)
                message.singularOneof1_1 = object.singularOneof1_1 | 0;
            if (object.singularOneof1_2 != null)
                message.singularOneof1_2 = object.singularOneof1_2 | 0;
            if (object.singularOneof1_3 != null)
                message.singularOneof1_3 = object.singularOneof1_3 | 0;
            if (object.otherPerson_ != null) {
                if (typeof object.otherPerson_ !== "object")
                    throw TypeError(".hmprotobuf.person.otherPerson_: object expected");
                message.otherPerson_ = $root.hmprotobuf.other_person.fromObject(object.otherPerson_);
            }
            if (object.optionalStringNoDefault != null)
                message.optionalStringNoDefault = String(object.optionalStringNoDefault);
            switch (object.optionalEnum) {
            default:
                if (typeof object.optionalEnum === "number") {
                    message.optionalEnum = object.optionalEnum;
                    break;
                }
                break;
            case "UNKNOWN":
            case 0:
                message.optionalEnum = 0;
                break;
            case "ACTIVE":
            case 1:
                message.optionalEnum = 1;
                break;
            case "INACTIVE":
            case 2:
                message.optionalEnum = 2;
                break;
            }
            if (object.optionalMessage != null) {
                if (typeof object.optionalMessage !== "object")
                    throw TypeError(".hmprotobuf.person.optionalMessage: object expected");
                message.optionalMessage = $root.pkg1.pkg2.user.fromObject(object.optionalMessage);
            }
            if (object.repeatedStringNoDefault) {
                if (!Array.isArray(object.repeatedStringNoDefault))
                    throw TypeError(".hmprotobuf.person.repeatedStringNoDefault: array expected");
                message.repeatedStringNoDefault = [];
                for (let i = 0; i < object.repeatedStringNoDefault.length; ++i)
                    message.repeatedStringNoDefault[i] = String(object.repeatedStringNoDefault[i]);
            }
            if (object.repeatedEnum) {
                if (!Array.isArray(object.repeatedEnum))
                    throw TypeError(".hmprotobuf.person.repeatedEnum: array expected");
                message.repeatedEnum = [];
                for (let i = 0; i < object.repeatedEnum.length; ++i)
                    switch (object.repeatedEnum[i]) {
                    default:
                        if (typeof object.repeatedEnum[i] === "number") {
                            message.repeatedEnum[i] = object.repeatedEnum[i];
                            break;
                        }
                    case "UNKNOWN":
                    case 0:
                        message.repeatedEnum[i] = 0;
                        break;
                    case "ACTIVE":
                    case 1:
                        message.repeatedEnum[i] = 1;
                        break;
                    case "INACTIVE":
                    case 2:
                        message.repeatedEnum[i] = 2;
                        break;
                    }
            }
            if (object.repeatedMessage) {
                if (!Array.isArray(object.repeatedMessage))
                    throw TypeError(".hmprotobuf.person.repeatedMessage: array expected");
                message.repeatedMessage = [];
                for (let i = 0; i < object.repeatedMessage.length; ++i) {
                    if (typeof object.repeatedMessage[i] !== "object")
                        throw TypeError(".hmprotobuf.person.repeatedMessage: object expected");
                    message.repeatedMessage[i] = $root.pkg1.pkg2.user.fromObject(object.repeatedMessage[i]);
                }
            }
            return message;
        };

        /**
         * Creates a plain object from a person message. Also converts values to other types if specified.
         * @function toObject
         * @memberof hmprotobuf.person
         * @static
         * @param {hmprotobuf.person} message person
         * @param {$protobuf.IConversionOptions} [options] Conversion options
         * @returns {Object.<string,*>} Plain object
         */
        person.toObject = function toObject(message, options) {
            if (!options)
                options = {};
            let object = {};
            if (options.arrays || options.defaults) {
                object.repeatedStringNoDefault = [];
                object.repeatedEnum = [];
                object.repeatedMessage = [];
            }
            if (options.objects || options.defaults)
                object.singularMapNoDefault = {};
            if (options.defaults) {
                object.singularInt32NoDefault = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, false);
                    object.singularInt64NoDefault = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.singularInt64NoDefault = options.longs === String ? "0" : 0;
                object.singularSint32NoDefault = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, false);
                    object.singularSint64NoDefault = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.singularSint64NoDefault = options.longs === String ? "0" : 0;
                object.singularUint32NoDefault = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, true);
                    object.singularUint64NoDefault = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.singularUint64NoDefault = options.longs === String ? "0" : 0;
                object.singularFixed32NoDefault = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, false);
                    object.singularFixed64NoDefault = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.singularFixed64NoDefault = options.longs === String ? "0" : 0;
                object.singularSfixed32NoDefault = 0;
                if ($util.Long) {
                    let long = new $util.Long(0, 0, false);
                    object.singularSfixed64NoDefault = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
                } else
                    object.singularSfixed64NoDefault = options.longs === String ? "0" : 0;
                object.singularFloatNoDefault = 0;
                object.singularDoubleNoDefault = 0;
                object.singularBoolNoDefault = false;
                object.singularStringNoDefault = "";
                if (options.bytes === String)
                    object.singularBytesNoDefault = "";
                else {
                    object.singularBytesNoDefault = [];
                    if (options.bytes !== Array)
                        object.singularBytesNoDefault = $util.newBuffer(object.singularBytesNoDefault);
                }
                object.singularEnum = options.enums === String ? "UNKNOWN" : 0;
                object.singularMessage = null;
                object.singularAny = null;
                object.otherPerson_ = null;
            }
            if (message.singularInt32NoDefault != null && message.hasOwnProperty("singularInt32NoDefault"))
                object.singularInt32NoDefault = message.singularInt32NoDefault;
            if (message.singularInt64NoDefault != null && message.hasOwnProperty("singularInt64NoDefault"))
                if (typeof message.singularInt64NoDefault === "number")
                    object.singularInt64NoDefault = options.longs === String ? String(message.singularInt64NoDefault) : message.singularInt64NoDefault;
                else
                    object.singularInt64NoDefault = options.longs === String ? $util.Long.prototype.toString.call(message.singularInt64NoDefault) : options.longs === Number ? new $util.LongBits(message.singularInt64NoDefault.low >>> 0, message.singularInt64NoDefault.high >>> 0).toNumber() : message.singularInt64NoDefault;
            if (message.singularSint32NoDefault != null && message.hasOwnProperty("singularSint32NoDefault"))
                object.singularSint32NoDefault = message.singularSint32NoDefault;
            if (message.singularSint64NoDefault != null && message.hasOwnProperty("singularSint64NoDefault"))
                if (typeof message.singularSint64NoDefault === "number")
                    object.singularSint64NoDefault = options.longs === String ? String(message.singularSint64NoDefault) : message.singularSint64NoDefault;
                else
                    object.singularSint64NoDefault = options.longs === String ? $util.Long.prototype.toString.call(message.singularSint64NoDefault) : options.longs === Number ? new $util.LongBits(message.singularSint64NoDefault.low >>> 0, message.singularSint64NoDefault.high >>> 0).toNumber() : message.singularSint64NoDefault;
            if (message.singularUint32NoDefault != null && message.hasOwnProperty("singularUint32NoDefault"))
                object.singularUint32NoDefault = message.singularUint32NoDefault;
            if (message.singularUint64NoDefault != null && message.hasOwnProperty("singularUint64NoDefault"))
                if (typeof message.singularUint64NoDefault === "number")
                    object.singularUint64NoDefault = options.longs === String ? String(message.singularUint64NoDefault) : message.singularUint64NoDefault;
                else
                    object.singularUint64NoDefault = options.longs === String ? $util.Long.prototype.toString.call(message.singularUint64NoDefault) : options.longs === Number ? new $util.LongBits(message.singularUint64NoDefault.low >>> 0, message.singularUint64NoDefault.high >>> 0).toNumber(true) : message.singularUint64NoDefault;
            if (message.singularFixed32NoDefault != null && message.hasOwnProperty("singularFixed32NoDefault"))
                object.singularFixed32NoDefault = message.singularFixed32NoDefault;
            if (message.singularFixed64NoDefault != null && message.hasOwnProperty("singularFixed64NoDefault"))
                if (typeof message.singularFixed64NoDefault === "number")
                    object.singularFixed64NoDefault = options.longs === String ? String(message.singularFixed64NoDefault) : message.singularFixed64NoDefault;
                else
                    object.singularFixed64NoDefault = options.longs === String ? $util.Long.prototype.toString.call(message.singularFixed64NoDefault) : options.longs === Number ? new $util.LongBits(message.singularFixed64NoDefault.low >>> 0, message.singularFixed64NoDefault.high >>> 0).toNumber() : message.singularFixed64NoDefault;
            if (message.singularSfixed32NoDefault != null && message.hasOwnProperty("singularSfixed32NoDefault"))
                object.singularSfixed32NoDefault = message.singularSfixed32NoDefault;
            if (message.singularSfixed64NoDefault != null && message.hasOwnProperty("singularSfixed64NoDefault"))
                if (typeof message.singularSfixed64NoDefault === "number")
                    object.singularSfixed64NoDefault = options.longs === String ? String(message.singularSfixed64NoDefault) : message.singularSfixed64NoDefault;
                else
                    object.singularSfixed64NoDefault = options.longs === String ? $util.Long.prototype.toString.call(message.singularSfixed64NoDefault) : options.longs === Number ? new $util.LongBits(message.singularSfixed64NoDefault.low >>> 0, message.singularSfixed64NoDefault.high >>> 0).toNumber() : message.singularSfixed64NoDefault;
            if (message.singularFloatNoDefault != null && message.hasOwnProperty("singularFloatNoDefault"))
                object.singularFloatNoDefault = options.json && !isFinite(message.singularFloatNoDefault) ? String(message.singularFloatNoDefault) : message.singularFloatNoDefault;
            if (message.singularDoubleNoDefault != null && message.hasOwnProperty("singularDoubleNoDefault"))
                object.singularDoubleNoDefault = options.json && !isFinite(message.singularDoubleNoDefault) ? String(message.singularDoubleNoDefault) : message.singularDoubleNoDefault;
            if (message.singularBoolNoDefault != null && message.hasOwnProperty("singularBoolNoDefault"))
                object.singularBoolNoDefault = message.singularBoolNoDefault;
            if (message.singularStringNoDefault != null && message.hasOwnProperty("singularStringNoDefault"))
                object.singularStringNoDefault = message.singularStringNoDefault;
            if (message.singularBytesNoDefault != null && message.hasOwnProperty("singularBytesNoDefault"))
                object.singularBytesNoDefault = options.bytes === String ? $util.base64.encode(message.singularBytesNoDefault, 0, message.singularBytesNoDefault.length) : options.bytes === Array ? Array.prototype.slice.call(message.singularBytesNoDefault) : message.singularBytesNoDefault;
            if (message.singularEnum != null && message.hasOwnProperty("singularEnum"))
                object.singularEnum = options.enums === String ? $root.hmprotobuf.Status[message.singularEnum] === undefined ? message.singularEnum : $root.hmprotobuf.Status[message.singularEnum] : message.singularEnum;
            if (message.singularMessage != null && message.hasOwnProperty("singularMessage"))
                object.singularMessage = $root.pkg1.pkg2.user.toObject(message.singularMessage, options);
            let keys2;
            if (message.singularMapNoDefault && (keys2 = Object.keys(message.singularMapNoDefault)).length) {
                object.singularMapNoDefault = {};
                for (let j = 0; j < keys2.length; ++j)
                    object.singularMapNoDefault[keys2[j]] = message.singularMapNoDefault[keys2[j]];
            }
            if (message.singularAny != null && message.hasOwnProperty("singularAny"))
                object.singularAny = $root.google.protobuf.Any.toObject(message.singularAny, options);
            if (message.singularOneof0_1 != null && message.hasOwnProperty("singularOneof0_1")) {
                object.singularOneof0_1 = message.singularOneof0_1;
                if (options.oneofs)
                    object.result = "singularOneof0_1";
            }
            if (message.singularOneof0_2 != null && message.hasOwnProperty("singularOneof0_2")) {
                object.singularOneof0_2 = message.singularOneof0_2;
                if (options.oneofs)
                    object.result = "singularOneof0_2";
            }
            if (message.singularOneof1_1 != null && message.hasOwnProperty("singularOneof1_1")) {
                object.singularOneof1_1 = message.singularOneof1_1;
                if (options.oneofs)
                    object.pagination = "singularOneof1_1";
            }
            if (message.singularOneof1_2 != null && message.hasOwnProperty("singularOneof1_2")) {
                object.singularOneof1_2 = message.singularOneof1_2;
                if (options.oneofs)
                    object.pagination = "singularOneof1_2";
            }
            if (message.singularOneof1_3 != null && message.hasOwnProperty("singularOneof1_3")) {
                object.singularOneof1_3 = message.singularOneof1_3;
                if (options.oneofs)
                    object.pagination = "singularOneof1_3";
            }
            if (message.otherPerson_ != null && message.hasOwnProperty("otherPerson_"))
                object.otherPerson_ = $root.hmprotobuf.other_person.toObject(message.otherPerson_, options);
            if (message.optionalStringNoDefault != null && message.hasOwnProperty("optionalStringNoDefault")) {
                object.optionalStringNoDefault = message.optionalStringNoDefault;
                if (options.oneofs)
                    object._optionalStringNoDefault = "optionalStringNoDefault";
            }
            if (message.optionalEnum != null && message.hasOwnProperty("optionalEnum")) {
                object.optionalEnum = options.enums === String ? $root.hmprotobuf.Status[message.optionalEnum] === undefined ? message.optionalEnum : $root.hmprotobuf.Status[message.optionalEnum] : message.optionalEnum;
                if (options.oneofs)
                    object._optionalEnum = "optionalEnum";
            }
            if (message.optionalMessage != null && message.hasOwnProperty("optionalMessage")) {
                object.optionalMessage = $root.pkg1.pkg2.user.toObject(message.optionalMessage, options);
                if (options.oneofs)
                    object._optionalMessage = "optionalMessage";
            }
            if (message.repeatedStringNoDefault && message.repeatedStringNoDefault.length) {
                object.repeatedStringNoDefault = [];
                for (let j = 0; j < message.repeatedStringNoDefault.length; ++j)
                    object.repeatedStringNoDefault[j] = message.repeatedStringNoDefault[j];
            }
            if (message.repeatedEnum && message.repeatedEnum.length) {
                object.repeatedEnum = [];
                for (let j = 0; j < message.repeatedEnum.length; ++j)
                    object.repeatedEnum[j] = options.enums === String ? $root.hmprotobuf.Status[message.repeatedEnum[j]] === undefined ? message.repeatedEnum[j] : $root.hmprotobuf.Status[message.repeatedEnum[j]] : message.repeatedEnum[j];
            }
            if (message.repeatedMessage && message.repeatedMessage.length) {
                object.repeatedMessage = [];
                for (let j = 0; j < message.repeatedMessage.length; ++j)
                    object.repeatedMessage[j] = $root.pkg1.pkg2.user.toObject(message.repeatedMessage[j], options);
            }
            return object;
        };

        /**
         * Converts this person to JSON.
         * @function toJSON
         * @memberof hmprotobuf.person
         * @instance
         * @returns {Object.<string,*>} JSON object
         */
        person.prototype.toJSON = function toJSON() {
            return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
        };

        /**
         * Gets the default type url for person
         * @function getTypeUrl
         * @memberof hmprotobuf.person
         * @static
         * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
         * @returns {string} The default type url
         */
        person.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
            if (typeUrlPrefix === undefined) {
                typeUrlPrefix = "type.googleapis.com";
            }
            return typeUrlPrefix + "/hmprotobuf.person";
        };

        return person;
    })();

    return hmprotobuf;
})();

export const pkg1 = $root.pkg1 = (() => {

    /**
     * Namespace pkg1.
     * @exports pkg1
     * @namespace
     */
    const pkg1 = {};

    pkg1.pkg2 = (function() {

        /**
         * Namespace pkg2.
         * @memberof pkg1
         * @namespace
         */
        const pkg2 = {};

        /**
         * Status enum.
         * @name pkg1.pkg2.Status
         * @enum {number}
         * @property {number} UNKNOWN=0 UNKNOWN value
         * @property {number} ACTIVE=1 ACTIVE value
         * @property {number} INACTIVE=2 INACTIVE value
         */
        pkg2.Status = (function() {
            const valuesById = {}, values = Object.create(valuesById);
            values[valuesById[0] = "UNKNOWN"] = 0;
            values[valuesById[1] = "ACTIVE"] = 1;
            values[valuesById[2] = "INACTIVE"] = 2;
            return values;
        })();

        pkg2.user = (function() {

            /**
             * Properties of a user.
             * @memberof pkg1.pkg2
             * @interface Iuser
             * @property {string|null} [optionalStringNoDefault] user optionalStringNoDefault
             * @property {string|null} [optionalStringDefault] user optionalStringDefault
             * @property {string} requiredStringNoDefault user requiredStringNoDefault
             * @property {string} requiredStringDefault user requiredStringDefault
             * @property {Array.<string>|null} [repeatedStringNoDefault] user repeatedStringNoDefault
             * @property {string|null} [".pkg1.pkg2.extraInfo"] user .pkg1.pkg2.extraInfo
             */

            /**
             * Constructs a new user.
             * @memberof pkg1.pkg2
             * @classdesc Represents a user.
             * @implements Iuser
             * @constructor
             * @param {pkg1.pkg2.Iuser=} [properties] Properties to set
             */
            function user(properties) {
                this.repeatedStringNoDefault = [];
                if (properties)
                    for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                        if (properties[keys[i]] != null)
                            this[keys[i]] = properties[keys[i]];
            }

            /**
             * user optionalStringNoDefault.
             * @member {string} optionalStringNoDefault
             * @memberof pkg1.pkg2.user
             * @instance
             */
            user.prototype.optionalStringNoDefault = "";

            /**
             * user optionalStringDefault.
             * @member {string} optionalStringDefault
             * @memberof pkg1.pkg2.user
             * @instance
             */
            user.prototype.optionalStringDefault = "default_string";

            /**
             * user requiredStringNoDefault.
             * @member {string} requiredStringNoDefault
             * @memberof pkg1.pkg2.user
             * @instance
             */
            user.prototype.requiredStringNoDefault = "";

            /**
             * user requiredStringDefault.
             * @member {string} requiredStringDefault
             * @memberof pkg1.pkg2.user
             * @instance
             */
            user.prototype.requiredStringDefault = "default_string";

            /**
             * user repeatedStringNoDefault.
             * @member {Array.<string>} repeatedStringNoDefault
             * @memberof pkg1.pkg2.user
             * @instance
             */
            user.prototype.repeatedStringNoDefault = $util.emptyArray;

            /**
             * user .pkg1.pkg2.extraInfo.
             * @member {string} .pkg1.pkg2.extraInfo
             * @memberof pkg1.pkg2.user
             * @instance
             */
            user.prototype[".pkg1.pkg2.extraInfo"] = "";

            /**
             * Creates a new user instance using the specified properties.
             * @function create
             * @memberof pkg1.pkg2.user
             * @static
             * @param {pkg1.pkg2.Iuser=} [properties] Properties to set
             * @returns {pkg1.pkg2.user} user instance
             */
            user.create = function create(properties) {
                return new user(properties);
            };

            /**
             * Encodes the specified user message. Does not implicitly {@link pkg1.pkg2.user.verify|verify} messages.
             * @function encode
             * @memberof pkg1.pkg2.user
             * @static
             * @param {pkg1.pkg2.Iuser} message user message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            user.encode = function encode(message, writer) {
                if (!writer)
                    writer = $Writer.create();
                if (message.optionalStringNoDefault != null && Object.hasOwnProperty.call(message, "optionalStringNoDefault"))
                    writer.uint32(/* id 1, wireType 2 =*/10).string(message.optionalStringNoDefault);
                if (message.optionalStringDefault != null && Object.hasOwnProperty.call(message, "optionalStringDefault"))
                    writer.uint32(/* id 2, wireType 2 =*/18).string(message.optionalStringDefault);
                writer.uint32(/* id 3, wireType 2 =*/26).string(message.requiredStringNoDefault);
                writer.uint32(/* id 4, wireType 2 =*/34).string(message.requiredStringDefault);
                if (message.repeatedStringNoDefault != null && message.repeatedStringNoDefault.length)
                    for (let i = 0; i < message.repeatedStringNoDefault.length; ++i)
                        writer.uint32(/* id 5, wireType 2 =*/42).string(message.repeatedStringNoDefault[i]);
                if (message[".pkg1.pkg2.extraInfo"] != null && Object.hasOwnProperty.call(message, ".pkg1.pkg2.extraInfo"))
                    writer.uint32(/* id 101, wireType 2 =*/810).string(message[".pkg1.pkg2.extraInfo"]);
                return writer;
            };

            /**
             * Encodes the specified user message, length delimited. Does not implicitly {@link pkg1.pkg2.user.verify|verify} messages.
             * @function encodeDelimited
             * @memberof pkg1.pkg2.user
             * @static
             * @param {pkg1.pkg2.Iuser} message user message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            user.encodeDelimited = function encodeDelimited(message, writer) {
                return this.encode(message, writer).ldelim();
            };

            /**
             * Decodes a user message from the specified reader or buffer.
             * @function decode
             * @memberof pkg1.pkg2.user
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @param {number} [length] Message length if known beforehand
             * @returns {pkg1.pkg2.user} user
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            user.decode = function decode(reader, length, error) {
                if (!(reader instanceof $Reader))
                    reader = $Reader.create(reader);
                let end = length === undefined ? reader.len : reader.pos + length, message = new $root.pkg1.pkg2.user();
                while (reader.pos < end) {
                    let tag = reader.uint32();
                    if (tag === error)
                        break;
                    switch (tag >>> 3) {
                    case 1: {
                            message.optionalStringNoDefault = reader.string();
                            break;
                        }
                    case 2: {
                            message.optionalStringDefault = reader.string();
                            break;
                        }
                    case 3: {
                            message.requiredStringNoDefault = reader.string();
                            break;
                        }
                    case 4: {
                            message.requiredStringDefault = reader.string();
                            break;
                        }
                    case 5: {
                            if (!(message.repeatedStringNoDefault && message.repeatedStringNoDefault.length))
                                message.repeatedStringNoDefault = [];
                            message.repeatedStringNoDefault.push(reader.string());
                            break;
                        }
                    case 101: {
                            message[".pkg1.pkg2.extraInfo"] = reader.string();
                            break;
                        }
                    default:
                        reader.skipType(tag & 7);
                        break;
                    }
                }
                if (!message.hasOwnProperty("requiredStringNoDefault"))
                    throw $util.ProtocolError("missing required 'requiredStringNoDefault'", { instance: message });
                if (!message.hasOwnProperty("requiredStringDefault"))
                    throw $util.ProtocolError("missing required 'requiredStringDefault'", { instance: message });
                return message;
            };

            /**
             * Decodes a user message from the specified reader or buffer, length delimited.
             * @function decodeDelimited
             * @memberof pkg1.pkg2.user
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @returns {pkg1.pkg2.user} user
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            user.decodeDelimited = function decodeDelimited(reader) {
                if (!(reader instanceof $Reader))
                    reader = new $Reader(reader);
                return this.decode(reader, reader.uint32());
            };

            /**
             * Verifies a user message.
             * @function verify
             * @memberof pkg1.pkg2.user
             * @static
             * @param {Object.<string,*>} message Plain object to verify
             * @returns {string|null} `null` if valid, otherwise the reason why it is not
             */
            user.verify = function verify(message) {
                if (typeof message !== "object" || message === null)
                    return "object expected";
                if (message.optionalStringNoDefault != null && message.hasOwnProperty("optionalStringNoDefault"))
                    if (!$util.isString(message.optionalStringNoDefault))
                        return "optionalStringNoDefault: string expected";
                if (message.optionalStringDefault != null && message.hasOwnProperty("optionalStringDefault"))
                    if (!$util.isString(message.optionalStringDefault))
                        return "optionalStringDefault: string expected";
                if (!$util.isString(message.requiredStringNoDefault))
                    return "requiredStringNoDefault: string expected";
                if (!$util.isString(message.requiredStringDefault))
                    return "requiredStringDefault: string expected";
                if (message.repeatedStringNoDefault != null && message.hasOwnProperty("repeatedStringNoDefault")) {
                    if (!Array.isArray(message.repeatedStringNoDefault))
                        return "repeatedStringNoDefault: array expected";
                    for (let i = 0; i < message.repeatedStringNoDefault.length; ++i)
                        if (!$util.isString(message.repeatedStringNoDefault[i]))
                            return "repeatedStringNoDefault: string[] expected";
                }
                if (message[".pkg1.pkg2.extraInfo"] != null && message.hasOwnProperty(".pkg1.pkg2.extraInfo"))
                    if (!$util.isString(message[".pkg1.pkg2.extraInfo"]))
                        return ".pkg1.pkg2.extraInfo: string expected";
                return null;
            };

            /**
             * Creates a user message from a plain object. Also converts values to their respective internal types.
             * @function fromObject
             * @memberof pkg1.pkg2.user
             * @static
             * @param {Object.<string,*>} object Plain object
             * @returns {pkg1.pkg2.user} user
             */
            user.fromObject = function fromObject(object) {
                if (object instanceof $root.pkg1.pkg2.user)
                    return object;
                let message = new $root.pkg1.pkg2.user();
                if (object.optionalStringNoDefault != null)
                    message.optionalStringNoDefault = String(object.optionalStringNoDefault);
                if (object.optionalStringDefault != null)
                    message.optionalStringDefault = String(object.optionalStringDefault);
                if (object.requiredStringNoDefault != null)
                    message.requiredStringNoDefault = String(object.requiredStringNoDefault);
                if (object.requiredStringDefault != null)
                    message.requiredStringDefault = String(object.requiredStringDefault);
                if (object.repeatedStringNoDefault) {
                    if (!Array.isArray(object.repeatedStringNoDefault))
                        throw TypeError(".pkg1.pkg2.user.repeatedStringNoDefault: array expected");
                    message.repeatedStringNoDefault = [];
                    for (let i = 0; i < object.repeatedStringNoDefault.length; ++i)
                        message.repeatedStringNoDefault[i] = String(object.repeatedStringNoDefault[i]);
                }
                if (object[".pkg1.pkg2.extraInfo"] != null)
                    message[".pkg1.pkg2.extraInfo"] = String(object[".pkg1.pkg2.extraInfo"]);
                return message;
            };

            /**
             * Creates a plain object from a user message. Also converts values to other types if specified.
             * @function toObject
             * @memberof pkg1.pkg2.user
             * @static
             * @param {pkg1.pkg2.user} message user
             * @param {$protobuf.IConversionOptions} [options] Conversion options
             * @returns {Object.<string,*>} Plain object
             */
            user.toObject = function toObject(message, options) {
                if (!options)
                    options = {};
                let object = {};
                if (options.arrays || options.defaults)
                    object.repeatedStringNoDefault = [];
                if (options.defaults) {
                    object.optionalStringNoDefault = "";
                    object.optionalStringDefault = "default_string";
                    object.requiredStringNoDefault = "";
                    object.requiredStringDefault = "default_string";
                    object[".pkg1.pkg2.extraInfo"] = "";
                }
                if (message.optionalStringNoDefault != null && message.hasOwnProperty("optionalStringNoDefault"))
                    object.optionalStringNoDefault = message.optionalStringNoDefault;
                if (message.optionalStringDefault != null && message.hasOwnProperty("optionalStringDefault"))
                    object.optionalStringDefault = message.optionalStringDefault;
                if (message.requiredStringNoDefault != null && message.hasOwnProperty("requiredStringNoDefault"))
                    object.requiredStringNoDefault = message.requiredStringNoDefault;
                if (message.requiredStringDefault != null && message.hasOwnProperty("requiredStringDefault"))
                    object.requiredStringDefault = message.requiredStringDefault;
                if (message.repeatedStringNoDefault && message.repeatedStringNoDefault.length) {
                    object.repeatedStringNoDefault = [];
                    for (let j = 0; j < message.repeatedStringNoDefault.length; ++j)
                        object.repeatedStringNoDefault[j] = message.repeatedStringNoDefault[j];
                }
                if (message[".pkg1.pkg2.extraInfo"] != null && message.hasOwnProperty(".pkg1.pkg2.extraInfo"))
                    object[".pkg1.pkg2.extraInfo"] = message[".pkg1.pkg2.extraInfo"];
                return object;
            };

            /**
             * Converts this user to JSON.
             * @function toJSON
             * @memberof pkg1.pkg2.user
             * @instance
             * @returns {Object.<string,*>} JSON object
             */
            user.prototype.toJSON = function toJSON() {
                return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
            };

            /**
             * Gets the default type url for user
             * @function getTypeUrl
             * @memberof pkg1.pkg2.user
             * @static
             * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns {string} The default type url
             */
            user.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
                if (typeUrlPrefix === undefined) {
                    typeUrlPrefix = "type.googleapis.com";
                }
                return typeUrlPrefix + "/pkg1.pkg2.user";
            };

            return user;
        })();

        return pkg2;
    })();

    return pkg1;
})();

export const google = $root.google = (() => {

    /**
     * Namespace google.
     * @exports google
     * @namespace
     */
    const google = {};

    google.protobuf = (function() {

        /**
         * Namespace protobuf.
         * @memberof google
         * @namespace
         */
        const protobuf = {};

        protobuf.Any = (function() {

            /**
             * Properties of an Any.
             * @memberof google.protobuf
             * @interface IAny
             * @property {string|null} [type_url] Any type_url
             * @property {Uint8Array|null} [value] Any value
             */

            /**
             * Constructs a new Any.
             * @memberof google.protobuf
             * @classdesc Represents an Any.
             * @implements IAny
             * @constructor
             * @param {google.protobuf.IAny=} [properties] Properties to set
             */
            function Any(properties) {
                if (properties)
                    for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                        if (properties[keys[i]] != null)
                            this[keys[i]] = properties[keys[i]];
            }

            /**
             * Any type_url.
             * @member {string} type_url
             * @memberof google.protobuf.Any
             * @instance
             */
            Any.prototype.type_url = "";

            /**
             * Any value.
             * @member {Uint8Array} value
             * @memberof google.protobuf.Any
             * @instance
             */
            Any.prototype.value = $util.newBuffer([]);

            /**
             * Creates a new Any instance using the specified properties.
             * @function create
             * @memberof google.protobuf.Any
             * @static
             * @param {google.protobuf.IAny=} [properties] Properties to set
             * @returns {google.protobuf.Any} Any instance
             */
            Any.create = function create(properties) {
                return new Any(properties);
            };

            /**
             * Encodes the specified Any message. Does not implicitly {@link google.protobuf.Any.verify|verify} messages.
             * @function encode
             * @memberof google.protobuf.Any
             * @static
             * @param {google.protobuf.IAny} message Any message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            Any.encode = function encode(message, writer) {
                if (!writer)
                    writer = $Writer.create();
                if (message.type_url != null && Object.hasOwnProperty.call(message, "type_url"))
                    writer.uint32(/* id 1, wireType 2 =*/10).string(message.type_url);
                if (message.value != null && Object.hasOwnProperty.call(message, "value"))
                    writer.uint32(/* id 2, wireType 2 =*/18).bytes(message.value);
                return writer;
            };

            /**
             * Encodes the specified Any message, length delimited. Does not implicitly {@link google.protobuf.Any.verify|verify} messages.
             * @function encodeDelimited
             * @memberof google.protobuf.Any
             * @static
             * @param {google.protobuf.IAny} message Any message or plain object to encode
             * @param {$protobuf.Writer} [writer] Writer to encode to
             * @returns {$protobuf.Writer} Writer
             */
            Any.encodeDelimited = function encodeDelimited(message, writer) {
                return this.encode(message, writer).ldelim();
            };

            /**
             * Decodes an Any message from the specified reader or buffer.
             * @function decode
             * @memberof google.protobuf.Any
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @param {number} [length] Message length if known beforehand
             * @returns {google.protobuf.Any} Any
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            Any.decode = function decode(reader, length, error) {
                if (!(reader instanceof $Reader))
                    reader = $Reader.create(reader);
                let end = length === undefined ? reader.len : reader.pos + length, message = new $root.google.protobuf.Any();
                while (reader.pos < end) {
                    let tag = reader.uint32();
                    if (tag === error)
                        break;
                    switch (tag >>> 3) {
                    case 1: {
                            message.type_url = reader.string();
                            break;
                        }
                    case 2: {
                            message.value = reader.bytes();
                            break;
                        }
                    default:
                        reader.skipType(tag & 7);
                        break;
                    }
                }
                return message;
            };

            /**
             * Decodes an Any message from the specified reader or buffer, length delimited.
             * @function decodeDelimited
             * @memberof google.protobuf.Any
             * @static
             * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
             * @returns {google.protobuf.Any} Any
             * @throws {Error} If the payload is not a reader or valid buffer
             * @throws {$protobuf.util.ProtocolError} If required fields are missing
             */
            Any.decodeDelimited = function decodeDelimited(reader) {
                if (!(reader instanceof $Reader))
                    reader = new $Reader(reader);
                return this.decode(reader, reader.uint32());
            };

            /**
             * Verifies an Any message.
             * @function verify
             * @memberof google.protobuf.Any
             * @static
             * @param {Object.<string,*>} message Plain object to verify
             * @returns {string|null} `null` if valid, otherwise the reason why it is not
             */
            Any.verify = function verify(message) {
                if (typeof message !== "object" || message === null)
                    return "object expected";
                if (message.type_url != null && message.hasOwnProperty("type_url"))
                    if (!$util.isString(message.type_url))
                        return "type_url: string expected";
                if (message.value != null && message.hasOwnProperty("value"))
                    if (!(message.value && typeof message.value.length === "number" || $util.isString(message.value)))
                        return "value: buffer expected";
                return null;
            };

            /**
             * Creates an Any message from a plain object. Also converts values to their respective internal types.
             * @function fromObject
             * @memberof google.protobuf.Any
             * @static
             * @param {Object.<string,*>} object Plain object
             * @returns {google.protobuf.Any} Any
             */
            Any.fromObject = function fromObject(object) {
                if (object instanceof $root.google.protobuf.Any)
                    return object;
                let message = new $root.google.protobuf.Any();
                if (object.type_url != null)
                    message.type_url = String(object.type_url);
                if (object.value != null)
                    if (typeof object.value === "string")
                        $util.base64.decode(object.value, message.value = $util.newBuffer($util.base64.length(object.value)), 0);
                    else if (object.value.length >= 0)
                        message.value = object.value;
                return message;
            };

            /**
             * Creates a plain object from an Any message. Also converts values to other types if specified.
             * @function toObject
             * @memberof google.protobuf.Any
             * @static
             * @param {google.protobuf.Any} message Any
             * @param {$protobuf.IConversionOptions} [options] Conversion options
             * @returns {Object.<string,*>} Plain object
             */
            Any.toObject = function toObject(message, options) {
                if (!options)
                    options = {};
                let object = {};
                if (options.defaults) {
                    object.type_url = "";
                    if (options.bytes === String)
                        object.value = "";
                    else {
                        object.value = [];
                        if (options.bytes !== Array)
                            object.value = $util.newBuffer(object.value);
                    }
                }
                if (message.type_url != null && message.hasOwnProperty("type_url"))
                    object.type_url = message.type_url;
                if (message.value != null && message.hasOwnProperty("value"))
                    object.value = options.bytes === String ? $util.base64.encode(message.value, 0, message.value.length) : options.bytes === Array ? Array.prototype.slice.call(message.value) : message.value;
                return object;
            };

            /**
             * Converts this Any to JSON.
             * @function toJSON
             * @memberof google.protobuf.Any
             * @instance
             * @returns {Object.<string,*>} JSON object
             */
            Any.prototype.toJSON = function toJSON() {
                return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
            };

            /**
             * Gets the default type url for Any
             * @function getTypeUrl
             * @memberof google.protobuf.Any
             * @static
             * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
             * @returns {string} The default type url
             */
            Any.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
                if (typeUrlPrefix === undefined) {
                    typeUrlPrefix = "type.googleapis.com";
                }
                return typeUrlPrefix + "/google.protobuf.Any";
            };

            return Any;
        })();

        return protobuf;
    })();

    return google;
})();

export const person2 = $root.person2 = (() => {

    /**
     * Properties of a person2.
     * @exports Iperson2
     * @interface Iperson2
     * @property {pkg1.pkg2.Iuser|null} [user_] person2 user_
     * @property {Iuser2|null} [user2_] person2 user2_
     * @property {Iuser3|null} [user3_] person2 user3_
     */

    /**
     * Constructs a new person2.
     * @exports person2
     * @classdesc Represents a person2.
     * @implements Iperson2
     * @constructor
     * @param {Iperson2=} [properties] Properties to set
     */
    function person2(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * person2 user_.
     * @member {pkg1.pkg2.Iuser|null|undefined} user_
     * @memberof person2
     * @instance
     */
    person2.prototype.user_ = null;

    /**
     * person2 user2_.
     * @member {Iuser2|null|undefined} user2_
     * @memberof person2
     * @instance
     */
    person2.prototype.user2_ = null;

    /**
     * person2 user3_.
     * @member {Iuser3|null|undefined} user3_
     * @memberof person2
     * @instance
     */
    person2.prototype.user3_ = null;

    /**
     * Creates a new person2 instance using the specified properties.
     * @function create
     * @memberof person2
     * @static
     * @param {Iperson2=} [properties] Properties to set
     * @returns {person2} person2 instance
     */
    person2.create = function create(properties) {
        return new person2(properties);
    };

    /**
     * Encodes the specified person2 message. Does not implicitly {@link person2.verify|verify} messages.
     * @function encode
     * @memberof person2
     * @static
     * @param {Iperson2} message person2 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    person2.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.user_ != null && Object.hasOwnProperty.call(message, "user_"))
            $root.pkg1.pkg2.user.encode(message.user_, writer.uint32(/* id 1, wireType 2 =*/10).fork()).ldelim();
        if (message.user2_ != null && Object.hasOwnProperty.call(message, "user2_"))
            $root.user2.encode(message.user2_, writer.uint32(/* id 2, wireType 2 =*/18).fork()).ldelim();
        if (message.user3_ != null && Object.hasOwnProperty.call(message, "user3_"))
            $root.user3.encode(message.user3_, writer.uint32(/* id 3, wireType 2 =*/26).fork()).ldelim();
        return writer;
    };

    /**
     * Encodes the specified person2 message, length delimited. Does not implicitly {@link person2.verify|verify} messages.
     * @function encodeDelimited
     * @memberof person2
     * @static
     * @param {Iperson2} message person2 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    person2.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a person2 message from the specified reader or buffer.
     * @function decode
     * @memberof person2
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {person2} person2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    person2.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.person2();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.user_ = $root.pkg1.pkg2.user.decode(reader, reader.uint32());
                    break;
                }
            case 2: {
                    message.user2_ = $root.user2.decode(reader, reader.uint32());
                    break;
                }
            case 3: {
                    message.user3_ = $root.user3.decode(reader, reader.uint32());
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes a person2 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof person2
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {person2} person2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    person2.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a person2 message.
     * @function verify
     * @memberof person2
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    person2.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.user_ != null && message.hasOwnProperty("user_")) {
            let error = $root.pkg1.pkg2.user.verify(message.user_);
            if (error)
                return "user_." + error;
        }
        if (message.user2_ != null && message.hasOwnProperty("user2_")) {
            let error = $root.user2.verify(message.user2_);
            if (error)
                return "user2_." + error;
        }
        if (message.user3_ != null && message.hasOwnProperty("user3_")) {
            let error = $root.user3.verify(message.user3_);
            if (error)
                return "user3_." + error;
        }
        return null;
    };

    /**
     * Creates a person2 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof person2
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {person2} person2
     */
    person2.fromObject = function fromObject(object) {
        if (object instanceof $root.person2)
            return object;
        let message = new $root.person2();
        if (object.user_ != null) {
            if (typeof object.user_ !== "object")
                throw TypeError(".person2.user_: object expected");
            message.user_ = $root.pkg1.pkg2.user.fromObject(object.user_);
        }
        if (object.user2_ != null) {
            if (typeof object.user2_ !== "object")
                throw TypeError(".person2.user2_: object expected");
            message.user2_ = $root.user2.fromObject(object.user2_);
        }
        if (object.user3_ != null) {
            if (typeof object.user3_ !== "object")
                throw TypeError(".person2.user3_: object expected");
            message.user3_ = $root.user3.fromObject(object.user3_);
        }
        return message;
    };

    /**
     * Creates a plain object from a person2 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof person2
     * @static
     * @param {person2} message person2
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    person2.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults) {
            object.user_ = null;
            object.user2_ = null;
            object.user3_ = null;
        }
        if (message.user_ != null && message.hasOwnProperty("user_"))
            object.user_ = $root.pkg1.pkg2.user.toObject(message.user_, options);
        if (message.user2_ != null && message.hasOwnProperty("user2_"))
            object.user2_ = $root.user2.toObject(message.user2_, options);
        if (message.user3_ != null && message.hasOwnProperty("user3_"))
            object.user3_ = $root.user3.toObject(message.user3_, options);
        return object;
    };

    /**
     * Converts this person2 to JSON.
     * @function toJSON
     * @memberof person2
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    person2.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for person2
     * @function getTypeUrl
     * @memberof person2
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    person2.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/person2";
    };

    return person2;
})();

export const user2 = $root.user2 = (() => {

    /**
     * Properties of a user2.
     * @exports Iuser2
     * @interface Iuser2
     * @property {string|null} [optionalStringNoDefault] user2 optionalStringNoDefault
     */

    /**
     * Constructs a new user2.
     * @exports user2
     * @classdesc Represents a user2.
     * @implements Iuser2
     * @constructor
     * @param {Iuser2=} [properties] Properties to set
     */
    function user2(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * user2 optionalStringNoDefault.
     * @member {string} optionalStringNoDefault
     * @memberof user2
     * @instance
     */
    user2.prototype.optionalStringNoDefault = "";

    /**
     * Creates a new user2 instance using the specified properties.
     * @function create
     * @memberof user2
     * @static
     * @param {Iuser2=} [properties] Properties to set
     * @returns {user2} user2 instance
     */
    user2.create = function create(properties) {
        return new user2(properties);
    };

    /**
     * Encodes the specified user2 message. Does not implicitly {@link user2.verify|verify} messages.
     * @function encode
     * @memberof user2
     * @static
     * @param {Iuser2} message user2 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    user2.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.optionalStringNoDefault != null && Object.hasOwnProperty.call(message, "optionalStringNoDefault"))
            writer.uint32(/* id 1, wireType 2 =*/10).string(message.optionalStringNoDefault);
        return writer;
    };

    /**
     * Encodes the specified user2 message, length delimited. Does not implicitly {@link user2.verify|verify} messages.
     * @function encodeDelimited
     * @memberof user2
     * @static
     * @param {Iuser2} message user2 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    user2.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a user2 message from the specified reader or buffer.
     * @function decode
     * @memberof user2
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {user2} user2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    user2.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.user2();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.optionalStringNoDefault = reader.string();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes a user2 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof user2
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {user2} user2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    user2.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a user2 message.
     * @function verify
     * @memberof user2
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    user2.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.optionalStringNoDefault != null && message.hasOwnProperty("optionalStringNoDefault"))
            if (!$util.isString(message.optionalStringNoDefault))
                return "optionalStringNoDefault: string expected";
        return null;
    };

    /**
     * Creates a user2 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof user2
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {user2} user2
     */
    user2.fromObject = function fromObject(object) {
        if (object instanceof $root.user2)
            return object;
        let message = new $root.user2();
        if (object.optionalStringNoDefault != null)
            message.optionalStringNoDefault = String(object.optionalStringNoDefault);
        return message;
    };

    /**
     * Creates a plain object from a user2 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof user2
     * @static
     * @param {user2} message user2
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    user2.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults)
            object.optionalStringNoDefault = "";
        if (message.optionalStringNoDefault != null && message.hasOwnProperty("optionalStringNoDefault"))
            object.optionalStringNoDefault = message.optionalStringNoDefault;
        return object;
    };

    /**
     * Converts this user2 to JSON.
     * @function toJSON
     * @memberof user2
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    user2.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for user2
     * @function getTypeUrl
     * @memberof user2
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    user2.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/user2";
    };

    return user2;
})();

export const user3 = $root.user3 = (() => {

    /**
     * Properties of a user3.
     * @exports Iuser3
     * @interface Iuser3
     * @property {string|null} [optionalStringNoDefault] user3 optionalStringNoDefault
     */

    /**
     * Constructs a new user3.
     * @exports user3
     * @classdesc Represents a user3.
     * @implements Iuser3
     * @constructor
     * @param {Iuser3=} [properties] Properties to set
     */
    function user3(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * user3 optionalStringNoDefault.
     * @member {string} optionalStringNoDefault
     * @memberof user3
     * @instance
     */
    user3.prototype.optionalStringNoDefault = "";

    /**
     * Creates a new user3 instance using the specified properties.
     * @function create
     * @memberof user3
     * @static
     * @param {Iuser3=} [properties] Properties to set
     * @returns {user3} user3 instance
     */
    user3.create = function create(properties) {
        return new user3(properties);
    };

    /**
     * Encodes the specified user3 message. Does not implicitly {@link user3.verify|verify} messages.
     * @function encode
     * @memberof user3
     * @static
     * @param {Iuser3} message user3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    user3.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.optionalStringNoDefault != null && Object.hasOwnProperty.call(message, "optionalStringNoDefault"))
            writer.uint32(/* id 1, wireType 2 =*/10).string(message.optionalStringNoDefault);
        return writer;
    };

    /**
     * Encodes the specified user3 message, length delimited. Does not implicitly {@link user3.verify|verify} messages.
     * @function encodeDelimited
     * @memberof user3
     * @static
     * @param {Iuser3} message user3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    user3.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a user3 message from the specified reader or buffer.
     * @function decode
     * @memberof user3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {user3} user3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    user3.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.user3();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.optionalStringNoDefault = reader.string();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes a user3 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof user3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {user3} user3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    user3.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a user3 message.
     * @function verify
     * @memberof user3
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    user3.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.optionalStringNoDefault != null && message.hasOwnProperty("optionalStringNoDefault"))
            if (!$util.isString(message.optionalStringNoDefault))
                return "optionalStringNoDefault: string expected";
        return null;
    };

    /**
     * Creates a user3 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof user3
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {user3} user3
     */
    user3.fromObject = function fromObject(object) {
        if (object instanceof $root.user3)
            return object;
        let message = new $root.user3();
        if (object.optionalStringNoDefault != null)
            message.optionalStringNoDefault = String(object.optionalStringNoDefault);
        return message;
    };

    /**
     * Creates a plain object from a user3 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof user3
     * @static
     * @param {user3} message user3
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    user3.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults)
            object.optionalStringNoDefault = "";
        if (message.optionalStringNoDefault != null && message.hasOwnProperty("optionalStringNoDefault"))
            object.optionalStringNoDefault = message.optionalStringNoDefault;
        return object;
    };

    /**
     * Converts this user3 to JSON.
     * @function toJSON
     * @memberof user3
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    user3.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for user3
     * @function getTypeUrl
     * @memberof user3
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    user3.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/user3";
    };

    return user3;
})();

/**
 * repeated_test_pb3_enum enum.
 * @exports repeated_test_pb3_enum
 * @enum {number}
 * @property {number} REPEATED_TEST_PB3_UNKNOWN=0 REPEATED_TEST_PB3_UNKNOWN value
 * @property {number} REPEATED_TEST_PB3_ACTIVE=1 REPEATED_TEST_PB3_ACTIVE value
 * @property {number} REPEATED_TEST_PB3_INACTIVE=2 REPEATED_TEST_PB3_INACTIVE value
 */
export const repeated_test_pb3_enum = $root.repeated_test_pb3_enum = (() => {
    const valuesById = {}, values = Object.create(valuesById);
    values[valuesById[0] = "REPEATED_TEST_PB3_UNKNOWN"] = 0;
    values[valuesById[1] = "REPEATED_TEST_PB3_ACTIVE"] = 1;
    values[valuesById[2] = "REPEATED_TEST_PB3_INACTIVE"] = 2;
    return values;
})();

export const repeated_test_pb3_message = $root.repeated_test_pb3_message = (() => {

    /**
     * Properties of a repeated_test_pb3_message.
     * @exports Irepeated_test_pb3_message
     * @interface Irepeated_test_pb3_message
     * @property {string|null} [content] repeated_test_pb3_message content
     */

    /**
     * Constructs a new repeated_test_pb3_message.
     * @exports repeated_test_pb3_message
     * @classdesc Represents a repeated_test_pb3_message.
     * @implements Irepeated_test_pb3_message
     * @constructor
     * @param {Irepeated_test_pb3_message=} [properties] Properties to set
     */
    function repeated_test_pb3_message(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * repeated_test_pb3_message content.
     * @member {string} content
     * @memberof repeated_test_pb3_message
     * @instance
     */
    repeated_test_pb3_message.prototype.content = "";

    /**
     * Creates a new repeated_test_pb3_message instance using the specified properties.
     * @function create
     * @memberof repeated_test_pb3_message
     * @static
     * @param {Irepeated_test_pb3_message=} [properties] Properties to set
     * @returns {repeated_test_pb3_message} repeated_test_pb3_message instance
     */
    repeated_test_pb3_message.create = function create(properties) {
        return new repeated_test_pb3_message(properties);
    };

    /**
     * Encodes the specified repeated_test_pb3_message message. Does not implicitly {@link repeated_test_pb3_message.verify|verify} messages.
     * @function encode
     * @memberof repeated_test_pb3_message
     * @static
     * @param {Irepeated_test_pb3_message} message repeated_test_pb3_message message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    repeated_test_pb3_message.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.content != null && Object.hasOwnProperty.call(message, "content"))
            writer.uint32(/* id 1, wireType 2 =*/10).string(message.content);
        return writer;
    };

    /**
     * Encodes the specified repeated_test_pb3_message message, length delimited. Does not implicitly {@link repeated_test_pb3_message.verify|verify} messages.
     * @function encodeDelimited
     * @memberof repeated_test_pb3_message
     * @static
     * @param {Irepeated_test_pb3_message} message repeated_test_pb3_message message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    repeated_test_pb3_message.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a repeated_test_pb3_message message from the specified reader or buffer.
     * @function decode
     * @memberof repeated_test_pb3_message
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {repeated_test_pb3_message} repeated_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    repeated_test_pb3_message.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.repeated_test_pb3_message();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.content = reader.string();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes a repeated_test_pb3_message message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof repeated_test_pb3_message
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {repeated_test_pb3_message} repeated_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    repeated_test_pb3_message.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a repeated_test_pb3_message message.
     * @function verify
     * @memberof repeated_test_pb3_message
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    repeated_test_pb3_message.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.content != null && message.hasOwnProperty("content"))
            if (!$util.isString(message.content))
                return "content: string expected";
        return null;
    };

    /**
     * Creates a repeated_test_pb3_message message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof repeated_test_pb3_message
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {repeated_test_pb3_message} repeated_test_pb3_message
     */
    repeated_test_pb3_message.fromObject = function fromObject(object) {
        if (object instanceof $root.repeated_test_pb3_message)
            return object;
        let message = new $root.repeated_test_pb3_message();
        if (object.content != null)
            message.content = String(object.content);
        return message;
    };

    /**
     * Creates a plain object from a repeated_test_pb3_message message. Also converts values to other types if specified.
     * @function toObject
     * @memberof repeated_test_pb3_message
     * @static
     * @param {repeated_test_pb3_message} message repeated_test_pb3_message
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    repeated_test_pb3_message.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults)
            object.content = "";
        if (message.content != null && message.hasOwnProperty("content"))
            object.content = message.content;
        return object;
    };

    /**
     * Converts this repeated_test_pb3_message to JSON.
     * @function toJSON
     * @memberof repeated_test_pb3_message
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    repeated_test_pb3_message.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for repeated_test_pb3_message
     * @function getTypeUrl
     * @memberof repeated_test_pb3_message
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    repeated_test_pb3_message.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/repeated_test_pb3_message";
    };

    return repeated_test_pb3_message;
})();

export const repeated_test_pb3 = $root.repeated_test_pb3 = (() => {

    /**
     * Properties of a repeated_test_pb3.
     * @exports Irepeated_test_pb3
     * @interface Irepeated_test_pb3
     * @property {Array.<string>|null} [repeatedString] repeated_test_pb3 repeatedString
     * @property {Array.<Uint8Array>|null} [repeatedBytes] repeated_test_pb3 repeatedBytes
     * @property {Array.<repeated_test_pb3_enum>|null} [repeatedEnum] repeated_test_pb3 repeatedEnum
     * @property {Array.<Irepeated_test_pb3_message>|null} [repeatedMessage] repeated_test_pb3 repeatedMessage
     * @property {Array.<number|Long>|null} [repeatedInt64] repeated_test_pb3 repeatedInt64
     */

    /**
     * Constructs a new repeated_test_pb3.
     * @exports repeated_test_pb3
     * @classdesc Represents a repeated_test_pb3.
     * @implements Irepeated_test_pb3
     * @constructor
     * @param {Irepeated_test_pb3=} [properties] Properties to set
     */
    function repeated_test_pb3(properties) {
        this.repeatedString = [];
        this.repeatedBytes = [];
        this.repeatedEnum = [];
        this.repeatedMessage = [];
        this.repeatedInt64 = [];
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * repeated_test_pb3 repeatedString.
     * @member {Array.<string>} repeatedString
     * @memberof repeated_test_pb3
     * @instance
     */
    repeated_test_pb3.prototype.repeatedString = $util.emptyArray;

    /**
     * repeated_test_pb3 repeatedBytes.
     * @member {Array.<Uint8Array>} repeatedBytes
     * @memberof repeated_test_pb3
     * @instance
     */
    repeated_test_pb3.prototype.repeatedBytes = $util.emptyArray;

    /**
     * repeated_test_pb3 repeatedEnum.
     * @member {Array.<repeated_test_pb3_enum>} repeatedEnum
     * @memberof repeated_test_pb3
     * @instance
     */
    repeated_test_pb3.prototype.repeatedEnum = $util.emptyArray;

    /**
     * repeated_test_pb3 repeatedMessage.
     * @member {Array.<Irepeated_test_pb3_message>} repeatedMessage
     * @memberof repeated_test_pb3
     * @instance
     */
    repeated_test_pb3.prototype.repeatedMessage = $util.emptyArray;

    /**
     * repeated_test_pb3 repeatedInt64.
     * @member {Array.<number|Long>} repeatedInt64
     * @memberof repeated_test_pb3
     * @instance
     */
    repeated_test_pb3.prototype.repeatedInt64 = $util.emptyArray;

    /**
     * Creates a new repeated_test_pb3 instance using the specified properties.
     * @function create
     * @memberof repeated_test_pb3
     * @static
     * @param {Irepeated_test_pb3=} [properties] Properties to set
     * @returns {repeated_test_pb3} repeated_test_pb3 instance
     */
    repeated_test_pb3.create = function create(properties) {
        return new repeated_test_pb3(properties);
    };

    /**
     * Encodes the specified repeated_test_pb3 message. Does not implicitly {@link repeated_test_pb3.verify|verify} messages.
     * @function encode
     * @memberof repeated_test_pb3
     * @static
     * @param {Irepeated_test_pb3} message repeated_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    repeated_test_pb3.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.repeatedString != null && message.repeatedString.length)
            for (let i = 0; i < message.repeatedString.length; ++i)
                writer.uint32(/* id 1, wireType 2 =*/10).string(message.repeatedString[i]);
        if (message.repeatedBytes != null && message.repeatedBytes.length)
            for (let i = 0; i < message.repeatedBytes.length; ++i)
                writer.uint32(/* id 2, wireType 2 =*/18).bytes(message.repeatedBytes[i]);
        if (message.repeatedEnum != null && message.repeatedEnum.length) {
            writer.uint32(/* id 3, wireType 2 =*/26).fork();
            for (let i = 0; i < message.repeatedEnum.length; ++i)
                writer.int32(message.repeatedEnum[i]);
            writer.ldelim();
        }
        if (message.repeatedMessage != null && message.repeatedMessage.length)
            for (let i = 0; i < message.repeatedMessage.length; ++i)
                $root.repeated_test_pb3_message.encode(message.repeatedMessage[i], writer.uint32(/* id 4, wireType 2 =*/34).fork()).ldelim();
        if (message.repeatedInt64 != null && message.repeatedInt64.length) {
            writer.uint32(/* id 5, wireType 2 =*/42).fork();
            for (let i = 0; i < message.repeatedInt64.length; ++i)
                writer.int64(message.repeatedInt64[i]);
            writer.ldelim();
        }
        return writer;
    };

    /**
     * Encodes the specified repeated_test_pb3 message, length delimited. Does not implicitly {@link repeated_test_pb3.verify|verify} messages.
     * @function encodeDelimited
     * @memberof repeated_test_pb3
     * @static
     * @param {Irepeated_test_pb3} message repeated_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    repeated_test_pb3.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a repeated_test_pb3 message from the specified reader or buffer.
     * @function decode
     * @memberof repeated_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {repeated_test_pb3} repeated_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    repeated_test_pb3.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.repeated_test_pb3();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    if (!(message.repeatedString && message.repeatedString.length))
                        message.repeatedString = [];
                    message.repeatedString.push(reader.string());
                    break;
                }
            case 2: {
                    if (!(message.repeatedBytes && message.repeatedBytes.length))
                        message.repeatedBytes = [];
                    message.repeatedBytes.push(reader.bytes());
                    break;
                }
            case 3: {
                    if (!(message.repeatedEnum && message.repeatedEnum.length))
                        message.repeatedEnum = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedEnum.push(reader.int32());
                    } else
                        message.repeatedEnum.push(reader.int32());
                    break;
                }
            case 4: {
                    if (!(message.repeatedMessage && message.repeatedMessage.length))
                        message.repeatedMessage = [];
                    message.repeatedMessage.push($root.repeated_test_pb3_message.decode(reader, reader.uint32()));
                    break;
                }
            case 5: {
                    if (!(message.repeatedInt64 && message.repeatedInt64.length))
                        message.repeatedInt64 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedInt64.push(reader.int64());
                    } else
                        message.repeatedInt64.push(reader.int64());
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes a repeated_test_pb3 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof repeated_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {repeated_test_pb3} repeated_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    repeated_test_pb3.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a repeated_test_pb3 message.
     * @function verify
     * @memberof repeated_test_pb3
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    repeated_test_pb3.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.repeatedString != null && message.hasOwnProperty("repeatedString")) {
            if (!Array.isArray(message.repeatedString))
                return "repeatedString: array expected";
            for (let i = 0; i < message.repeatedString.length; ++i)
                if (!$util.isString(message.repeatedString[i]))
                    return "repeatedString: string[] expected";
        }
        if (message.repeatedBytes != null && message.hasOwnProperty("repeatedBytes")) {
            if (!Array.isArray(message.repeatedBytes))
                return "repeatedBytes: array expected";
            for (let i = 0; i < message.repeatedBytes.length; ++i)
                if (!(message.repeatedBytes[i] && typeof message.repeatedBytes[i].length === "number" || $util.isString(message.repeatedBytes[i])))
                    return "repeatedBytes: buffer[] expected";
        }
        if (message.repeatedEnum != null && message.hasOwnProperty("repeatedEnum")) {
            if (!Array.isArray(message.repeatedEnum))
                return "repeatedEnum: array expected";
            for (let i = 0; i < message.repeatedEnum.length; ++i)
                switch (message.repeatedEnum[i]) {
                default:
                    return "repeatedEnum: enum value[] expected";
                case 0:
                case 1:
                case 2:
                    break;
                }
        }
        if (message.repeatedMessage != null && message.hasOwnProperty("repeatedMessage")) {
            if (!Array.isArray(message.repeatedMessage))
                return "repeatedMessage: array expected";
            for (let i = 0; i < message.repeatedMessage.length; ++i) {
                let error = $root.repeated_test_pb3_message.verify(message.repeatedMessage[i]);
                if (error)
                    return "repeatedMessage." + error;
            }
        }
        if (message.repeatedInt64 != null && message.hasOwnProperty("repeatedInt64")) {
            if (!Array.isArray(message.repeatedInt64))
                return "repeatedInt64: array expected";
            for (let i = 0; i < message.repeatedInt64.length; ++i)
                if (!$util.isInteger(message.repeatedInt64[i]) && !(message.repeatedInt64[i] && $util.isInteger(message.repeatedInt64[i].low) && $util.isInteger(message.repeatedInt64[i].high)))
                    return "repeatedInt64: integer|Long[] expected";
        }
        return null;
    };

    /**
     * Creates a repeated_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof repeated_test_pb3
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {repeated_test_pb3} repeated_test_pb3
     */
    repeated_test_pb3.fromObject = function fromObject(object) {
        if (object instanceof $root.repeated_test_pb3)
            return object;
        let message = new $root.repeated_test_pb3();
        if (object.repeatedString) {
            if (!Array.isArray(object.repeatedString))
                throw TypeError(".repeated_test_pb3.repeatedString: array expected");
            message.repeatedString = [];
            for (let i = 0; i < object.repeatedString.length; ++i)
                message.repeatedString[i] = String(object.repeatedString[i]);
        }
        if (object.repeatedBytes) {
            if (!Array.isArray(object.repeatedBytes))
                throw TypeError(".repeated_test_pb3.repeatedBytes: array expected");
            message.repeatedBytes = [];
            for (let i = 0; i < object.repeatedBytes.length; ++i)
                if (typeof object.repeatedBytes[i] === "string")
                    $util.base64.decode(object.repeatedBytes[i], message.repeatedBytes[i] = $util.newBuffer($util.base64.length(object.repeatedBytes[i])), 0);
                else if (object.repeatedBytes[i].length >= 0)
                    message.repeatedBytes[i] = object.repeatedBytes[i];
        }
        if (object.repeatedEnum) {
            if (!Array.isArray(object.repeatedEnum))
                throw TypeError(".repeated_test_pb3.repeatedEnum: array expected");
            message.repeatedEnum = [];
            for (let i = 0; i < object.repeatedEnum.length; ++i)
                switch (object.repeatedEnum[i]) {
                default:
                    if (typeof object.repeatedEnum[i] === "number") {
                        message.repeatedEnum[i] = object.repeatedEnum[i];
                        break;
                    }
                case "REPEATED_TEST_PB3_UNKNOWN":
                case 0:
                    message.repeatedEnum[i] = 0;
                    break;
                case "REPEATED_TEST_PB3_ACTIVE":
                case 1:
                    message.repeatedEnum[i] = 1;
                    break;
                case "REPEATED_TEST_PB3_INACTIVE":
                case 2:
                    message.repeatedEnum[i] = 2;
                    break;
                }
        }
        if (object.repeatedMessage) {
            if (!Array.isArray(object.repeatedMessage))
                throw TypeError(".repeated_test_pb3.repeatedMessage: array expected");
            message.repeatedMessage = [];
            for (let i = 0; i < object.repeatedMessage.length; ++i) {
                if (typeof object.repeatedMessage[i] !== "object")
                    throw TypeError(".repeated_test_pb3.repeatedMessage: object expected");
                message.repeatedMessage[i] = $root.repeated_test_pb3_message.fromObject(object.repeatedMessage[i]);
            }
        }
        if (object.repeatedInt64) {
            if (!Array.isArray(object.repeatedInt64))
                throw TypeError(".repeated_test_pb3.repeatedInt64: array expected");
            message.repeatedInt64 = [];
            for (let i = 0; i < object.repeatedInt64.length; ++i)
                if ($util.Long)
                    (message.repeatedInt64[i] = $util.Long.fromValue(object.repeatedInt64[i])).unsigned = false;
                else if (typeof object.repeatedInt64[i] === "string")
                    message.repeatedInt64[i] = parseInt(object.repeatedInt64[i], 10);
                else if (typeof object.repeatedInt64[i] === "number")
                    message.repeatedInt64[i] = object.repeatedInt64[i];
                else if (typeof object.repeatedInt64[i] === "object")
                    message.repeatedInt64[i] = new $util.LongBits(object.repeatedInt64[i].low >>> 0, object.repeatedInt64[i].high >>> 0).toNumber();
        }
        return message;
    };

    /**
     * Creates a plain object from a repeated_test_pb3 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof repeated_test_pb3
     * @static
     * @param {repeated_test_pb3} message repeated_test_pb3
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    repeated_test_pb3.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.arrays || options.defaults) {
            object.repeatedString = [];
            object.repeatedBytes = [];
            object.repeatedEnum = [];
            object.repeatedMessage = [];
            object.repeatedInt64 = [];
        }
        if (message.repeatedString && message.repeatedString.length) {
            object.repeatedString = [];
            for (let j = 0; j < message.repeatedString.length; ++j)
                object.repeatedString[j] = message.repeatedString[j];
        }
        if (message.repeatedBytes && message.repeatedBytes.length) {
            object.repeatedBytes = [];
            for (let j = 0; j < message.repeatedBytes.length; ++j)
                object.repeatedBytes[j] = options.bytes === String ? $util.base64.encode(message.repeatedBytes[j], 0, message.repeatedBytes[j].length) : options.bytes === Array ? Array.prototype.slice.call(message.repeatedBytes[j]) : message.repeatedBytes[j];
        }
        if (message.repeatedEnum && message.repeatedEnum.length) {
            object.repeatedEnum = [];
            for (let j = 0; j < message.repeatedEnum.length; ++j)
                object.repeatedEnum[j] = options.enums === String ? $root.repeated_test_pb3_enum[message.repeatedEnum[j]] === undefined ? message.repeatedEnum[j] : $root.repeated_test_pb3_enum[message.repeatedEnum[j]] : message.repeatedEnum[j];
        }
        if (message.repeatedMessage && message.repeatedMessage.length) {
            object.repeatedMessage = [];
            for (let j = 0; j < message.repeatedMessage.length; ++j)
                object.repeatedMessage[j] = $root.repeated_test_pb3_message.toObject(message.repeatedMessage[j], options);
        }
        if (message.repeatedInt64 && message.repeatedInt64.length) {
            object.repeatedInt64 = [];
            for (let j = 0; j < message.repeatedInt64.length; ++j)
                if (typeof message.repeatedInt64[j] === "number")
                    object.repeatedInt64[j] = options.longs === String ? String(message.repeatedInt64[j]) : message.repeatedInt64[j];
                else
                    object.repeatedInt64[j] = options.longs === String ? $util.Long.prototype.toString.call(message.repeatedInt64[j]) : options.longs === Number ? new $util.LongBits(message.repeatedInt64[j].low >>> 0, message.repeatedInt64[j].high >>> 0).toNumber() : message.repeatedInt64[j];
        }
        return object;
    };

    /**
     * Converts this repeated_test_pb3 to JSON.
     * @function toJSON
     * @memberof repeated_test_pb3
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    repeated_test_pb3.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for repeated_test_pb3
     * @function getTypeUrl
     * @memberof repeated_test_pb3
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    repeated_test_pb3.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/repeated_test_pb3";
    };

    return repeated_test_pb3;
})();

/**
 * required_test_pb2_enum enum.
 * @exports required_test_pb2_enum
 * @enum {number}
 * @property {number} REQUIRED_TEST_PB2_UNKNOWN=0 REQUIRED_TEST_PB2_UNKNOWN value
 * @property {number} REQUIRED_TEST_PB2_ACTIVE=1 REQUIRED_TEST_PB2_ACTIVE value
 * @property {number} REQUIRED_TEST_PB2_INACTIVE=2 REQUIRED_TEST_PB2_INACTIVE value
 */
export const required_test_pb2_enum = $root.required_test_pb2_enum = (() => {
    const valuesById = {}, values = Object.create(valuesById);
    values[valuesById[0] = "REQUIRED_TEST_PB2_UNKNOWN"] = 0;
    values[valuesById[1] = "REQUIRED_TEST_PB2_ACTIVE"] = 1;
    values[valuesById[2] = "REQUIRED_TEST_PB2_INACTIVE"] = 2;
    return values;
})();

export const required_test_pb2_message = $root.required_test_pb2_message = (() => {

    /**
     * Properties of a required_test_pb2_message.
     * @exports Irequired_test_pb2_message
     * @interface Irequired_test_pb2_message
     * @property {string} content required_test_pb2_message content
     */

    /**
     * Constructs a new required_test_pb2_message.
     * @exports required_test_pb2_message
     * @classdesc Represents a required_test_pb2_message.
     * @implements Irequired_test_pb2_message
     * @constructor
     * @param {Irequired_test_pb2_message=} [properties] Properties to set
     */
    function required_test_pb2_message(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * required_test_pb2_message content.
     * @member {string} content
     * @memberof required_test_pb2_message
     * @instance
     */
    required_test_pb2_message.prototype.content = "";

    /**
     * Creates a new required_test_pb2_message instance using the specified properties.
     * @function create
     * @memberof required_test_pb2_message
     * @static
     * @param {Irequired_test_pb2_message=} [properties] Properties to set
     * @returns {required_test_pb2_message} required_test_pb2_message instance
     */
    required_test_pb2_message.create = function create(properties) {
        return new required_test_pb2_message(properties);
    };

    /**
     * Encodes the specified required_test_pb2_message message. Does not implicitly {@link required_test_pb2_message.verify|verify} messages.
     * @function encode
     * @memberof required_test_pb2_message
     * @static
     * @param {Irequired_test_pb2_message} message required_test_pb2_message message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    required_test_pb2_message.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        writer.uint32(/* id 1, wireType 2 =*/10).string(message.content);
        return writer;
    };

    /**
     * Encodes the specified required_test_pb2_message message, length delimited. Does not implicitly {@link required_test_pb2_message.verify|verify} messages.
     * @function encodeDelimited
     * @memberof required_test_pb2_message
     * @static
     * @param {Irequired_test_pb2_message} message required_test_pb2_message message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    required_test_pb2_message.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a required_test_pb2_message message from the specified reader or buffer.
     * @function decode
     * @memberof required_test_pb2_message
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {required_test_pb2_message} required_test_pb2_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    required_test_pb2_message.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.required_test_pb2_message();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.content = reader.string();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        if (!message.hasOwnProperty("content"))
            throw $util.ProtocolError("missing required 'content'", { instance: message });
        return message;
    };

    /**
     * Decodes a required_test_pb2_message message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof required_test_pb2_message
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {required_test_pb2_message} required_test_pb2_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    required_test_pb2_message.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a required_test_pb2_message message.
     * @function verify
     * @memberof required_test_pb2_message
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    required_test_pb2_message.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (!$util.isString(message.content))
            return "content: string expected";
        return null;
    };

    /**
     * Creates a required_test_pb2_message message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof required_test_pb2_message
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {required_test_pb2_message} required_test_pb2_message
     */
    required_test_pb2_message.fromObject = function fromObject(object) {
        if (object instanceof $root.required_test_pb2_message)
            return object;
        let message = new $root.required_test_pb2_message();
        if (object.content != null)
            message.content = String(object.content);
        return message;
    };

    /**
     * Creates a plain object from a required_test_pb2_message message. Also converts values to other types if specified.
     * @function toObject
     * @memberof required_test_pb2_message
     * @static
     * @param {required_test_pb2_message} message required_test_pb2_message
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    required_test_pb2_message.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults)
            object.content = "";
        if (message.content != null && message.hasOwnProperty("content"))
            object.content = message.content;
        return object;
    };

    /**
     * Converts this required_test_pb2_message to JSON.
     * @function toJSON
     * @memberof required_test_pb2_message
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    required_test_pb2_message.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for required_test_pb2_message
     * @function getTypeUrl
     * @memberof required_test_pb2_message
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    required_test_pb2_message.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/required_test_pb2_message";
    };

    return required_test_pb2_message;
})();

export const required_test_pb2 = $root.required_test_pb2 = (() => {

    /**
     * Properties of a required_test_pb2.
     * @exports Irequired_test_pb2
     * @interface Irequired_test_pb2
     * @property {string} requiredStringNoDefault required_test_pb2 requiredStringNoDefault
     * @property {string} requiredStringHasDefault required_test_pb2 requiredStringHasDefault
     * @property {Uint8Array} requiredBytesNoDefault required_test_pb2 requiredBytesNoDefault
     * @property {Uint8Array} requiredBytesHasDefault required_test_pb2 requiredBytesHasDefault
     * @property {required_test_pb2_enum} requiredEnumNoDefault required_test_pb2 requiredEnumNoDefault
     * @property {required_test_pb2_enum} requiredEnumHasDefault required_test_pb2 requiredEnumHasDefault
     * @property {Irequired_test_pb2_message} requiredMessage required_test_pb2 requiredMessage
     * @property {number|Long} requiredInt64NoDefault required_test_pb2 requiredInt64NoDefault
     * @property {number|Long} requiredInt64HasDefault required_test_pb2 requiredInt64HasDefault
     */

    /**
     * Constructs a new required_test_pb2.
     * @exports required_test_pb2
     * @classdesc Represents a required_test_pb2.
     * @implements Irequired_test_pb2
     * @constructor
     * @param {Irequired_test_pb2=} [properties] Properties to set
     */
    function required_test_pb2(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * required_test_pb2 requiredStringNoDefault.
     * @member {string} requiredStringNoDefault
     * @memberof required_test_pb2
     * @instance
     */
    required_test_pb2.prototype.requiredStringNoDefault = "";

    /**
     * required_test_pb2 requiredStringHasDefault.
     * @member {string} requiredStringHasDefault
     * @memberof required_test_pb2
     * @instance
     */
    required_test_pb2.prototype.requiredStringHasDefault = "default_string";

    /**
     * required_test_pb2 requiredBytesNoDefault.
     * @member {Uint8Array} requiredBytesNoDefault
     * @memberof required_test_pb2
     * @instance
     */
    required_test_pb2.prototype.requiredBytesNoDefault = $util.newBuffer([]);

    /**
     * required_test_pb2 requiredBytesHasDefault.
     * @member {Uint8Array} requiredBytesHasDefault
     * @memberof required_test_pb2
     * @instance
     */
    required_test_pb2.prototype.requiredBytesHasDefault = $util.newBuffer([100,101,102,97,117,108,116,95,115,116,114,105,110,103]);

    /**
     * required_test_pb2 requiredEnumNoDefault.
     * @member {required_test_pb2_enum} requiredEnumNoDefault
     * @memberof required_test_pb2
     * @instance
     */
    required_test_pb2.prototype.requiredEnumNoDefault = 0;

    /**
     * required_test_pb2 requiredEnumHasDefault.
     * @member {required_test_pb2_enum} requiredEnumHasDefault
     * @memberof required_test_pb2
     * @instance
     */
    required_test_pb2.prototype.requiredEnumHasDefault = 1;

    /**
     * required_test_pb2 requiredMessage.
     * @member {Irequired_test_pb2_message} requiredMessage
     * @memberof required_test_pb2
     * @instance
     */
    required_test_pb2.prototype.requiredMessage = null;

    /**
     * required_test_pb2 requiredInt64NoDefault.
     * @member {number|Long} requiredInt64NoDefault
     * @memberof required_test_pb2
     * @instance
     */
    required_test_pb2.prototype.requiredInt64NoDefault = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * required_test_pb2 requiredInt64HasDefault.
     * @member {number|Long} requiredInt64HasDefault
     * @memberof required_test_pb2
     * @instance
     */
    required_test_pb2.prototype.requiredInt64HasDefault = $util.Long ? $util.Long.fromBits(-1,2147483647,false) : 9223372036854776000;

    /**
     * Creates a new required_test_pb2 instance using the specified properties.
     * @function create
     * @memberof required_test_pb2
     * @static
     * @param {Irequired_test_pb2=} [properties] Properties to set
     * @returns {required_test_pb2} required_test_pb2 instance
     */
    required_test_pb2.create = function create(properties) {
        return new required_test_pb2(properties);
    };

    /**
     * Encodes the specified required_test_pb2 message. Does not implicitly {@link required_test_pb2.verify|verify} messages.
     * @function encode
     * @memberof required_test_pb2
     * @static
     * @param {Irequired_test_pb2} message required_test_pb2 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    required_test_pb2.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        writer.uint32(/* id 1, wireType 2 =*/10).string(message.requiredStringNoDefault);
        writer.uint32(/* id 2, wireType 2 =*/18).string(message.requiredStringHasDefault);
        writer.uint32(/* id 3, wireType 2 =*/26).bytes(message.requiredBytesNoDefault);
        writer.uint32(/* id 4, wireType 2 =*/34).bytes(message.requiredBytesHasDefault);
        writer.uint32(/* id 5, wireType 0 =*/40).int32(message.requiredEnumNoDefault);
        writer.uint32(/* id 6, wireType 0 =*/48).int32(message.requiredEnumHasDefault);
        $root.required_test_pb2_message.encode(message.requiredMessage, writer.uint32(/* id 7, wireType 2 =*/58).fork()).ldelim();
        writer.uint32(/* id 8, wireType 0 =*/64).int64(message.requiredInt64NoDefault);
        writer.uint32(/* id 9, wireType 0 =*/72).int64(message.requiredInt64HasDefault);
        return writer;
    };

    /**
     * Encodes the specified required_test_pb2 message, length delimited. Does not implicitly {@link required_test_pb2.verify|verify} messages.
     * @function encodeDelimited
     * @memberof required_test_pb2
     * @static
     * @param {Irequired_test_pb2} message required_test_pb2 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    required_test_pb2.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a required_test_pb2 message from the specified reader or buffer.
     * @function decode
     * @memberof required_test_pb2
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {required_test_pb2} required_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    required_test_pb2.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.required_test_pb2();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.requiredStringNoDefault = reader.string();
                    break;
                }
            case 2: {
                    message.requiredStringHasDefault = reader.string();
                    break;
                }
            case 3: {
                    message.requiredBytesNoDefault = reader.bytes();
                    break;
                }
            case 4: {
                    message.requiredBytesHasDefault = reader.bytes();
                    break;
                }
            case 5: {
                    message.requiredEnumNoDefault = reader.int32();
                    break;
                }
            case 6: {
                    message.requiredEnumHasDefault = reader.int32();
                    break;
                }
            case 7: {
                    message.requiredMessage = $root.required_test_pb2_message.decode(reader, reader.uint32());
                    break;
                }
            case 8: {
                    message.requiredInt64NoDefault = reader.int64();
                    break;
                }
            case 9: {
                    message.requiredInt64HasDefault = reader.int64();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        if (!message.hasOwnProperty("requiredStringNoDefault"))
            throw $util.ProtocolError("missing required 'requiredStringNoDefault'", { instance: message });
        if (!message.hasOwnProperty("requiredStringHasDefault"))
            throw $util.ProtocolError("missing required 'requiredStringHasDefault'", { instance: message });
        if (!message.hasOwnProperty("requiredBytesNoDefault"))
            throw $util.ProtocolError("missing required 'requiredBytesNoDefault'", { instance: message });
        if (!message.hasOwnProperty("requiredBytesHasDefault"))
            throw $util.ProtocolError("missing required 'requiredBytesHasDefault'", { instance: message });
        if (!message.hasOwnProperty("requiredEnumNoDefault"))
            throw $util.ProtocolError("missing required 'requiredEnumNoDefault'", { instance: message });
        if (!message.hasOwnProperty("requiredEnumHasDefault"))
            throw $util.ProtocolError("missing required 'requiredEnumHasDefault'", { instance: message });
        if (!message.hasOwnProperty("requiredMessage"))
            throw $util.ProtocolError("missing required 'requiredMessage'", { instance: message });
        if (!message.hasOwnProperty("requiredInt64NoDefault"))
            throw $util.ProtocolError("missing required 'requiredInt64NoDefault'", { instance: message });
        if (!message.hasOwnProperty("requiredInt64HasDefault"))
            throw $util.ProtocolError("missing required 'requiredInt64HasDefault'", { instance: message });
        return message;
    };

    /**
     * Decodes a required_test_pb2 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof required_test_pb2
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {required_test_pb2} required_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    required_test_pb2.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a required_test_pb2 message.
     * @function verify
     * @memberof required_test_pb2
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    required_test_pb2.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (!$util.isString(message.requiredStringNoDefault))
            return "requiredStringNoDefault: string expected";
        if (!$util.isString(message.requiredStringHasDefault))
            return "requiredStringHasDefault: string expected";
        if (!(message.requiredBytesNoDefault && typeof message.requiredBytesNoDefault.length === "number" || $util.isString(message.requiredBytesNoDefault)))
            return "requiredBytesNoDefault: buffer expected";
        if (!(message.requiredBytesHasDefault && typeof message.requiredBytesHasDefault.length === "number" || $util.isString(message.requiredBytesHasDefault)))
            return "requiredBytesHasDefault: buffer expected";
        switch (message.requiredEnumNoDefault) {
        default:
            return "requiredEnumNoDefault: enum value expected";
        case 0:
        case 1:
        case 2:
            break;
        }
        switch (message.requiredEnumHasDefault) {
        default:
            return "requiredEnumHasDefault: enum value expected";
        case 0:
        case 1:
        case 2:
            break;
        }
        {
            let error = $root.required_test_pb2_message.verify(message.requiredMessage);
            if (error)
                return "requiredMessage." + error;
        }
        if (!$util.isInteger(message.requiredInt64NoDefault) && !(message.requiredInt64NoDefault && $util.isInteger(message.requiredInt64NoDefault.low) && $util.isInteger(message.requiredInt64NoDefault.high)))
            return "requiredInt64NoDefault: integer|Long expected";
        if (!$util.isInteger(message.requiredInt64HasDefault) && !(message.requiredInt64HasDefault && $util.isInteger(message.requiredInt64HasDefault.low) && $util.isInteger(message.requiredInt64HasDefault.high)))
            return "requiredInt64HasDefault: integer|Long expected";
        return null;
    };

    /**
     * Creates a required_test_pb2 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof required_test_pb2
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {required_test_pb2} required_test_pb2
     */
    required_test_pb2.fromObject = function fromObject(object) {
        if (object instanceof $root.required_test_pb2)
            return object;
        let message = new $root.required_test_pb2();
        if (object.requiredStringNoDefault != null)
            message.requiredStringNoDefault = String(object.requiredStringNoDefault);
        if (object.requiredStringHasDefault != null)
            message.requiredStringHasDefault = String(object.requiredStringHasDefault);
        if (object.requiredBytesNoDefault != null)
            if (typeof object.requiredBytesNoDefault === "string")
                $util.base64.decode(object.requiredBytesNoDefault, message.requiredBytesNoDefault = $util.newBuffer($util.base64.length(object.requiredBytesNoDefault)), 0);
            else if (object.requiredBytesNoDefault.length >= 0)
                message.requiredBytesNoDefault = object.requiredBytesNoDefault;
        if (object.requiredBytesHasDefault != null)
            if (typeof object.requiredBytesHasDefault === "string")
                $util.base64.decode(object.requiredBytesHasDefault, message.requiredBytesHasDefault = $util.newBuffer($util.base64.length(object.requiredBytesHasDefault)), 0);
            else if (object.requiredBytesHasDefault.length >= 0)
                message.requiredBytesHasDefault = object.requiredBytesHasDefault;
        switch (object.requiredEnumNoDefault) {
        default:
            if (typeof object.requiredEnumNoDefault === "number") {
                message.requiredEnumNoDefault = object.requiredEnumNoDefault;
                break;
            }
            break;
        case "REQUIRED_TEST_PB2_UNKNOWN":
        case 0:
            message.requiredEnumNoDefault = 0;
            break;
        case "REQUIRED_TEST_PB2_ACTIVE":
        case 1:
            message.requiredEnumNoDefault = 1;
            break;
        case "REQUIRED_TEST_PB2_INACTIVE":
        case 2:
            message.requiredEnumNoDefault = 2;
            break;
        }
        switch (object.requiredEnumHasDefault) {
        case "REQUIRED_TEST_PB2_UNKNOWN":
        case 0:
            message.requiredEnumHasDefault = 0;
            break;
        default:
            if (typeof object.requiredEnumHasDefault === "number") {
                message.requiredEnumHasDefault = object.requiredEnumHasDefault;
                break;
            }
            break;
        case "REQUIRED_TEST_PB2_ACTIVE":
        case 1:
            message.requiredEnumHasDefault = 1;
            break;
        case "REQUIRED_TEST_PB2_INACTIVE":
        case 2:
            message.requiredEnumHasDefault = 2;
            break;
        }
        if (object.requiredMessage != null) {
            if (typeof object.requiredMessage !== "object")
                throw TypeError(".required_test_pb2.requiredMessage: object expected");
            message.requiredMessage = $root.required_test_pb2_message.fromObject(object.requiredMessage);
        }
        if (object.requiredInt64NoDefault != null)
            if ($util.Long)
                (message.requiredInt64NoDefault = $util.Long.fromValue(object.requiredInt64NoDefault)).unsigned = false;
            else if (typeof object.requiredInt64NoDefault === "string")
                message.requiredInt64NoDefault = parseInt(object.requiredInt64NoDefault, 10);
            else if (typeof object.requiredInt64NoDefault === "number")
                message.requiredInt64NoDefault = object.requiredInt64NoDefault;
            else if (typeof object.requiredInt64NoDefault === "object")
                message.requiredInt64NoDefault = new $util.LongBits(object.requiredInt64NoDefault.low >>> 0, object.requiredInt64NoDefault.high >>> 0).toNumber();
        if (object.requiredInt64HasDefault != null)
            if ($util.Long)
                (message.requiredInt64HasDefault = $util.Long.fromValue(object.requiredInt64HasDefault)).unsigned = false;
            else if (typeof object.requiredInt64HasDefault === "string")
                message.requiredInt64HasDefault = parseInt(object.requiredInt64HasDefault, 10);
            else if (typeof object.requiredInt64HasDefault === "number")
                message.requiredInt64HasDefault = object.requiredInt64HasDefault;
            else if (typeof object.requiredInt64HasDefault === "object")
                message.requiredInt64HasDefault = new $util.LongBits(object.requiredInt64HasDefault.low >>> 0, object.requiredInt64HasDefault.high >>> 0).toNumber();
        return message;
    };

    /**
     * Creates a plain object from a required_test_pb2 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof required_test_pb2
     * @static
     * @param {required_test_pb2} message required_test_pb2
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    required_test_pb2.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults) {
            object.requiredStringNoDefault = "";
            object.requiredStringHasDefault = "default_string";
            if (options.bytes === String)
                object.requiredBytesNoDefault = "";
            else {
                object.requiredBytesNoDefault = [];
                if (options.bytes !== Array)
                    object.requiredBytesNoDefault = $util.newBuffer(object.requiredBytesNoDefault);
            }
            if (options.bytes === String)
                object.requiredBytesHasDefault = "default_string";
            else {
                object.requiredBytesHasDefault = [
                    100,
                    101,
                    102,
                    97,
                    117,
                    108,
                    116,
                    95,
                    115,
                    116,
                    114,
                    105,
                    110,
                    103
                ];
                if (options.bytes !== Array)
                    object.requiredBytesHasDefault = $util.newBuffer(object.requiredBytesHasDefault);
            }
            object.requiredEnumNoDefault = options.enums === String ? "REQUIRED_TEST_PB2_UNKNOWN" : 0;
            object.requiredEnumHasDefault = options.enums === String ? "REQUIRED_TEST_PB2_ACTIVE" : 1;
            object.requiredMessage = null;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.requiredInt64NoDefault = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.requiredInt64NoDefault = options.longs === String ? "0" : 0;
            if ($util.Long) {
                let long = new $util.Long(-1, 2147483647, false);
                object.requiredInt64HasDefault = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.requiredInt64HasDefault = options.longs === String ? "9223372036854775807" : 9223372036854776000;
        }
        if (message.requiredStringNoDefault != null && message.hasOwnProperty("requiredStringNoDefault"))
            object.requiredStringNoDefault = message.requiredStringNoDefault;
        if (message.requiredStringHasDefault != null && message.hasOwnProperty("requiredStringHasDefault"))
            object.requiredStringHasDefault = message.requiredStringHasDefault;
        if (message.requiredBytesNoDefault != null && message.hasOwnProperty("requiredBytesNoDefault"))
            object.requiredBytesNoDefault = options.bytes === String ? $util.base64.encode(message.requiredBytesNoDefault, 0, message.requiredBytesNoDefault.length) : options.bytes === Array ? Array.prototype.slice.call(message.requiredBytesNoDefault) : message.requiredBytesNoDefault;
        if (message.requiredBytesHasDefault != null && message.hasOwnProperty("requiredBytesHasDefault"))
            object.requiredBytesHasDefault = options.bytes === String ? $util.base64.encode(message.requiredBytesHasDefault, 0, message.requiredBytesHasDefault.length) : options.bytes === Array ? Array.prototype.slice.call(message.requiredBytesHasDefault) : message.requiredBytesHasDefault;
        if (message.requiredEnumNoDefault != null && message.hasOwnProperty("requiredEnumNoDefault"))
            object.requiredEnumNoDefault = options.enums === String ? $root.required_test_pb2_enum[message.requiredEnumNoDefault] === undefined ? message.requiredEnumNoDefault : $root.required_test_pb2_enum[message.requiredEnumNoDefault] : message.requiredEnumNoDefault;
        if (message.requiredEnumHasDefault != null && message.hasOwnProperty("requiredEnumHasDefault"))
            object.requiredEnumHasDefault = options.enums === String ? $root.required_test_pb2_enum[message.requiredEnumHasDefault] === undefined ? message.requiredEnumHasDefault : $root.required_test_pb2_enum[message.requiredEnumHasDefault] : message.requiredEnumHasDefault;
        if (message.requiredMessage != null && message.hasOwnProperty("requiredMessage"))
            object.requiredMessage = $root.required_test_pb2_message.toObject(message.requiredMessage, options);
        if (message.requiredInt64NoDefault != null && message.hasOwnProperty("requiredInt64NoDefault"))
            if (typeof message.requiredInt64NoDefault === "number")
                object.requiredInt64NoDefault = options.longs === String ? String(message.requiredInt64NoDefault) : message.requiredInt64NoDefault;
            else
                object.requiredInt64NoDefault = options.longs === String ? $util.Long.prototype.toString.call(message.requiredInt64NoDefault) : options.longs === Number ? new $util.LongBits(message.requiredInt64NoDefault.low >>> 0, message.requiredInt64NoDefault.high >>> 0).toNumber() : message.requiredInt64NoDefault;
        if (message.requiredInt64HasDefault != null && message.hasOwnProperty("requiredInt64HasDefault"))
            if (typeof message.requiredInt64HasDefault === "number")
                object.requiredInt64HasDefault = options.longs === String ? String(message.requiredInt64HasDefault) : message.requiredInt64HasDefault;
            else
                object.requiredInt64HasDefault = options.longs === String ? $util.Long.prototype.toString.call(message.requiredInt64HasDefault) : options.longs === Number ? new $util.LongBits(message.requiredInt64HasDefault.low >>> 0, message.requiredInt64HasDefault.high >>> 0).toNumber() : message.requiredInt64HasDefault;
        return object;
    };

    /**
     * Converts this required_test_pb2 to JSON.
     * @function toJSON
     * @memberof required_test_pb2
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    required_test_pb2.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for required_test_pb2
     * @function getTypeUrl
     * @memberof required_test_pb2
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    required_test_pb2.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/required_test_pb2";
    };

    return required_test_pb2;
})();

export const simple_test_pb2 = $root.simple_test_pb2 = (() => {

    /**
     * Properties of a simple_test_pb2.
     * @exports Isimple_test_pb2
     * @interface Isimple_test_pb2
     * @property {number} singularInt32 simple_test_pb2 singularInt32
     * @property {number|null} [optionalInt32] simple_test_pb2 optionalInt32
     * @property {Array.<number>|null} [repeatedInt32] simple_test_pb2 repeatedInt32
     * @property {number|Long} singularInt64 simple_test_pb2 singularInt64
     * @property {number|Long|null} [optionalInt64] simple_test_pb2 optionalInt64
     * @property {Array.<number|Long>|null} [repeatedInt64] simple_test_pb2 repeatedInt64
     * @property {number} singularUint32 simple_test_pb2 singularUint32
     * @property {number|null} [optionalUint32] simple_test_pb2 optionalUint32
     * @property {Array.<number>|null} [repeatedUint32] simple_test_pb2 repeatedUint32
     * @property {number|Long} singularUint64 simple_test_pb2 singularUint64
     * @property {number|Long|null} [optionalUint64] simple_test_pb2 optionalUint64
     * @property {Array.<number|Long>|null} [repeatedUint64] simple_test_pb2 repeatedUint64
     * @property {number} singularSint32 simple_test_pb2 singularSint32
     * @property {number|null} [optionalSint32] simple_test_pb2 optionalSint32
     * @property {Array.<number>|null} [repeatedSint32] simple_test_pb2 repeatedSint32
     * @property {number|Long} singularSint64 simple_test_pb2 singularSint64
     * @property {number|Long|null} [optionalSint64] simple_test_pb2 optionalSint64
     * @property {Array.<number|Long>|null} [repeatedSint64] simple_test_pb2 repeatedSint64
     * @property {number} singularFixed32 simple_test_pb2 singularFixed32
     * @property {number|null} [optionalFixed32] simple_test_pb2 optionalFixed32
     * @property {Array.<number>|null} [repeatedFixed32] simple_test_pb2 repeatedFixed32
     * @property {number|Long} singularFixed64 simple_test_pb2 singularFixed64
     * @property {number|Long|null} [optionalFixed64] simple_test_pb2 optionalFixed64
     * @property {Array.<number|Long>|null} [repeatedFixed64] simple_test_pb2 repeatedFixed64
     * @property {number} singularSfixed32 simple_test_pb2 singularSfixed32
     * @property {number|null} [optionalSfixed32] simple_test_pb2 optionalSfixed32
     * @property {Array.<number>|null} [repeatedSfixed32] simple_test_pb2 repeatedSfixed32
     * @property {number|Long} singularSfixed64 simple_test_pb2 singularSfixed64
     * @property {number|Long|null} [optionalSfixed64] simple_test_pb2 optionalSfixed64
     * @property {Array.<number|Long>|null} [repeatedSfixed64] simple_test_pb2 repeatedSfixed64
     * @property {number} singularFloat simple_test_pb2 singularFloat
     * @property {number|null} [optionalFloat] simple_test_pb2 optionalFloat
     * @property {Array.<number>|null} [repeatedFloat] simple_test_pb2 repeatedFloat
     * @property {number} singularDouble simple_test_pb2 singularDouble
     * @property {number|null} [optionalDouble] simple_test_pb2 optionalDouble
     * @property {Array.<number>|null} [repeatedDouble] simple_test_pb2 repeatedDouble
     * @property {boolean} singularBool simple_test_pb2 singularBool
     * @property {boolean|null} [optionalBool] simple_test_pb2 optionalBool
     * @property {Array.<boolean>|null} [repeatedBool] simple_test_pb2 repeatedBool
     * @property {string} singularString simple_test_pb2 singularString
     * @property {string|null} [optionalString] simple_test_pb2 optionalString
     * @property {Array.<string>|null} [repeatedString] simple_test_pb2 repeatedString
     * @property {Uint8Array} singularBytes simple_test_pb2 singularBytes
     * @property {Uint8Array|null} [optionalBytes] simple_test_pb2 optionalBytes
     * @property {Array.<Uint8Array>|null} [repeatedBytes] simple_test_pb2 repeatedBytes
     */

    /**
     * Constructs a new simple_test_pb2.
     * @exports simple_test_pb2
     * @classdesc Represents a simple_test_pb2.
     * @implements Isimple_test_pb2
     * @constructor
     * @param {Isimple_test_pb2=} [properties] Properties to set
     */
    function simple_test_pb2(properties) {
        this.repeatedInt32 = [];
        this.repeatedInt64 = [];
        this.repeatedUint32 = [];
        this.repeatedUint64 = [];
        this.repeatedSint32 = [];
        this.repeatedSint64 = [];
        this.repeatedFixed32 = [];
        this.repeatedFixed64 = [];
        this.repeatedSfixed32 = [];
        this.repeatedSfixed64 = [];
        this.repeatedFloat = [];
        this.repeatedDouble = [];
        this.repeatedBool = [];
        this.repeatedString = [];
        this.repeatedBytes = [];
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * simple_test_pb2 singularInt32.
     * @member {number} singularInt32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularInt32 = 0;

    /**
     * simple_test_pb2 optionalInt32.
     * @member {number} optionalInt32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalInt32 = 0;

    /**
     * simple_test_pb2 repeatedInt32.
     * @member {Array.<number>} repeatedInt32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedInt32 = $util.emptyArray;

    /**
     * simple_test_pb2 singularInt64.
     * @member {number|Long} singularInt64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularInt64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * simple_test_pb2 optionalInt64.
     * @member {number|Long} optionalInt64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalInt64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * simple_test_pb2 repeatedInt64.
     * @member {Array.<number|Long>} repeatedInt64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedInt64 = $util.emptyArray;

    /**
     * simple_test_pb2 singularUint32.
     * @member {number} singularUint32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularUint32 = 0;

    /**
     * simple_test_pb2 optionalUint32.
     * @member {number} optionalUint32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalUint32 = 0;

    /**
     * simple_test_pb2 repeatedUint32.
     * @member {Array.<number>} repeatedUint32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedUint32 = $util.emptyArray;

    /**
     * simple_test_pb2 singularUint64.
     * @member {number|Long} singularUint64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularUint64 = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

    /**
     * simple_test_pb2 optionalUint64.
     * @member {number|Long} optionalUint64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalUint64 = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

    /**
     * simple_test_pb2 repeatedUint64.
     * @member {Array.<number|Long>} repeatedUint64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedUint64 = $util.emptyArray;

    /**
     * simple_test_pb2 singularSint32.
     * @member {number} singularSint32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularSint32 = 0;

    /**
     * simple_test_pb2 optionalSint32.
     * @member {number} optionalSint32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalSint32 = 0;

    /**
     * simple_test_pb2 repeatedSint32.
     * @member {Array.<number>} repeatedSint32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedSint32 = $util.emptyArray;

    /**
     * simple_test_pb2 singularSint64.
     * @member {number|Long} singularSint64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularSint64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * simple_test_pb2 optionalSint64.
     * @member {number|Long} optionalSint64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalSint64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * simple_test_pb2 repeatedSint64.
     * @member {Array.<number|Long>} repeatedSint64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedSint64 = $util.emptyArray;

    /**
     * simple_test_pb2 singularFixed32.
     * @member {number} singularFixed32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularFixed32 = 0;

    /**
     * simple_test_pb2 optionalFixed32.
     * @member {number} optionalFixed32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalFixed32 = 0;

    /**
     * simple_test_pb2 repeatedFixed32.
     * @member {Array.<number>} repeatedFixed32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedFixed32 = $util.emptyArray;

    /**
     * simple_test_pb2 singularFixed64.
     * @member {number|Long} singularFixed64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularFixed64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * simple_test_pb2 optionalFixed64.
     * @member {number|Long} optionalFixed64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalFixed64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * simple_test_pb2 repeatedFixed64.
     * @member {Array.<number|Long>} repeatedFixed64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedFixed64 = $util.emptyArray;

    /**
     * simple_test_pb2 singularSfixed32.
     * @member {number} singularSfixed32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularSfixed32 = 0;

    /**
     * simple_test_pb2 optionalSfixed32.
     * @member {number} optionalSfixed32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalSfixed32 = 0;

    /**
     * simple_test_pb2 repeatedSfixed32.
     * @member {Array.<number>} repeatedSfixed32
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedSfixed32 = $util.emptyArray;

    /**
     * simple_test_pb2 singularSfixed64.
     * @member {number|Long} singularSfixed64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularSfixed64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * simple_test_pb2 optionalSfixed64.
     * @member {number|Long} optionalSfixed64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalSfixed64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * simple_test_pb2 repeatedSfixed64.
     * @member {Array.<number|Long>} repeatedSfixed64
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedSfixed64 = $util.emptyArray;

    /**
     * simple_test_pb2 singularFloat.
     * @member {number} singularFloat
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularFloat = 0;

    /**
     * simple_test_pb2 optionalFloat.
     * @member {number} optionalFloat
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalFloat = 0;

    /**
     * simple_test_pb2 repeatedFloat.
     * @member {Array.<number>} repeatedFloat
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedFloat = $util.emptyArray;

    /**
     * simple_test_pb2 singularDouble.
     * @member {number} singularDouble
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularDouble = 0;

    /**
     * simple_test_pb2 optionalDouble.
     * @member {number} optionalDouble
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalDouble = 0;

    /**
     * simple_test_pb2 repeatedDouble.
     * @member {Array.<number>} repeatedDouble
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedDouble = $util.emptyArray;

    /**
     * simple_test_pb2 singularBool.
     * @member {boolean} singularBool
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularBool = false;

    /**
     * simple_test_pb2 optionalBool.
     * @member {boolean} optionalBool
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalBool = false;

    /**
     * simple_test_pb2 repeatedBool.
     * @member {Array.<boolean>} repeatedBool
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedBool = $util.emptyArray;

    /**
     * simple_test_pb2 singularString.
     * @member {string} singularString
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularString = "";

    /**
     * simple_test_pb2 optionalString.
     * @member {string} optionalString
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalString = "";

    /**
     * simple_test_pb2 repeatedString.
     * @member {Array.<string>} repeatedString
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedString = $util.emptyArray;

    /**
     * simple_test_pb2 singularBytes.
     * @member {Uint8Array} singularBytes
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.singularBytes = $util.newBuffer([]);

    /**
     * simple_test_pb2 optionalBytes.
     * @member {Uint8Array} optionalBytes
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.optionalBytes = $util.newBuffer([]);

    /**
     * simple_test_pb2 repeatedBytes.
     * @member {Array.<Uint8Array>} repeatedBytes
     * @memberof simple_test_pb2
     * @instance
     */
    simple_test_pb2.prototype.repeatedBytes = $util.emptyArray;

    /**
     * Creates a new simple_test_pb2 instance using the specified properties.
     * @function create
     * @memberof simple_test_pb2
     * @static
     * @param {Isimple_test_pb2=} [properties] Properties to set
     * @returns {simple_test_pb2} simple_test_pb2 instance
     */
    simple_test_pb2.create = function create(properties) {
        return new simple_test_pb2(properties);
    };

    /**
     * Encodes the specified simple_test_pb2 message. Does not implicitly {@link simple_test_pb2.verify|verify} messages.
     * @function encode
     * @memberof simple_test_pb2
     * @static
     * @param {Isimple_test_pb2} message simple_test_pb2 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    simple_test_pb2.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        writer.uint32(/* id 1, wireType 0 =*/8).int32(message.singularInt32);
        if (message.optionalInt32 != null && Object.hasOwnProperty.call(message, "optionalInt32"))
            writer.uint32(/* id 2, wireType 0 =*/16).int32(message.optionalInt32);
        if (message.repeatedInt32 != null && message.repeatedInt32.length)
            for (let i = 0; i < message.repeatedInt32.length; ++i)
                writer.uint32(/* id 3, wireType 0 =*/24).int32(message.repeatedInt32[i]);
        writer.uint32(/* id 4, wireType 0 =*/32).int64(message.singularInt64);
        if (message.optionalInt64 != null && Object.hasOwnProperty.call(message, "optionalInt64"))
            writer.uint32(/* id 5, wireType 0 =*/40).int64(message.optionalInt64);
        if (message.repeatedInt64 != null && message.repeatedInt64.length)
            for (let i = 0; i < message.repeatedInt64.length; ++i)
                writer.uint32(/* id 6, wireType 0 =*/48).int64(message.repeatedInt64[i]);
        writer.uint32(/* id 7, wireType 0 =*/56).uint32(message.singularUint32);
        if (message.optionalUint32 != null && Object.hasOwnProperty.call(message, "optionalUint32"))
            writer.uint32(/* id 8, wireType 0 =*/64).uint32(message.optionalUint32);
        if (message.repeatedUint32 != null && message.repeatedUint32.length)
            for (let i = 0; i < message.repeatedUint32.length; ++i)
                writer.uint32(/* id 9, wireType 0 =*/72).uint32(message.repeatedUint32[i]);
        writer.uint32(/* id 10, wireType 0 =*/80).uint64(message.singularUint64);
        if (message.optionalUint64 != null && Object.hasOwnProperty.call(message, "optionalUint64"))
            writer.uint32(/* id 11, wireType 0 =*/88).uint64(message.optionalUint64);
        if (message.repeatedUint64 != null && message.repeatedUint64.length)
            for (let i = 0; i < message.repeatedUint64.length; ++i)
                writer.uint32(/* id 12, wireType 0 =*/96).uint64(message.repeatedUint64[i]);
        writer.uint32(/* id 13, wireType 0 =*/104).sint32(message.singularSint32);
        if (message.optionalSint32 != null && Object.hasOwnProperty.call(message, "optionalSint32"))
            writer.uint32(/* id 14, wireType 0 =*/112).sint32(message.optionalSint32);
        if (message.repeatedSint32 != null && message.repeatedSint32.length)
            for (let i = 0; i < message.repeatedSint32.length; ++i)
                writer.uint32(/* id 15, wireType 0 =*/120).sint32(message.repeatedSint32[i]);
        writer.uint32(/* id 16, wireType 0 =*/128).sint64(message.singularSint64);
        if (message.optionalSint64 != null && Object.hasOwnProperty.call(message, "optionalSint64"))
            writer.uint32(/* id 17, wireType 0 =*/136).sint64(message.optionalSint64);
        if (message.repeatedSint64 != null && message.repeatedSint64.length)
            for (let i = 0; i < message.repeatedSint64.length; ++i)
                writer.uint32(/* id 18, wireType 0 =*/144).sint64(message.repeatedSint64[i]);
        writer.uint32(/* id 19, wireType 5 =*/157).fixed32(message.singularFixed32);
        if (message.optionalFixed32 != null && Object.hasOwnProperty.call(message, "optionalFixed32"))
            writer.uint32(/* id 20, wireType 5 =*/165).fixed32(message.optionalFixed32);
        if (message.repeatedFixed32 != null && message.repeatedFixed32.length)
            for (let i = 0; i < message.repeatedFixed32.length; ++i)
                writer.uint32(/* id 21, wireType 5 =*/173).fixed32(message.repeatedFixed32[i]);
        writer.uint32(/* id 22, wireType 1 =*/177).fixed64(message.singularFixed64);
        if (message.optionalFixed64 != null && Object.hasOwnProperty.call(message, "optionalFixed64"))
            writer.uint32(/* id 23, wireType 1 =*/185).fixed64(message.optionalFixed64);
        if (message.repeatedFixed64 != null && message.repeatedFixed64.length)
            for (let i = 0; i < message.repeatedFixed64.length; ++i)
                writer.uint32(/* id 24, wireType 1 =*/193).fixed64(message.repeatedFixed64[i]);
        writer.uint32(/* id 25, wireType 5 =*/205).sfixed32(message.singularSfixed32);
        if (message.optionalSfixed32 != null && Object.hasOwnProperty.call(message, "optionalSfixed32"))
            writer.uint32(/* id 26, wireType 5 =*/213).sfixed32(message.optionalSfixed32);
        if (message.repeatedSfixed32 != null && message.repeatedSfixed32.length)
            for (let i = 0; i < message.repeatedSfixed32.length; ++i)
                writer.uint32(/* id 27, wireType 5 =*/221).sfixed32(message.repeatedSfixed32[i]);
        writer.uint32(/* id 28, wireType 1 =*/225).sfixed64(message.singularSfixed64);
        if (message.optionalSfixed64 != null && Object.hasOwnProperty.call(message, "optionalSfixed64"))
            writer.uint32(/* id 29, wireType 1 =*/233).sfixed64(message.optionalSfixed64);
        if (message.repeatedSfixed64 != null && message.repeatedSfixed64.length)
            for (let i = 0; i < message.repeatedSfixed64.length; ++i)
                writer.uint32(/* id 30, wireType 1 =*/241).sfixed64(message.repeatedSfixed64[i]);
        writer.uint32(/* id 31, wireType 5 =*/253).float(message.singularFloat);
        if (message.optionalFloat != null && Object.hasOwnProperty.call(message, "optionalFloat"))
            writer.uint32(/* id 32, wireType 5 =*/261).float(message.optionalFloat);
        if (message.repeatedFloat != null && message.repeatedFloat.length)
            for (let i = 0; i < message.repeatedFloat.length; ++i)
                writer.uint32(/* id 33, wireType 5 =*/269).float(message.repeatedFloat[i]);
        writer.uint32(/* id 34, wireType 1 =*/273).double(message.singularDouble);
        if (message.optionalDouble != null && Object.hasOwnProperty.call(message, "optionalDouble"))
            writer.uint32(/* id 35, wireType 1 =*/281).double(message.optionalDouble);
        if (message.repeatedDouble != null && message.repeatedDouble.length)
            for (let i = 0; i < message.repeatedDouble.length; ++i)
                writer.uint32(/* id 36, wireType 1 =*/289).double(message.repeatedDouble[i]);
        writer.uint32(/* id 37, wireType 0 =*/296).bool(message.singularBool);
        if (message.optionalBool != null && Object.hasOwnProperty.call(message, "optionalBool"))
            writer.uint32(/* id 38, wireType 0 =*/304).bool(message.optionalBool);
        if (message.repeatedBool != null && message.repeatedBool.length)
            for (let i = 0; i < message.repeatedBool.length; ++i)
                writer.uint32(/* id 39, wireType 0 =*/312).bool(message.repeatedBool[i]);
        writer.uint32(/* id 40, wireType 2 =*/322).string(message.singularString);
        if (message.optionalString != null && Object.hasOwnProperty.call(message, "optionalString"))
            writer.uint32(/* id 41, wireType 2 =*/330).string(message.optionalString);
        if (message.repeatedString != null && message.repeatedString.length)
            for (let i = 0; i < message.repeatedString.length; ++i)
                writer.uint32(/* id 42, wireType 2 =*/338).string(message.repeatedString[i]);
        writer.uint32(/* id 43, wireType 2 =*/346).bytes(message.singularBytes);
        if (message.optionalBytes != null && Object.hasOwnProperty.call(message, "optionalBytes"))
            writer.uint32(/* id 44, wireType 2 =*/354).bytes(message.optionalBytes);
        if (message.repeatedBytes != null && message.repeatedBytes.length)
            for (let i = 0; i < message.repeatedBytes.length; ++i)
                writer.uint32(/* id 45, wireType 2 =*/362).bytes(message.repeatedBytes[i]);
        return writer;
    };

    /**
     * Encodes the specified simple_test_pb2 message, length delimited. Does not implicitly {@link simple_test_pb2.verify|verify} messages.
     * @function encodeDelimited
     * @memberof simple_test_pb2
     * @static
     * @param {Isimple_test_pb2} message simple_test_pb2 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    simple_test_pb2.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a simple_test_pb2 message from the specified reader or buffer.
     * @function decode
     * @memberof simple_test_pb2
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {simple_test_pb2} simple_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    simple_test_pb2.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.simple_test_pb2();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.singularInt32 = reader.int32();
                    break;
                }
            case 2: {
                    message.optionalInt32 = reader.int32();
                    break;
                }
            case 3: {
                    if (!(message.repeatedInt32 && message.repeatedInt32.length))
                        message.repeatedInt32 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedInt32.push(reader.int32());
                    } else
                        message.repeatedInt32.push(reader.int32());
                    break;
                }
            case 4: {
                    message.singularInt64 = reader.int64();
                    break;
                }
            case 5: {
                    message.optionalInt64 = reader.int64();
                    break;
                }
            case 6: {
                    if (!(message.repeatedInt64 && message.repeatedInt64.length))
                        message.repeatedInt64 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedInt64.push(reader.int64());
                    } else
                        message.repeatedInt64.push(reader.int64());
                    break;
                }
            case 7: {
                    message.singularUint32 = reader.uint32();
                    break;
                }
            case 8: {
                    message.optionalUint32 = reader.uint32();
                    break;
                }
            case 9: {
                    if (!(message.repeatedUint32 && message.repeatedUint32.length))
                        message.repeatedUint32 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedUint32.push(reader.uint32());
                    } else
                        message.repeatedUint32.push(reader.uint32());
                    break;
                }
            case 10: {
                    message.singularUint64 = reader.uint64();
                    break;
                }
            case 11: {
                    message.optionalUint64 = reader.uint64();
                    break;
                }
            case 12: {
                    if (!(message.repeatedUint64 && message.repeatedUint64.length))
                        message.repeatedUint64 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedUint64.push(reader.uint64());
                    } else
                        message.repeatedUint64.push(reader.uint64());
                    break;
                }
            case 13: {
                    message.singularSint32 = reader.sint32();
                    break;
                }
            case 14: {
                    message.optionalSint32 = reader.sint32();
                    break;
                }
            case 15: {
                    if (!(message.repeatedSint32 && message.repeatedSint32.length))
                        message.repeatedSint32 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedSint32.push(reader.sint32());
                    } else
                        message.repeatedSint32.push(reader.sint32());
                    break;
                }
            case 16: {
                    message.singularSint64 = reader.sint64();
                    break;
                }
            case 17: {
                    message.optionalSint64 = reader.sint64();
                    break;
                }
            case 18: {
                    if (!(message.repeatedSint64 && message.repeatedSint64.length))
                        message.repeatedSint64 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedSint64.push(reader.sint64());
                    } else
                        message.repeatedSint64.push(reader.sint64());
                    break;
                }
            case 19: {
                    message.singularFixed32 = reader.fixed32();
                    break;
                }
            case 20: {
                    message.optionalFixed32 = reader.fixed32();
                    break;
                }
            case 21: {
                    if (!(message.repeatedFixed32 && message.repeatedFixed32.length))
                        message.repeatedFixed32 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedFixed32.push(reader.fixed32());
                    } else
                        message.repeatedFixed32.push(reader.fixed32());
                    break;
                }
            case 22: {
                    message.singularFixed64 = reader.fixed64();
                    break;
                }
            case 23: {
                    message.optionalFixed64 = reader.fixed64();
                    break;
                }
            case 24: {
                    if (!(message.repeatedFixed64 && message.repeatedFixed64.length))
                        message.repeatedFixed64 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedFixed64.push(reader.fixed64());
                    } else
                        message.repeatedFixed64.push(reader.fixed64());
                    break;
                }
            case 25: {
                    message.singularSfixed32 = reader.sfixed32();
                    break;
                }
            case 26: {
                    message.optionalSfixed32 = reader.sfixed32();
                    break;
                }
            case 27: {
                    if (!(message.repeatedSfixed32 && message.repeatedSfixed32.length))
                        message.repeatedSfixed32 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedSfixed32.push(reader.sfixed32());
                    } else
                        message.repeatedSfixed32.push(reader.sfixed32());
                    break;
                }
            case 28: {
                    message.singularSfixed64 = reader.sfixed64();
                    break;
                }
            case 29: {
                    message.optionalSfixed64 = reader.sfixed64();
                    break;
                }
            case 30: {
                    if (!(message.repeatedSfixed64 && message.repeatedSfixed64.length))
                        message.repeatedSfixed64 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedSfixed64.push(reader.sfixed64());
                    } else
                        message.repeatedSfixed64.push(reader.sfixed64());
                    break;
                }
            case 31: {
                    message.singularFloat = reader.float();
                    break;
                }
            case 32: {
                    message.optionalFloat = reader.float();
                    break;
                }
            case 33: {
                    if (!(message.repeatedFloat && message.repeatedFloat.length))
                        message.repeatedFloat = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedFloat.push(reader.float());
                    } else
                        message.repeatedFloat.push(reader.float());
                    break;
                }
            case 34: {
                    message.singularDouble = reader.double();
                    break;
                }
            case 35: {
                    message.optionalDouble = reader.double();
                    break;
                }
            case 36: {
                    if (!(message.repeatedDouble && message.repeatedDouble.length))
                        message.repeatedDouble = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedDouble.push(reader.double());
                    } else
                        message.repeatedDouble.push(reader.double());
                    break;
                }
            case 37: {
                    message.singularBool = reader.bool();
                    break;
                }
            case 38: {
                    message.optionalBool = reader.bool();
                    break;
                }
            case 39: {
                    if (!(message.repeatedBool && message.repeatedBool.length))
                        message.repeatedBool = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedBool.push(reader.bool());
                    } else
                        message.repeatedBool.push(reader.bool());
                    break;
                }
            case 40: {
                    message.singularString = reader.string();
                    break;
                }
            case 41: {
                    message.optionalString = reader.string();
                    break;
                }
            case 42: {
                    if (!(message.repeatedString && message.repeatedString.length))
                        message.repeatedString = [];
                    message.repeatedString.push(reader.string());
                    break;
                }
            case 43: {
                    message.singularBytes = reader.bytes();
                    break;
                }
            case 44: {
                    message.optionalBytes = reader.bytes();
                    break;
                }
            case 45: {
                    if (!(message.repeatedBytes && message.repeatedBytes.length))
                        message.repeatedBytes = [];
                    message.repeatedBytes.push(reader.bytes());
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        if (!message.hasOwnProperty("singularInt32"))
            throw $util.ProtocolError("missing required 'singularInt32'", { instance: message });
        if (!message.hasOwnProperty("singularInt64"))
            throw $util.ProtocolError("missing required 'singularInt64'", { instance: message });
        if (!message.hasOwnProperty("singularUint32"))
            throw $util.ProtocolError("missing required 'singularUint32'", { instance: message });
        if (!message.hasOwnProperty("singularUint64"))
            throw $util.ProtocolError("missing required 'singularUint64'", { instance: message });
        if (!message.hasOwnProperty("singularSint32"))
            throw $util.ProtocolError("missing required 'singularSint32'", { instance: message });
        if (!message.hasOwnProperty("singularSint64"))
            throw $util.ProtocolError("missing required 'singularSint64'", { instance: message });
        if (!message.hasOwnProperty("singularFixed32"))
            throw $util.ProtocolError("missing required 'singularFixed32'", { instance: message });
        if (!message.hasOwnProperty("singularFixed64"))
            throw $util.ProtocolError("missing required 'singularFixed64'", { instance: message });
        if (!message.hasOwnProperty("singularSfixed32"))
            throw $util.ProtocolError("missing required 'singularSfixed32'", { instance: message });
        if (!message.hasOwnProperty("singularSfixed64"))
            throw $util.ProtocolError("missing required 'singularSfixed64'", { instance: message });
        if (!message.hasOwnProperty("singularFloat"))
            throw $util.ProtocolError("missing required 'singularFloat'", { instance: message });
        if (!message.hasOwnProperty("singularDouble"))
            throw $util.ProtocolError("missing required 'singularDouble'", { instance: message });
        if (!message.hasOwnProperty("singularBool"))
            throw $util.ProtocolError("missing required 'singularBool'", { instance: message });
        if (!message.hasOwnProperty("singularString"))
            throw $util.ProtocolError("missing required 'singularString'", { instance: message });
        if (!message.hasOwnProperty("singularBytes"))
            throw $util.ProtocolError("missing required 'singularBytes'", { instance: message });
        return message;
    };

    /**
     * Decodes a simple_test_pb2 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof simple_test_pb2
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {simple_test_pb2} simple_test_pb2
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    simple_test_pb2.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a simple_test_pb2 message.
     * @function verify
     * @memberof simple_test_pb2
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    simple_test_pb2.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (!$util.isInteger(message.singularInt32))
            return "singularInt32: integer expected";
        if (message.optionalInt32 != null && message.hasOwnProperty("optionalInt32"))
            if (!$util.isInteger(message.optionalInt32))
                return "optionalInt32: integer expected";
        if (message.repeatedInt32 != null && message.hasOwnProperty("repeatedInt32")) {
            if (!Array.isArray(message.repeatedInt32))
                return "repeatedInt32: array expected";
            for (let i = 0; i < message.repeatedInt32.length; ++i)
                if (!$util.isInteger(message.repeatedInt32[i]))
                    return "repeatedInt32: integer[] expected";
        }
        if (!$util.isInteger(message.singularInt64) && !(message.singularInt64 && $util.isInteger(message.singularInt64.low) && $util.isInteger(message.singularInt64.high)))
            return "singularInt64: integer|Long expected";
        if (message.optionalInt64 != null && message.hasOwnProperty("optionalInt64"))
            if (!$util.isInteger(message.optionalInt64) && !(message.optionalInt64 && $util.isInteger(message.optionalInt64.low) && $util.isInteger(message.optionalInt64.high)))
                return "optionalInt64: integer|Long expected";
        if (message.repeatedInt64 != null && message.hasOwnProperty("repeatedInt64")) {
            if (!Array.isArray(message.repeatedInt64))
                return "repeatedInt64: array expected";
            for (let i = 0; i < message.repeatedInt64.length; ++i)
                if (!$util.isInteger(message.repeatedInt64[i]) && !(message.repeatedInt64[i] && $util.isInteger(message.repeatedInt64[i].low) && $util.isInteger(message.repeatedInt64[i].high)))
                    return "repeatedInt64: integer|Long[] expected";
        }
        if (!$util.isInteger(message.singularUint32))
            return "singularUint32: integer expected";
        if (message.optionalUint32 != null && message.hasOwnProperty("optionalUint32"))
            if (!$util.isInteger(message.optionalUint32))
                return "optionalUint32: integer expected";
        if (message.repeatedUint32 != null && message.hasOwnProperty("repeatedUint32")) {
            if (!Array.isArray(message.repeatedUint32))
                return "repeatedUint32: array expected";
            for (let i = 0; i < message.repeatedUint32.length; ++i)
                if (!$util.isInteger(message.repeatedUint32[i]))
                    return "repeatedUint32: integer[] expected";
        }
        if (!$util.isInteger(message.singularUint64) && !(message.singularUint64 && $util.isInteger(message.singularUint64.low) && $util.isInteger(message.singularUint64.high)))
            return "singularUint64: integer|Long expected";
        if (message.optionalUint64 != null && message.hasOwnProperty("optionalUint64"))
            if (!$util.isInteger(message.optionalUint64) && !(message.optionalUint64 && $util.isInteger(message.optionalUint64.low) && $util.isInteger(message.optionalUint64.high)))
                return "optionalUint64: integer|Long expected";
        if (message.repeatedUint64 != null && message.hasOwnProperty("repeatedUint64")) {
            if (!Array.isArray(message.repeatedUint64))
                return "repeatedUint64: array expected";
            for (let i = 0; i < message.repeatedUint64.length; ++i)
                if (!$util.isInteger(message.repeatedUint64[i]) && !(message.repeatedUint64[i] && $util.isInteger(message.repeatedUint64[i].low) && $util.isInteger(message.repeatedUint64[i].high)))
                    return "repeatedUint64: integer|Long[] expected";
        }
        if (!$util.isInteger(message.singularSint32))
            return "singularSint32: integer expected";
        if (message.optionalSint32 != null && message.hasOwnProperty("optionalSint32"))
            if (!$util.isInteger(message.optionalSint32))
                return "optionalSint32: integer expected";
        if (message.repeatedSint32 != null && message.hasOwnProperty("repeatedSint32")) {
            if (!Array.isArray(message.repeatedSint32))
                return "repeatedSint32: array expected";
            for (let i = 0; i < message.repeatedSint32.length; ++i)
                if (!$util.isInteger(message.repeatedSint32[i]))
                    return "repeatedSint32: integer[] expected";
        }
        if (!$util.isInteger(message.singularSint64) && !(message.singularSint64 && $util.isInteger(message.singularSint64.low) && $util.isInteger(message.singularSint64.high)))
            return "singularSint64: integer|Long expected";
        if (message.optionalSint64 != null && message.hasOwnProperty("optionalSint64"))
            if (!$util.isInteger(message.optionalSint64) && !(message.optionalSint64 && $util.isInteger(message.optionalSint64.low) && $util.isInteger(message.optionalSint64.high)))
                return "optionalSint64: integer|Long expected";
        if (message.repeatedSint64 != null && message.hasOwnProperty("repeatedSint64")) {
            if (!Array.isArray(message.repeatedSint64))
                return "repeatedSint64: array expected";
            for (let i = 0; i < message.repeatedSint64.length; ++i)
                if (!$util.isInteger(message.repeatedSint64[i]) && !(message.repeatedSint64[i] && $util.isInteger(message.repeatedSint64[i].low) && $util.isInteger(message.repeatedSint64[i].high)))
                    return "repeatedSint64: integer|Long[] expected";
        }
        if (!$util.isInteger(message.singularFixed32))
            return "singularFixed32: integer expected";
        if (message.optionalFixed32 != null && message.hasOwnProperty("optionalFixed32"))
            if (!$util.isInteger(message.optionalFixed32))
                return "optionalFixed32: integer expected";
        if (message.repeatedFixed32 != null && message.hasOwnProperty("repeatedFixed32")) {
            if (!Array.isArray(message.repeatedFixed32))
                return "repeatedFixed32: array expected";
            for (let i = 0; i < message.repeatedFixed32.length; ++i)
                if (!$util.isInteger(message.repeatedFixed32[i]))
                    return "repeatedFixed32: integer[] expected";
        }
        if (!$util.isInteger(message.singularFixed64) && !(message.singularFixed64 && $util.isInteger(message.singularFixed64.low) && $util.isInteger(message.singularFixed64.high)))
            return "singularFixed64: integer|Long expected";
        if (message.optionalFixed64 != null && message.hasOwnProperty("optionalFixed64"))
            if (!$util.isInteger(message.optionalFixed64) && !(message.optionalFixed64 && $util.isInteger(message.optionalFixed64.low) && $util.isInteger(message.optionalFixed64.high)))
                return "optionalFixed64: integer|Long expected";
        if (message.repeatedFixed64 != null && message.hasOwnProperty("repeatedFixed64")) {
            if (!Array.isArray(message.repeatedFixed64))
                return "repeatedFixed64: array expected";
            for (let i = 0; i < message.repeatedFixed64.length; ++i)
                if (!$util.isInteger(message.repeatedFixed64[i]) && !(message.repeatedFixed64[i] && $util.isInteger(message.repeatedFixed64[i].low) && $util.isInteger(message.repeatedFixed64[i].high)))
                    return "repeatedFixed64: integer|Long[] expected";
        }
        if (!$util.isInteger(message.singularSfixed32))
            return "singularSfixed32: integer expected";
        if (message.optionalSfixed32 != null && message.hasOwnProperty("optionalSfixed32"))
            if (!$util.isInteger(message.optionalSfixed32))
                return "optionalSfixed32: integer expected";
        if (message.repeatedSfixed32 != null && message.hasOwnProperty("repeatedSfixed32")) {
            if (!Array.isArray(message.repeatedSfixed32))
                return "repeatedSfixed32: array expected";
            for (let i = 0; i < message.repeatedSfixed32.length; ++i)
                if (!$util.isInteger(message.repeatedSfixed32[i]))
                    return "repeatedSfixed32: integer[] expected";
        }
        if (!$util.isInteger(message.singularSfixed64) && !(message.singularSfixed64 && $util.isInteger(message.singularSfixed64.low) && $util.isInteger(message.singularSfixed64.high)))
            return "singularSfixed64: integer|Long expected";
        if (message.optionalSfixed64 != null && message.hasOwnProperty("optionalSfixed64"))
            if (!$util.isInteger(message.optionalSfixed64) && !(message.optionalSfixed64 && $util.isInteger(message.optionalSfixed64.low) && $util.isInteger(message.optionalSfixed64.high)))
                return "optionalSfixed64: integer|Long expected";
        if (message.repeatedSfixed64 != null && message.hasOwnProperty("repeatedSfixed64")) {
            if (!Array.isArray(message.repeatedSfixed64))
                return "repeatedSfixed64: array expected";
            for (let i = 0; i < message.repeatedSfixed64.length; ++i)
                if (!$util.isInteger(message.repeatedSfixed64[i]) && !(message.repeatedSfixed64[i] && $util.isInteger(message.repeatedSfixed64[i].low) && $util.isInteger(message.repeatedSfixed64[i].high)))
                    return "repeatedSfixed64: integer|Long[] expected";
        }
        if (typeof message.singularFloat !== "number")
            return "singularFloat: number expected";
        if (message.optionalFloat != null && message.hasOwnProperty("optionalFloat"))
            if (typeof message.optionalFloat !== "number")
                return "optionalFloat: number expected";
        if (message.repeatedFloat != null && message.hasOwnProperty("repeatedFloat")) {
            if (!Array.isArray(message.repeatedFloat))
                return "repeatedFloat: array expected";
            for (let i = 0; i < message.repeatedFloat.length; ++i)
                if (typeof message.repeatedFloat[i] !== "number")
                    return "repeatedFloat: number[] expected";
        }
        if (typeof message.singularDouble !== "number")
            return "singularDouble: number expected";
        if (message.optionalDouble != null && message.hasOwnProperty("optionalDouble"))
            if (typeof message.optionalDouble !== "number")
                return "optionalDouble: number expected";
        if (message.repeatedDouble != null && message.hasOwnProperty("repeatedDouble")) {
            if (!Array.isArray(message.repeatedDouble))
                return "repeatedDouble: array expected";
            for (let i = 0; i < message.repeatedDouble.length; ++i)
                if (typeof message.repeatedDouble[i] !== "number")
                    return "repeatedDouble: number[] expected";
        }
        if (typeof message.singularBool !== "boolean")
            return "singularBool: boolean expected";
        if (message.optionalBool != null && message.hasOwnProperty("optionalBool"))
            if (typeof message.optionalBool !== "boolean")
                return "optionalBool: boolean expected";
        if (message.repeatedBool != null && message.hasOwnProperty("repeatedBool")) {
            if (!Array.isArray(message.repeatedBool))
                return "repeatedBool: array expected";
            for (let i = 0; i < message.repeatedBool.length; ++i)
                if (typeof message.repeatedBool[i] !== "boolean")
                    return "repeatedBool: boolean[] expected";
        }
        if (!$util.isString(message.singularString))
            return "singularString: string expected";
        if (message.optionalString != null && message.hasOwnProperty("optionalString"))
            if (!$util.isString(message.optionalString))
                return "optionalString: string expected";
        if (message.repeatedString != null && message.hasOwnProperty("repeatedString")) {
            if (!Array.isArray(message.repeatedString))
                return "repeatedString: array expected";
            for (let i = 0; i < message.repeatedString.length; ++i)
                if (!$util.isString(message.repeatedString[i]))
                    return "repeatedString: string[] expected";
        }
        if (!(message.singularBytes && typeof message.singularBytes.length === "number" || $util.isString(message.singularBytes)))
            return "singularBytes: buffer expected";
        if (message.optionalBytes != null && message.hasOwnProperty("optionalBytes"))
            if (!(message.optionalBytes && typeof message.optionalBytes.length === "number" || $util.isString(message.optionalBytes)))
                return "optionalBytes: buffer expected";
        if (message.repeatedBytes != null && message.hasOwnProperty("repeatedBytes")) {
            if (!Array.isArray(message.repeatedBytes))
                return "repeatedBytes: array expected";
            for (let i = 0; i < message.repeatedBytes.length; ++i)
                if (!(message.repeatedBytes[i] && typeof message.repeatedBytes[i].length === "number" || $util.isString(message.repeatedBytes[i])))
                    return "repeatedBytes: buffer[] expected";
        }
        return null;
    };

    /**
     * Creates a simple_test_pb2 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof simple_test_pb2
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {simple_test_pb2} simple_test_pb2
     */
    simple_test_pb2.fromObject = function fromObject(object) {
        if (object instanceof $root.simple_test_pb2)
            return object;
        let message = new $root.simple_test_pb2();
        if (object.singularInt32 != null)
            message.singularInt32 = object.singularInt32 | 0;
        if (object.optionalInt32 != null)
            message.optionalInt32 = object.optionalInt32 | 0;
        if (object.repeatedInt32) {
            if (!Array.isArray(object.repeatedInt32))
                throw TypeError(".simple_test_pb2.repeatedInt32: array expected");
            message.repeatedInt32 = [];
            for (let i = 0; i < object.repeatedInt32.length; ++i)
                message.repeatedInt32[i] = object.repeatedInt32[i] | 0;
        }
        if (object.singularInt64 != null)
            if ($util.Long)
                (message.singularInt64 = $util.Long.fromValue(object.singularInt64)).unsigned = false;
            else if (typeof object.singularInt64 === "string")
                message.singularInt64 = parseInt(object.singularInt64, 10);
            else if (typeof object.singularInt64 === "number")
                message.singularInt64 = object.singularInt64;
            else if (typeof object.singularInt64 === "object")
                message.singularInt64 = new $util.LongBits(object.singularInt64.low >>> 0, object.singularInt64.high >>> 0).toNumber();
        if (object.optionalInt64 != null)
            if ($util.Long)
                (message.optionalInt64 = $util.Long.fromValue(object.optionalInt64)).unsigned = false;
            else if (typeof object.optionalInt64 === "string")
                message.optionalInt64 = parseInt(object.optionalInt64, 10);
            else if (typeof object.optionalInt64 === "number")
                message.optionalInt64 = object.optionalInt64;
            else if (typeof object.optionalInt64 === "object")
                message.optionalInt64 = new $util.LongBits(object.optionalInt64.low >>> 0, object.optionalInt64.high >>> 0).toNumber();
        if (object.repeatedInt64) {
            if (!Array.isArray(object.repeatedInt64))
                throw TypeError(".simple_test_pb2.repeatedInt64: array expected");
            message.repeatedInt64 = [];
            for (let i = 0; i < object.repeatedInt64.length; ++i)
                if ($util.Long)
                    (message.repeatedInt64[i] = $util.Long.fromValue(object.repeatedInt64[i])).unsigned = false;
                else if (typeof object.repeatedInt64[i] === "string")
                    message.repeatedInt64[i] = parseInt(object.repeatedInt64[i], 10);
                else if (typeof object.repeatedInt64[i] === "number")
                    message.repeatedInt64[i] = object.repeatedInt64[i];
                else if (typeof object.repeatedInt64[i] === "object")
                    message.repeatedInt64[i] = new $util.LongBits(object.repeatedInt64[i].low >>> 0, object.repeatedInt64[i].high >>> 0).toNumber();
        }
        if (object.singularUint32 != null)
            message.singularUint32 = object.singularUint32 >>> 0;
        if (object.optionalUint32 != null)
            message.optionalUint32 = object.optionalUint32 >>> 0;
        if (object.repeatedUint32) {
            if (!Array.isArray(object.repeatedUint32))
                throw TypeError(".simple_test_pb2.repeatedUint32: array expected");
            message.repeatedUint32 = [];
            for (let i = 0; i < object.repeatedUint32.length; ++i)
                message.repeatedUint32[i] = object.repeatedUint32[i] >>> 0;
        }
        if (object.singularUint64 != null)
            if ($util.Long)
                (message.singularUint64 = $util.Long.fromValue(object.singularUint64)).unsigned = true;
            else if (typeof object.singularUint64 === "string")
                message.singularUint64 = parseInt(object.singularUint64, 10);
            else if (typeof object.singularUint64 === "number")
                message.singularUint64 = object.singularUint64;
            else if (typeof object.singularUint64 === "object")
                message.singularUint64 = new $util.LongBits(object.singularUint64.low >>> 0, object.singularUint64.high >>> 0).toNumber(true);
        if (object.optionalUint64 != null)
            if ($util.Long)
                (message.optionalUint64 = $util.Long.fromValue(object.optionalUint64)).unsigned = true;
            else if (typeof object.optionalUint64 === "string")
                message.optionalUint64 = parseInt(object.optionalUint64, 10);
            else if (typeof object.optionalUint64 === "number")
                message.optionalUint64 = object.optionalUint64;
            else if (typeof object.optionalUint64 === "object")
                message.optionalUint64 = new $util.LongBits(object.optionalUint64.low >>> 0, object.optionalUint64.high >>> 0).toNumber(true);
        if (object.repeatedUint64) {
            if (!Array.isArray(object.repeatedUint64))
                throw TypeError(".simple_test_pb2.repeatedUint64: array expected");
            message.repeatedUint64 = [];
            for (let i = 0; i < object.repeatedUint64.length; ++i)
                if ($util.Long)
                    (message.repeatedUint64[i] = $util.Long.fromValue(object.repeatedUint64[i])).unsigned = true;
                else if (typeof object.repeatedUint64[i] === "string")
                    message.repeatedUint64[i] = parseInt(object.repeatedUint64[i], 10);
                else if (typeof object.repeatedUint64[i] === "number")
                    message.repeatedUint64[i] = object.repeatedUint64[i];
                else if (typeof object.repeatedUint64[i] === "object")
                    message.repeatedUint64[i] = new $util.LongBits(object.repeatedUint64[i].low >>> 0, object.repeatedUint64[i].high >>> 0).toNumber(true);
        }
        if (object.singularSint32 != null)
            message.singularSint32 = object.singularSint32 | 0;
        if (object.optionalSint32 != null)
            message.optionalSint32 = object.optionalSint32 | 0;
        if (object.repeatedSint32) {
            if (!Array.isArray(object.repeatedSint32))
                throw TypeError(".simple_test_pb2.repeatedSint32: array expected");
            message.repeatedSint32 = [];
            for (let i = 0; i < object.repeatedSint32.length; ++i)
                message.repeatedSint32[i] = object.repeatedSint32[i] | 0;
        }
        if (object.singularSint64 != null)
            if ($util.Long)
                (message.singularSint64 = $util.Long.fromValue(object.singularSint64)).unsigned = false;
            else if (typeof object.singularSint64 === "string")
                message.singularSint64 = parseInt(object.singularSint64, 10);
            else if (typeof object.singularSint64 === "number")
                message.singularSint64 = object.singularSint64;
            else if (typeof object.singularSint64 === "object")
                message.singularSint64 = new $util.LongBits(object.singularSint64.low >>> 0, object.singularSint64.high >>> 0).toNumber();
        if (object.optionalSint64 != null)
            if ($util.Long)
                (message.optionalSint64 = $util.Long.fromValue(object.optionalSint64)).unsigned = false;
            else if (typeof object.optionalSint64 === "string")
                message.optionalSint64 = parseInt(object.optionalSint64, 10);
            else if (typeof object.optionalSint64 === "number")
                message.optionalSint64 = object.optionalSint64;
            else if (typeof object.optionalSint64 === "object")
                message.optionalSint64 = new $util.LongBits(object.optionalSint64.low >>> 0, object.optionalSint64.high >>> 0).toNumber();
        if (object.repeatedSint64) {
            if (!Array.isArray(object.repeatedSint64))
                throw TypeError(".simple_test_pb2.repeatedSint64: array expected");
            message.repeatedSint64 = [];
            for (let i = 0; i < object.repeatedSint64.length; ++i)
                if ($util.Long)
                    (message.repeatedSint64[i] = $util.Long.fromValue(object.repeatedSint64[i])).unsigned = false;
                else if (typeof object.repeatedSint64[i] === "string")
                    message.repeatedSint64[i] = parseInt(object.repeatedSint64[i], 10);
                else if (typeof object.repeatedSint64[i] === "number")
                    message.repeatedSint64[i] = object.repeatedSint64[i];
                else if (typeof object.repeatedSint64[i] === "object")
                    message.repeatedSint64[i] = new $util.LongBits(object.repeatedSint64[i].low >>> 0, object.repeatedSint64[i].high >>> 0).toNumber();
        }
        if (object.singularFixed32 != null)
            message.singularFixed32 = object.singularFixed32 >>> 0;
        if (object.optionalFixed32 != null)
            message.optionalFixed32 = object.optionalFixed32 >>> 0;
        if (object.repeatedFixed32) {
            if (!Array.isArray(object.repeatedFixed32))
                throw TypeError(".simple_test_pb2.repeatedFixed32: array expected");
            message.repeatedFixed32 = [];
            for (let i = 0; i < object.repeatedFixed32.length; ++i)
                message.repeatedFixed32[i] = object.repeatedFixed32[i] >>> 0;
        }
        if (object.singularFixed64 != null)
            if ($util.Long)
                (message.singularFixed64 = $util.Long.fromValue(object.singularFixed64)).unsigned = false;
            else if (typeof object.singularFixed64 === "string")
                message.singularFixed64 = parseInt(object.singularFixed64, 10);
            else if (typeof object.singularFixed64 === "number")
                message.singularFixed64 = object.singularFixed64;
            else if (typeof object.singularFixed64 === "object")
                message.singularFixed64 = new $util.LongBits(object.singularFixed64.low >>> 0, object.singularFixed64.high >>> 0).toNumber();
        if (object.optionalFixed64 != null)
            if ($util.Long)
                (message.optionalFixed64 = $util.Long.fromValue(object.optionalFixed64)).unsigned = false;
            else if (typeof object.optionalFixed64 === "string")
                message.optionalFixed64 = parseInt(object.optionalFixed64, 10);
            else if (typeof object.optionalFixed64 === "number")
                message.optionalFixed64 = object.optionalFixed64;
            else if (typeof object.optionalFixed64 === "object")
                message.optionalFixed64 = new $util.LongBits(object.optionalFixed64.low >>> 0, object.optionalFixed64.high >>> 0).toNumber();
        if (object.repeatedFixed64) {
            if (!Array.isArray(object.repeatedFixed64))
                throw TypeError(".simple_test_pb2.repeatedFixed64: array expected");
            message.repeatedFixed64 = [];
            for (let i = 0; i < object.repeatedFixed64.length; ++i)
                if ($util.Long)
                    (message.repeatedFixed64[i] = $util.Long.fromValue(object.repeatedFixed64[i])).unsigned = false;
                else if (typeof object.repeatedFixed64[i] === "string")
                    message.repeatedFixed64[i] = parseInt(object.repeatedFixed64[i], 10);
                else if (typeof object.repeatedFixed64[i] === "number")
                    message.repeatedFixed64[i] = object.repeatedFixed64[i];
                else if (typeof object.repeatedFixed64[i] === "object")
                    message.repeatedFixed64[i] = new $util.LongBits(object.repeatedFixed64[i].low >>> 0, object.repeatedFixed64[i].high >>> 0).toNumber();
        }
        if (object.singularSfixed32 != null)
            message.singularSfixed32 = object.singularSfixed32 | 0;
        if (object.optionalSfixed32 != null)
            message.optionalSfixed32 = object.optionalSfixed32 | 0;
        if (object.repeatedSfixed32) {
            if (!Array.isArray(object.repeatedSfixed32))
                throw TypeError(".simple_test_pb2.repeatedSfixed32: array expected");
            message.repeatedSfixed32 = [];
            for (let i = 0; i < object.repeatedSfixed32.length; ++i)
                message.repeatedSfixed32[i] = object.repeatedSfixed32[i] | 0;
        }
        if (object.singularSfixed64 != null)
            if ($util.Long)
                (message.singularSfixed64 = $util.Long.fromValue(object.singularSfixed64)).unsigned = false;
            else if (typeof object.singularSfixed64 === "string")
                message.singularSfixed64 = parseInt(object.singularSfixed64, 10);
            else if (typeof object.singularSfixed64 === "number")
                message.singularSfixed64 = object.singularSfixed64;
            else if (typeof object.singularSfixed64 === "object")
                message.singularSfixed64 = new $util.LongBits(object.singularSfixed64.low >>> 0, object.singularSfixed64.high >>> 0).toNumber();
        if (object.optionalSfixed64 != null)
            if ($util.Long)
                (message.optionalSfixed64 = $util.Long.fromValue(object.optionalSfixed64)).unsigned = false;
            else if (typeof object.optionalSfixed64 === "string")
                message.optionalSfixed64 = parseInt(object.optionalSfixed64, 10);
            else if (typeof object.optionalSfixed64 === "number")
                message.optionalSfixed64 = object.optionalSfixed64;
            else if (typeof object.optionalSfixed64 === "object")
                message.optionalSfixed64 = new $util.LongBits(object.optionalSfixed64.low >>> 0, object.optionalSfixed64.high >>> 0).toNumber();
        if (object.repeatedSfixed64) {
            if (!Array.isArray(object.repeatedSfixed64))
                throw TypeError(".simple_test_pb2.repeatedSfixed64: array expected");
            message.repeatedSfixed64 = [];
            for (let i = 0; i < object.repeatedSfixed64.length; ++i)
                if ($util.Long)
                    (message.repeatedSfixed64[i] = $util.Long.fromValue(object.repeatedSfixed64[i])).unsigned = false;
                else if (typeof object.repeatedSfixed64[i] === "string")
                    message.repeatedSfixed64[i] = parseInt(object.repeatedSfixed64[i], 10);
                else if (typeof object.repeatedSfixed64[i] === "number")
                    message.repeatedSfixed64[i] = object.repeatedSfixed64[i];
                else if (typeof object.repeatedSfixed64[i] === "object")
                    message.repeatedSfixed64[i] = new $util.LongBits(object.repeatedSfixed64[i].low >>> 0, object.repeatedSfixed64[i].high >>> 0).toNumber();
        }
        if (object.singularFloat != null)
            message.singularFloat = Number(object.singularFloat);
        if (object.optionalFloat != null)
            message.optionalFloat = Number(object.optionalFloat);
        if (object.repeatedFloat) {
            if (!Array.isArray(object.repeatedFloat))
                throw TypeError(".simple_test_pb2.repeatedFloat: array expected");
            message.repeatedFloat = [];
            for (let i = 0; i < object.repeatedFloat.length; ++i)
                message.repeatedFloat[i] = Number(object.repeatedFloat[i]);
        }
        if (object.singularDouble != null)
            message.singularDouble = Number(object.singularDouble);
        if (object.optionalDouble != null)
            message.optionalDouble = Number(object.optionalDouble);
        if (object.repeatedDouble) {
            if (!Array.isArray(object.repeatedDouble))
                throw TypeError(".simple_test_pb2.repeatedDouble: array expected");
            message.repeatedDouble = [];
            for (let i = 0; i < object.repeatedDouble.length; ++i)
                message.repeatedDouble[i] = Number(object.repeatedDouble[i]);
        }
        if (object.singularBool != null)
            message.singularBool = Boolean(object.singularBool);
        if (object.optionalBool != null)
            message.optionalBool = Boolean(object.optionalBool);
        if (object.repeatedBool) {
            if (!Array.isArray(object.repeatedBool))
                throw TypeError(".simple_test_pb2.repeatedBool: array expected");
            message.repeatedBool = [];
            for (let i = 0; i < object.repeatedBool.length; ++i)
                message.repeatedBool[i] = Boolean(object.repeatedBool[i]);
        }
        if (object.singularString != null)
            message.singularString = String(object.singularString);
        if (object.optionalString != null)
            message.optionalString = String(object.optionalString);
        if (object.repeatedString) {
            if (!Array.isArray(object.repeatedString))
                throw TypeError(".simple_test_pb2.repeatedString: array expected");
            message.repeatedString = [];
            for (let i = 0; i < object.repeatedString.length; ++i)
                message.repeatedString[i] = String(object.repeatedString[i]);
        }
        if (object.singularBytes != null)
            if (typeof object.singularBytes === "string")
                $util.base64.decode(object.singularBytes, message.singularBytes = $util.newBuffer($util.base64.length(object.singularBytes)), 0);
            else if (object.singularBytes.length >= 0)
                message.singularBytes = object.singularBytes;
        if (object.optionalBytes != null)
            if (typeof object.optionalBytes === "string")
                $util.base64.decode(object.optionalBytes, message.optionalBytes = $util.newBuffer($util.base64.length(object.optionalBytes)), 0);
            else if (object.optionalBytes.length >= 0)
                message.optionalBytes = object.optionalBytes;
        if (object.repeatedBytes) {
            if (!Array.isArray(object.repeatedBytes))
                throw TypeError(".simple_test_pb2.repeatedBytes: array expected");
            message.repeatedBytes = [];
            for (let i = 0; i < object.repeatedBytes.length; ++i)
                if (typeof object.repeatedBytes[i] === "string")
                    $util.base64.decode(object.repeatedBytes[i], message.repeatedBytes[i] = $util.newBuffer($util.base64.length(object.repeatedBytes[i])), 0);
                else if (object.repeatedBytes[i].length >= 0)
                    message.repeatedBytes[i] = object.repeatedBytes[i];
        }
        return message;
    };

    /**
     * Creates a plain object from a simple_test_pb2 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof simple_test_pb2
     * @static
     * @param {simple_test_pb2} message simple_test_pb2
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    simple_test_pb2.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.arrays || options.defaults) {
            object.repeatedInt32 = [];
            object.repeatedInt64 = [];
            object.repeatedUint32 = [];
            object.repeatedUint64 = [];
            object.repeatedSint32 = [];
            object.repeatedSint64 = [];
            object.repeatedFixed32 = [];
            object.repeatedFixed64 = [];
            object.repeatedSfixed32 = [];
            object.repeatedSfixed64 = [];
            object.repeatedFloat = [];
            object.repeatedDouble = [];
            object.repeatedBool = [];
            object.repeatedString = [];
            object.repeatedBytes = [];
        }
        if (options.defaults) {
            object.singularInt32 = 0;
            object.optionalInt32 = 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.singularInt64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.singularInt64 = options.longs === String ? "0" : 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.optionalInt64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.optionalInt64 = options.longs === String ? "0" : 0;
            object.singularUint32 = 0;
            object.optionalUint32 = 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, true);
                object.singularUint64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.singularUint64 = options.longs === String ? "0" : 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, true);
                object.optionalUint64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.optionalUint64 = options.longs === String ? "0" : 0;
            object.singularSint32 = 0;
            object.optionalSint32 = 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.singularSint64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.singularSint64 = options.longs === String ? "0" : 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.optionalSint64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.optionalSint64 = options.longs === String ? "0" : 0;
            object.singularFixed32 = 0;
            object.optionalFixed32 = 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.singularFixed64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.singularFixed64 = options.longs === String ? "0" : 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.optionalFixed64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.optionalFixed64 = options.longs === String ? "0" : 0;
            object.singularSfixed32 = 0;
            object.optionalSfixed32 = 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.singularSfixed64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.singularSfixed64 = options.longs === String ? "0" : 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.optionalSfixed64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.optionalSfixed64 = options.longs === String ? "0" : 0;
            object.singularFloat = 0;
            object.optionalFloat = 0;
            object.singularDouble = 0;
            object.optionalDouble = 0;
            object.singularBool = false;
            object.optionalBool = false;
            object.singularString = "";
            object.optionalString = "";
            if (options.bytes === String)
                object.singularBytes = "";
            else {
                object.singularBytes = [];
                if (options.bytes !== Array)
                    object.singularBytes = $util.newBuffer(object.singularBytes);
            }
            if (options.bytes === String)
                object.optionalBytes = "";
            else {
                object.optionalBytes = [];
                if (options.bytes !== Array)
                    object.optionalBytes = $util.newBuffer(object.optionalBytes);
            }
        }
        if (message.singularInt32 != null && message.hasOwnProperty("singularInt32"))
            object.singularInt32 = message.singularInt32;
        if (message.optionalInt32 != null && message.hasOwnProperty("optionalInt32"))
            object.optionalInt32 = message.optionalInt32;
        if (message.repeatedInt32 && message.repeatedInt32.length) {
            object.repeatedInt32 = [];
            for (let j = 0; j < message.repeatedInt32.length; ++j)
                object.repeatedInt32[j] = message.repeatedInt32[j];
        }
        if (message.singularInt64 != null && message.hasOwnProperty("singularInt64"))
            if (typeof message.singularInt64 === "number")
                object.singularInt64 = options.longs === String ? String(message.singularInt64) : message.singularInt64;
            else
                object.singularInt64 = options.longs === String ? $util.Long.prototype.toString.call(message.singularInt64) : options.longs === Number ? new $util.LongBits(message.singularInt64.low >>> 0, message.singularInt64.high >>> 0).toNumber() : message.singularInt64;
        if (message.optionalInt64 != null && message.hasOwnProperty("optionalInt64"))
            if (typeof message.optionalInt64 === "number")
                object.optionalInt64 = options.longs === String ? String(message.optionalInt64) : message.optionalInt64;
            else
                object.optionalInt64 = options.longs === String ? $util.Long.prototype.toString.call(message.optionalInt64) : options.longs === Number ? new $util.LongBits(message.optionalInt64.low >>> 0, message.optionalInt64.high >>> 0).toNumber() : message.optionalInt64;
        if (message.repeatedInt64 && message.repeatedInt64.length) {
            object.repeatedInt64 = [];
            for (let j = 0; j < message.repeatedInt64.length; ++j)
                if (typeof message.repeatedInt64[j] === "number")
                    object.repeatedInt64[j] = options.longs === String ? String(message.repeatedInt64[j]) : message.repeatedInt64[j];
                else
                    object.repeatedInt64[j] = options.longs === String ? $util.Long.prototype.toString.call(message.repeatedInt64[j]) : options.longs === Number ? new $util.LongBits(message.repeatedInt64[j].low >>> 0, message.repeatedInt64[j].high >>> 0).toNumber() : message.repeatedInt64[j];
        }
        if (message.singularUint32 != null && message.hasOwnProperty("singularUint32"))
            object.singularUint32 = message.singularUint32;
        if (message.optionalUint32 != null && message.hasOwnProperty("optionalUint32"))
            object.optionalUint32 = message.optionalUint32;
        if (message.repeatedUint32 && message.repeatedUint32.length) {
            object.repeatedUint32 = [];
            for (let j = 0; j < message.repeatedUint32.length; ++j)
                object.repeatedUint32[j] = message.repeatedUint32[j];
        }
        if (message.singularUint64 != null && message.hasOwnProperty("singularUint64"))
            if (typeof message.singularUint64 === "number")
                object.singularUint64 = options.longs === String ? String(message.singularUint64) : message.singularUint64;
            else
                object.singularUint64 = options.longs === String ? $util.Long.prototype.toString.call(message.singularUint64) : options.longs === Number ? new $util.LongBits(message.singularUint64.low >>> 0, message.singularUint64.high >>> 0).toNumber(true) : message.singularUint64;
        if (message.optionalUint64 != null && message.hasOwnProperty("optionalUint64"))
            if (typeof message.optionalUint64 === "number")
                object.optionalUint64 = options.longs === String ? String(message.optionalUint64) : message.optionalUint64;
            else
                object.optionalUint64 = options.longs === String ? $util.Long.prototype.toString.call(message.optionalUint64) : options.longs === Number ? new $util.LongBits(message.optionalUint64.low >>> 0, message.optionalUint64.high >>> 0).toNumber(true) : message.optionalUint64;
        if (message.repeatedUint64 && message.repeatedUint64.length) {
            object.repeatedUint64 = [];
            for (let j = 0; j < message.repeatedUint64.length; ++j)
                if (typeof message.repeatedUint64[j] === "number")
                    object.repeatedUint64[j] = options.longs === String ? String(message.repeatedUint64[j]) : message.repeatedUint64[j];
                else
                    object.repeatedUint64[j] = options.longs === String ? $util.Long.prototype.toString.call(message.repeatedUint64[j]) : options.longs === Number ? new $util.LongBits(message.repeatedUint64[j].low >>> 0, message.repeatedUint64[j].high >>> 0).toNumber(true) : message.repeatedUint64[j];
        }
        if (message.singularSint32 != null && message.hasOwnProperty("singularSint32"))
            object.singularSint32 = message.singularSint32;
        if (message.optionalSint32 != null && message.hasOwnProperty("optionalSint32"))
            object.optionalSint32 = message.optionalSint32;
        if (message.repeatedSint32 && message.repeatedSint32.length) {
            object.repeatedSint32 = [];
            for (let j = 0; j < message.repeatedSint32.length; ++j)
                object.repeatedSint32[j] = message.repeatedSint32[j];
        }
        if (message.singularSint64 != null && message.hasOwnProperty("singularSint64"))
            if (typeof message.singularSint64 === "number")
                object.singularSint64 = options.longs === String ? String(message.singularSint64) : message.singularSint64;
            else
                object.singularSint64 = options.longs === String ? $util.Long.prototype.toString.call(message.singularSint64) : options.longs === Number ? new $util.LongBits(message.singularSint64.low >>> 0, message.singularSint64.high >>> 0).toNumber() : message.singularSint64;
        if (message.optionalSint64 != null && message.hasOwnProperty("optionalSint64"))
            if (typeof message.optionalSint64 === "number")
                object.optionalSint64 = options.longs === String ? String(message.optionalSint64) : message.optionalSint64;
            else
                object.optionalSint64 = options.longs === String ? $util.Long.prototype.toString.call(message.optionalSint64) : options.longs === Number ? new $util.LongBits(message.optionalSint64.low >>> 0, message.optionalSint64.high >>> 0).toNumber() : message.optionalSint64;
        if (message.repeatedSint64 && message.repeatedSint64.length) {
            object.repeatedSint64 = [];
            for (let j = 0; j < message.repeatedSint64.length; ++j)
                if (typeof message.repeatedSint64[j] === "number")
                    object.repeatedSint64[j] = options.longs === String ? String(message.repeatedSint64[j]) : message.repeatedSint64[j];
                else
                    object.repeatedSint64[j] = options.longs === String ? $util.Long.prototype.toString.call(message.repeatedSint64[j]) : options.longs === Number ? new $util.LongBits(message.repeatedSint64[j].low >>> 0, message.repeatedSint64[j].high >>> 0).toNumber() : message.repeatedSint64[j];
        }
        if (message.singularFixed32 != null && message.hasOwnProperty("singularFixed32"))
            object.singularFixed32 = message.singularFixed32;
        if (message.optionalFixed32 != null && message.hasOwnProperty("optionalFixed32"))
            object.optionalFixed32 = message.optionalFixed32;
        if (message.repeatedFixed32 && message.repeatedFixed32.length) {
            object.repeatedFixed32 = [];
            for (let j = 0; j < message.repeatedFixed32.length; ++j)
                object.repeatedFixed32[j] = message.repeatedFixed32[j];
        }
        if (message.singularFixed64 != null && message.hasOwnProperty("singularFixed64"))
            if (typeof message.singularFixed64 === "number")
                object.singularFixed64 = options.longs === String ? String(message.singularFixed64) : message.singularFixed64;
            else
                object.singularFixed64 = options.longs === String ? $util.Long.prototype.toString.call(message.singularFixed64) : options.longs === Number ? new $util.LongBits(message.singularFixed64.low >>> 0, message.singularFixed64.high >>> 0).toNumber() : message.singularFixed64;
        if (message.optionalFixed64 != null && message.hasOwnProperty("optionalFixed64"))
            if (typeof message.optionalFixed64 === "number")
                object.optionalFixed64 = options.longs === String ? String(message.optionalFixed64) : message.optionalFixed64;
            else
                object.optionalFixed64 = options.longs === String ? $util.Long.prototype.toString.call(message.optionalFixed64) : options.longs === Number ? new $util.LongBits(message.optionalFixed64.low >>> 0, message.optionalFixed64.high >>> 0).toNumber() : message.optionalFixed64;
        if (message.repeatedFixed64 && message.repeatedFixed64.length) {
            object.repeatedFixed64 = [];
            for (let j = 0; j < message.repeatedFixed64.length; ++j)
                if (typeof message.repeatedFixed64[j] === "number")
                    object.repeatedFixed64[j] = options.longs === String ? String(message.repeatedFixed64[j]) : message.repeatedFixed64[j];
                else
                    object.repeatedFixed64[j] = options.longs === String ? $util.Long.prototype.toString.call(message.repeatedFixed64[j]) : options.longs === Number ? new $util.LongBits(message.repeatedFixed64[j].low >>> 0, message.repeatedFixed64[j].high >>> 0).toNumber() : message.repeatedFixed64[j];
        }
        if (message.singularSfixed32 != null && message.hasOwnProperty("singularSfixed32"))
            object.singularSfixed32 = message.singularSfixed32;
        if (message.optionalSfixed32 != null && message.hasOwnProperty("optionalSfixed32"))
            object.optionalSfixed32 = message.optionalSfixed32;
        if (message.repeatedSfixed32 && message.repeatedSfixed32.length) {
            object.repeatedSfixed32 = [];
            for (let j = 0; j < message.repeatedSfixed32.length; ++j)
                object.repeatedSfixed32[j] = message.repeatedSfixed32[j];
        }
        if (message.singularSfixed64 != null && message.hasOwnProperty("singularSfixed64"))
            if (typeof message.singularSfixed64 === "number")
                object.singularSfixed64 = options.longs === String ? String(message.singularSfixed64) : message.singularSfixed64;
            else
                object.singularSfixed64 = options.longs === String ? $util.Long.prototype.toString.call(message.singularSfixed64) : options.longs === Number ? new $util.LongBits(message.singularSfixed64.low >>> 0, message.singularSfixed64.high >>> 0).toNumber() : message.singularSfixed64;
        if (message.optionalSfixed64 != null && message.hasOwnProperty("optionalSfixed64"))
            if (typeof message.optionalSfixed64 === "number")
                object.optionalSfixed64 = options.longs === String ? String(message.optionalSfixed64) : message.optionalSfixed64;
            else
                object.optionalSfixed64 = options.longs === String ? $util.Long.prototype.toString.call(message.optionalSfixed64) : options.longs === Number ? new $util.LongBits(message.optionalSfixed64.low >>> 0, message.optionalSfixed64.high >>> 0).toNumber() : message.optionalSfixed64;
        if (message.repeatedSfixed64 && message.repeatedSfixed64.length) {
            object.repeatedSfixed64 = [];
            for (let j = 0; j < message.repeatedSfixed64.length; ++j)
                if (typeof message.repeatedSfixed64[j] === "number")
                    object.repeatedSfixed64[j] = options.longs === String ? String(message.repeatedSfixed64[j]) : message.repeatedSfixed64[j];
                else
                    object.repeatedSfixed64[j] = options.longs === String ? $util.Long.prototype.toString.call(message.repeatedSfixed64[j]) : options.longs === Number ? new $util.LongBits(message.repeatedSfixed64[j].low >>> 0, message.repeatedSfixed64[j].high >>> 0).toNumber() : message.repeatedSfixed64[j];
        }
        if (message.singularFloat != null && message.hasOwnProperty("singularFloat"))
            object.singularFloat = options.json && !isFinite(message.singularFloat) ? String(message.singularFloat) : message.singularFloat;
        if (message.optionalFloat != null && message.hasOwnProperty("optionalFloat"))
            object.optionalFloat = options.json && !isFinite(message.optionalFloat) ? String(message.optionalFloat) : message.optionalFloat;
        if (message.repeatedFloat && message.repeatedFloat.length) {
            object.repeatedFloat = [];
            for (let j = 0; j < message.repeatedFloat.length; ++j)
                object.repeatedFloat[j] = options.json && !isFinite(message.repeatedFloat[j]) ? String(message.repeatedFloat[j]) : message.repeatedFloat[j];
        }
        if (message.singularDouble != null && message.hasOwnProperty("singularDouble"))
            object.singularDouble = options.json && !isFinite(message.singularDouble) ? String(message.singularDouble) : message.singularDouble;
        if (message.optionalDouble != null && message.hasOwnProperty("optionalDouble"))
            object.optionalDouble = options.json && !isFinite(message.optionalDouble) ? String(message.optionalDouble) : message.optionalDouble;
        if (message.repeatedDouble && message.repeatedDouble.length) {
            object.repeatedDouble = [];
            for (let j = 0; j < message.repeatedDouble.length; ++j)
                object.repeatedDouble[j] = options.json && !isFinite(message.repeatedDouble[j]) ? String(message.repeatedDouble[j]) : message.repeatedDouble[j];
        }
        if (message.singularBool != null && message.hasOwnProperty("singularBool"))
            object.singularBool = message.singularBool;
        if (message.optionalBool != null && message.hasOwnProperty("optionalBool"))
            object.optionalBool = message.optionalBool;
        if (message.repeatedBool && message.repeatedBool.length) {
            object.repeatedBool = [];
            for (let j = 0; j < message.repeatedBool.length; ++j)
                object.repeatedBool[j] = message.repeatedBool[j];
        }
        if (message.singularString != null && message.hasOwnProperty("singularString"))
            object.singularString = message.singularString;
        if (message.optionalString != null && message.hasOwnProperty("optionalString"))
            object.optionalString = message.optionalString;
        if (message.repeatedString && message.repeatedString.length) {
            object.repeatedString = [];
            for (let j = 0; j < message.repeatedString.length; ++j)
                object.repeatedString[j] = message.repeatedString[j];
        }
        if (message.singularBytes != null && message.hasOwnProperty("singularBytes"))
            object.singularBytes = options.bytes === String ? $util.base64.encode(message.singularBytes, 0, message.singularBytes.length) : options.bytes === Array ? Array.prototype.slice.call(message.singularBytes) : message.singularBytes;
        if (message.optionalBytes != null && message.hasOwnProperty("optionalBytes"))
            object.optionalBytes = options.bytes === String ? $util.base64.encode(message.optionalBytes, 0, message.optionalBytes.length) : options.bytes === Array ? Array.prototype.slice.call(message.optionalBytes) : message.optionalBytes;
        if (message.repeatedBytes && message.repeatedBytes.length) {
            object.repeatedBytes = [];
            for (let j = 0; j < message.repeatedBytes.length; ++j)
                object.repeatedBytes[j] = options.bytes === String ? $util.base64.encode(message.repeatedBytes[j], 0, message.repeatedBytes[j].length) : options.bytes === Array ? Array.prototype.slice.call(message.repeatedBytes[j]) : message.repeatedBytes[j];
        }
        return object;
    };

    /**
     * Converts this simple_test_pb2 to JSON.
     * @function toJSON
     * @memberof simple_test_pb2
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    simple_test_pb2.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for simple_test_pb2
     * @function getTypeUrl
     * @memberof simple_test_pb2
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    simple_test_pb2.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/simple_test_pb2";
    };

    return simple_test_pb2;
})();

export const simple_test_pb3 = $root.simple_test_pb3 = (() => {

    /**
     * Properties of a simple_test_pb3.
     * @exports Isimple_test_pb3
     * @interface Isimple_test_pb3
     * @property {number|null} [singularInt32] simple_test_pb3 singularInt32
     * @property {number|null} [optionalInt32] simple_test_pb3 optionalInt32
     * @property {Array.<number>|null} [repeatedInt32] simple_test_pb3 repeatedInt32
     * @property {number|Long|null} [singularInt64] simple_test_pb3 singularInt64
     * @property {number|Long|null} [optionalInt64] simple_test_pb3 optionalInt64
     * @property {Array.<number|Long>|null} [repeatedInt64] simple_test_pb3 repeatedInt64
     * @property {number|null} [singularUint32] simple_test_pb3 singularUint32
     * @property {number|null} [optionalUint32] simple_test_pb3 optionalUint32
     * @property {Array.<number>|null} [repeatedUint32] simple_test_pb3 repeatedUint32
     * @property {number|Long|null} [singularUint64] simple_test_pb3 singularUint64
     * @property {number|Long|null} [optionalUint64] simple_test_pb3 optionalUint64
     * @property {Array.<number|Long>|null} [repeatedUint64] simple_test_pb3 repeatedUint64
     * @property {number|null} [singularSint32] simple_test_pb3 singularSint32
     * @property {number|null} [optionalSint32] simple_test_pb3 optionalSint32
     * @property {Array.<number>|null} [repeatedSint32] simple_test_pb3 repeatedSint32
     * @property {number|Long|null} [singularSint64] simple_test_pb3 singularSint64
     * @property {number|Long|null} [optionalSint64] simple_test_pb3 optionalSint64
     * @property {Array.<number|Long>|null} [repeatedSint64] simple_test_pb3 repeatedSint64
     * @property {number|null} [singularFixed32] simple_test_pb3 singularFixed32
     * @property {number|null} [optionalFixed32] simple_test_pb3 optionalFixed32
     * @property {Array.<number>|null} [repeatedFixed32] simple_test_pb3 repeatedFixed32
     * @property {number|Long|null} [singularFixed64] simple_test_pb3 singularFixed64
     * @property {number|Long|null} [optionalFixed64] simple_test_pb3 optionalFixed64
     * @property {Array.<number|Long>|null} [repeatedFixed64] simple_test_pb3 repeatedFixed64
     * @property {number|null} [singularSfixed32] simple_test_pb3 singularSfixed32
     * @property {number|null} [optionalSfixed32] simple_test_pb3 optionalSfixed32
     * @property {Array.<number>|null} [repeatedSfixed32] simple_test_pb3 repeatedSfixed32
     * @property {number|Long|null} [singularSfixed64] simple_test_pb3 singularSfixed64
     * @property {number|Long|null} [optionalSfixed64] simple_test_pb3 optionalSfixed64
     * @property {Array.<number|Long>|null} [repeatedSfixed64] simple_test_pb3 repeatedSfixed64
     * @property {number|null} [singularFloat] simple_test_pb3 singularFloat
     * @property {number|null} [optionalFloat] simple_test_pb3 optionalFloat
     * @property {Array.<number>|null} [repeatedFloat] simple_test_pb3 repeatedFloat
     * @property {number|null} [singularDouble] simple_test_pb3 singularDouble
     * @property {number|null} [optionalDouble] simple_test_pb3 optionalDouble
     * @property {Array.<number>|null} [repeatedDouble] simple_test_pb3 repeatedDouble
     * @property {boolean|null} [singularBool] simple_test_pb3 singularBool
     * @property {boolean|null} [optionalBool] simple_test_pb3 optionalBool
     * @property {Array.<boolean>|null} [repeatedBool] simple_test_pb3 repeatedBool
     * @property {string|null} [singularString] simple_test_pb3 singularString
     * @property {string|null} [optionalString] simple_test_pb3 optionalString
     * @property {Array.<string>|null} [repeatedString] simple_test_pb3 repeatedString
     * @property {Uint8Array|null} [singularBytes] simple_test_pb3 singularBytes
     * @property {Uint8Array|null} [optionalBytes] simple_test_pb3 optionalBytes
     * @property {Array.<Uint8Array>|null} [repeatedBytes] simple_test_pb3 repeatedBytes
     */

    /**
     * Constructs a new simple_test_pb3.
     * @exports simple_test_pb3
     * @classdesc Represents a simple_test_pb3.
     * @implements Isimple_test_pb3
     * @constructor
     * @param {Isimple_test_pb3=} [properties] Properties to set
     */
    function simple_test_pb3(properties) {
        this.repeatedInt32 = [];
        this.repeatedInt64 = [];
        this.repeatedUint32 = [];
        this.repeatedUint64 = [];
        this.repeatedSint32 = [];
        this.repeatedSint64 = [];
        this.repeatedFixed32 = [];
        this.repeatedFixed64 = [];
        this.repeatedSfixed32 = [];
        this.repeatedSfixed64 = [];
        this.repeatedFloat = [];
        this.repeatedDouble = [];
        this.repeatedBool = [];
        this.repeatedString = [];
        this.repeatedBytes = [];
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * simple_test_pb3 singularInt32.
     * @member {number} singularInt32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularInt32 = 0;

    /**
     * simple_test_pb3 optionalInt32.
     * @member {number|null|undefined} optionalInt32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalInt32 = null;

    /**
     * simple_test_pb3 repeatedInt32.
     * @member {Array.<number>} repeatedInt32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedInt32 = $util.emptyArray;

    /**
     * simple_test_pb3 singularInt64.
     * @member {number|Long} singularInt64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularInt64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * simple_test_pb3 optionalInt64.
     * @member {number|Long|null|undefined} optionalInt64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalInt64 = null;

    /**
     * simple_test_pb3 repeatedInt64.
     * @member {Array.<number|Long>} repeatedInt64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedInt64 = $util.emptyArray;

    /**
     * simple_test_pb3 singularUint32.
     * @member {number} singularUint32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularUint32 = 0;

    /**
     * simple_test_pb3 optionalUint32.
     * @member {number|null|undefined} optionalUint32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalUint32 = null;

    /**
     * simple_test_pb3 repeatedUint32.
     * @member {Array.<number>} repeatedUint32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedUint32 = $util.emptyArray;

    /**
     * simple_test_pb3 singularUint64.
     * @member {number|Long} singularUint64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularUint64 = $util.Long ? $util.Long.fromBits(0,0,true) : 0;

    /**
     * simple_test_pb3 optionalUint64.
     * @member {number|Long|null|undefined} optionalUint64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalUint64 = null;

    /**
     * simple_test_pb3 repeatedUint64.
     * @member {Array.<number|Long>} repeatedUint64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedUint64 = $util.emptyArray;

    /**
     * simple_test_pb3 singularSint32.
     * @member {number} singularSint32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularSint32 = 0;

    /**
     * simple_test_pb3 optionalSint32.
     * @member {number|null|undefined} optionalSint32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalSint32 = null;

    /**
     * simple_test_pb3 repeatedSint32.
     * @member {Array.<number>} repeatedSint32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedSint32 = $util.emptyArray;

    /**
     * simple_test_pb3 singularSint64.
     * @member {number|Long} singularSint64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularSint64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * simple_test_pb3 optionalSint64.
     * @member {number|Long|null|undefined} optionalSint64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalSint64 = null;

    /**
     * simple_test_pb3 repeatedSint64.
     * @member {Array.<number|Long>} repeatedSint64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedSint64 = $util.emptyArray;

    /**
     * simple_test_pb3 singularFixed32.
     * @member {number} singularFixed32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularFixed32 = 0;

    /**
     * simple_test_pb3 optionalFixed32.
     * @member {number|null|undefined} optionalFixed32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalFixed32 = null;

    /**
     * simple_test_pb3 repeatedFixed32.
     * @member {Array.<number>} repeatedFixed32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedFixed32 = $util.emptyArray;

    /**
     * simple_test_pb3 singularFixed64.
     * @member {number|Long} singularFixed64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularFixed64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * simple_test_pb3 optionalFixed64.
     * @member {number|Long|null|undefined} optionalFixed64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalFixed64 = null;

    /**
     * simple_test_pb3 repeatedFixed64.
     * @member {Array.<number|Long>} repeatedFixed64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedFixed64 = $util.emptyArray;

    /**
     * simple_test_pb3 singularSfixed32.
     * @member {number} singularSfixed32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularSfixed32 = 0;

    /**
     * simple_test_pb3 optionalSfixed32.
     * @member {number|null|undefined} optionalSfixed32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalSfixed32 = null;

    /**
     * simple_test_pb3 repeatedSfixed32.
     * @member {Array.<number>} repeatedSfixed32
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedSfixed32 = $util.emptyArray;

    /**
     * simple_test_pb3 singularSfixed64.
     * @member {number|Long} singularSfixed64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularSfixed64 = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * simple_test_pb3 optionalSfixed64.
     * @member {number|Long|null|undefined} optionalSfixed64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalSfixed64 = null;

    /**
     * simple_test_pb3 repeatedSfixed64.
     * @member {Array.<number|Long>} repeatedSfixed64
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedSfixed64 = $util.emptyArray;

    /**
     * simple_test_pb3 singularFloat.
     * @member {number} singularFloat
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularFloat = 0;

    /**
     * simple_test_pb3 optionalFloat.
     * @member {number|null|undefined} optionalFloat
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalFloat = null;

    /**
     * simple_test_pb3 repeatedFloat.
     * @member {Array.<number>} repeatedFloat
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedFloat = $util.emptyArray;

    /**
     * simple_test_pb3 singularDouble.
     * @member {number} singularDouble
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularDouble = 0;

    /**
     * simple_test_pb3 optionalDouble.
     * @member {number|null|undefined} optionalDouble
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalDouble = null;

    /**
     * simple_test_pb3 repeatedDouble.
     * @member {Array.<number>} repeatedDouble
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedDouble = $util.emptyArray;

    /**
     * simple_test_pb3 singularBool.
     * @member {boolean} singularBool
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularBool = false;

    /**
     * simple_test_pb3 optionalBool.
     * @member {boolean|null|undefined} optionalBool
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalBool = null;

    /**
     * simple_test_pb3 repeatedBool.
     * @member {Array.<boolean>} repeatedBool
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedBool = $util.emptyArray;

    /**
     * simple_test_pb3 singularString.
     * @member {string} singularString
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularString = "";

    /**
     * simple_test_pb3 optionalString.
     * @member {string|null|undefined} optionalString
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalString = null;

    /**
     * simple_test_pb3 repeatedString.
     * @member {Array.<string>} repeatedString
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedString = $util.emptyArray;

    /**
     * simple_test_pb3 singularBytes.
     * @member {Uint8Array} singularBytes
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.singularBytes = $util.newBuffer([]);

    /**
     * simple_test_pb3 optionalBytes.
     * @member {Uint8Array|null|undefined} optionalBytes
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.optionalBytes = null;

    /**
     * simple_test_pb3 repeatedBytes.
     * @member {Array.<Uint8Array>} repeatedBytes
     * @memberof simple_test_pb3
     * @instance
     */
    simple_test_pb3.prototype.repeatedBytes = $util.emptyArray;

    // OneOf field names bound to virtual getters and setters
    let $oneOfFields;

    /**
     * simple_test_pb3 _optionalInt32.
     * @member {"optionalInt32"|undefined} _optionalInt32
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalInt32", {
        get: $util.oneOfGetter($oneOfFields = ["optionalInt32"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalInt64.
     * @member {"optionalInt64"|undefined} _optionalInt64
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalInt64", {
        get: $util.oneOfGetter($oneOfFields = ["optionalInt64"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalUint32.
     * @member {"optionalUint32"|undefined} _optionalUint32
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalUint32", {
        get: $util.oneOfGetter($oneOfFields = ["optionalUint32"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalUint64.
     * @member {"optionalUint64"|undefined} _optionalUint64
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalUint64", {
        get: $util.oneOfGetter($oneOfFields = ["optionalUint64"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalSint32.
     * @member {"optionalSint32"|undefined} _optionalSint32
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalSint32", {
        get: $util.oneOfGetter($oneOfFields = ["optionalSint32"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalSint64.
     * @member {"optionalSint64"|undefined} _optionalSint64
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalSint64", {
        get: $util.oneOfGetter($oneOfFields = ["optionalSint64"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalFixed32.
     * @member {"optionalFixed32"|undefined} _optionalFixed32
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalFixed32", {
        get: $util.oneOfGetter($oneOfFields = ["optionalFixed32"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalFixed64.
     * @member {"optionalFixed64"|undefined} _optionalFixed64
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalFixed64", {
        get: $util.oneOfGetter($oneOfFields = ["optionalFixed64"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalSfixed32.
     * @member {"optionalSfixed32"|undefined} _optionalSfixed32
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalSfixed32", {
        get: $util.oneOfGetter($oneOfFields = ["optionalSfixed32"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalSfixed64.
     * @member {"optionalSfixed64"|undefined} _optionalSfixed64
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalSfixed64", {
        get: $util.oneOfGetter($oneOfFields = ["optionalSfixed64"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalFloat.
     * @member {"optionalFloat"|undefined} _optionalFloat
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalFloat", {
        get: $util.oneOfGetter($oneOfFields = ["optionalFloat"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalDouble.
     * @member {"optionalDouble"|undefined} _optionalDouble
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalDouble", {
        get: $util.oneOfGetter($oneOfFields = ["optionalDouble"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalBool.
     * @member {"optionalBool"|undefined} _optionalBool
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalBool", {
        get: $util.oneOfGetter($oneOfFields = ["optionalBool"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalString.
     * @member {"optionalString"|undefined} _optionalString
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalString", {
        get: $util.oneOfGetter($oneOfFields = ["optionalString"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * simple_test_pb3 _optionalBytes.
     * @member {"optionalBytes"|undefined} _optionalBytes
     * @memberof simple_test_pb3
     * @instance
     */
    Object.defineProperty(simple_test_pb3.prototype, "_optionalBytes", {
        get: $util.oneOfGetter($oneOfFields = ["optionalBytes"]),
        set: $util.oneOfSetter($oneOfFields)
    });

    /**
     * Creates a new simple_test_pb3 instance using the specified properties.
     * @function create
     * @memberof simple_test_pb3
     * @static
     * @param {Isimple_test_pb3=} [properties] Properties to set
     * @returns {simple_test_pb3} simple_test_pb3 instance
     */
    simple_test_pb3.create = function create(properties) {
        return new simple_test_pb3(properties);
    };

    /**
     * Encodes the specified simple_test_pb3 message. Does not implicitly {@link simple_test_pb3.verify|verify} messages.
     * @function encode
     * @memberof simple_test_pb3
     * @static
     * @param {Isimple_test_pb3} message simple_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    simple_test_pb3.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.singularInt32 != null && Object.hasOwnProperty.call(message, "singularInt32"))
            writer.uint32(/* id 1, wireType 0 =*/8).int32(message.singularInt32);
        if (message.optionalInt32 != null && Object.hasOwnProperty.call(message, "optionalInt32"))
            writer.uint32(/* id 2, wireType 0 =*/16).int32(message.optionalInt32);
        if (message.repeatedInt32 != null && message.repeatedInt32.length) {
            writer.uint32(/* id 3, wireType 2 =*/26).fork();
            for (let i = 0; i < message.repeatedInt32.length; ++i)
                writer.int32(message.repeatedInt32[i]);
            writer.ldelim();
        }
        if (message.singularInt64 != null && Object.hasOwnProperty.call(message, "singularInt64"))
            writer.uint32(/* id 4, wireType 0 =*/32).int64(message.singularInt64);
        if (message.optionalInt64 != null && Object.hasOwnProperty.call(message, "optionalInt64"))
            writer.uint32(/* id 5, wireType 0 =*/40).int64(message.optionalInt64);
        if (message.repeatedInt64 != null && message.repeatedInt64.length) {
            writer.uint32(/* id 6, wireType 2 =*/50).fork();
            for (let i = 0; i < message.repeatedInt64.length; ++i)
                writer.int64(message.repeatedInt64[i]);
            writer.ldelim();
        }
        if (message.singularUint32 != null && Object.hasOwnProperty.call(message, "singularUint32"))
            writer.uint32(/* id 7, wireType 0 =*/56).uint32(message.singularUint32);
        if (message.optionalUint32 != null && Object.hasOwnProperty.call(message, "optionalUint32"))
            writer.uint32(/* id 8, wireType 0 =*/64).uint32(message.optionalUint32);
        if (message.repeatedUint32 != null && message.repeatedUint32.length) {
            writer.uint32(/* id 9, wireType 2 =*/74).fork();
            for (let i = 0; i < message.repeatedUint32.length; ++i)
                writer.uint32(message.repeatedUint32[i]);
            writer.ldelim();
        }
        if (message.singularUint64 != null && Object.hasOwnProperty.call(message, "singularUint64"))
            writer.uint32(/* id 10, wireType 0 =*/80).uint64(message.singularUint64);
        if (message.optionalUint64 != null && Object.hasOwnProperty.call(message, "optionalUint64"))
            writer.uint32(/* id 11, wireType 0 =*/88).uint64(message.optionalUint64);
        if (message.repeatedUint64 != null && message.repeatedUint64.length) {
            writer.uint32(/* id 12, wireType 2 =*/98).fork();
            for (let i = 0; i < message.repeatedUint64.length; ++i)
                writer.uint64(message.repeatedUint64[i]);
            writer.ldelim();
        }
        if (message.singularSint32 != null && Object.hasOwnProperty.call(message, "singularSint32"))
            writer.uint32(/* id 13, wireType 0 =*/104).sint32(message.singularSint32);
        if (message.optionalSint32 != null && Object.hasOwnProperty.call(message, "optionalSint32"))
            writer.uint32(/* id 14, wireType 0 =*/112).sint32(message.optionalSint32);
        if (message.repeatedSint32 != null && message.repeatedSint32.length) {
            writer.uint32(/* id 15, wireType 2 =*/122).fork();
            for (let i = 0; i < message.repeatedSint32.length; ++i)
                writer.sint32(message.repeatedSint32[i]);
            writer.ldelim();
        }
        if (message.singularSint64 != null && Object.hasOwnProperty.call(message, "singularSint64"))
            writer.uint32(/* id 16, wireType 0 =*/128).sint64(message.singularSint64);
        if (message.optionalSint64 != null && Object.hasOwnProperty.call(message, "optionalSint64"))
            writer.uint32(/* id 17, wireType 0 =*/136).sint64(message.optionalSint64);
        if (message.repeatedSint64 != null && message.repeatedSint64.length) {
            writer.uint32(/* id 18, wireType 2 =*/146).fork();
            for (let i = 0; i < message.repeatedSint64.length; ++i)
                writer.sint64(message.repeatedSint64[i]);
            writer.ldelim();
        }
        if (message.singularFixed32 != null && Object.hasOwnProperty.call(message, "singularFixed32"))
            writer.uint32(/* id 19, wireType 5 =*/157).fixed32(message.singularFixed32);
        if (message.optionalFixed32 != null && Object.hasOwnProperty.call(message, "optionalFixed32"))
            writer.uint32(/* id 20, wireType 5 =*/165).fixed32(message.optionalFixed32);
        if (message.repeatedFixed32 != null && message.repeatedFixed32.length) {
            writer.uint32(/* id 21, wireType 2 =*/170).fork();
            for (let i = 0; i < message.repeatedFixed32.length; ++i)
                writer.fixed32(message.repeatedFixed32[i]);
            writer.ldelim();
        }
        if (message.singularFixed64 != null && Object.hasOwnProperty.call(message, "singularFixed64"))
            writer.uint32(/* id 22, wireType 1 =*/177).fixed64(message.singularFixed64);
        if (message.optionalFixed64 != null && Object.hasOwnProperty.call(message, "optionalFixed64"))
            writer.uint32(/* id 23, wireType 1 =*/185).fixed64(message.optionalFixed64);
        if (message.repeatedFixed64 != null && message.repeatedFixed64.length) {
            writer.uint32(/* id 24, wireType 2 =*/194).fork();
            for (let i = 0; i < message.repeatedFixed64.length; ++i)
                writer.fixed64(message.repeatedFixed64[i]);
            writer.ldelim();
        }
        if (message.singularSfixed32 != null && Object.hasOwnProperty.call(message, "singularSfixed32"))
            writer.uint32(/* id 25, wireType 5 =*/205).sfixed32(message.singularSfixed32);
        if (message.optionalSfixed32 != null && Object.hasOwnProperty.call(message, "optionalSfixed32"))
            writer.uint32(/* id 26, wireType 5 =*/213).sfixed32(message.optionalSfixed32);
        if (message.repeatedSfixed32 != null && message.repeatedSfixed32.length) {
            writer.uint32(/* id 27, wireType 2 =*/218).fork();
            for (let i = 0; i < message.repeatedSfixed32.length; ++i)
                writer.sfixed32(message.repeatedSfixed32[i]);
            writer.ldelim();
        }
        if (message.singularSfixed64 != null && Object.hasOwnProperty.call(message, "singularSfixed64"))
            writer.uint32(/* id 28, wireType 1 =*/225).sfixed64(message.singularSfixed64);
        if (message.optionalSfixed64 != null && Object.hasOwnProperty.call(message, "optionalSfixed64"))
            writer.uint32(/* id 29, wireType 1 =*/233).sfixed64(message.optionalSfixed64);
        if (message.repeatedSfixed64 != null && message.repeatedSfixed64.length) {
            writer.uint32(/* id 30, wireType 2 =*/242).fork();
            for (let i = 0; i < message.repeatedSfixed64.length; ++i)
                writer.sfixed64(message.repeatedSfixed64[i]);
            writer.ldelim();
        }
        if (message.singularFloat != null && Object.hasOwnProperty.call(message, "singularFloat"))
            writer.uint32(/* id 31, wireType 5 =*/253).float(message.singularFloat);
        if (message.optionalFloat != null && Object.hasOwnProperty.call(message, "optionalFloat"))
            writer.uint32(/* id 32, wireType 5 =*/261).float(message.optionalFloat);
        if (message.repeatedFloat != null && message.repeatedFloat.length) {
            writer.uint32(/* id 33, wireType 2 =*/266).fork();
            for (let i = 0; i < message.repeatedFloat.length; ++i)
                writer.float(message.repeatedFloat[i]);
            writer.ldelim();
        }
        if (message.singularDouble != null && Object.hasOwnProperty.call(message, "singularDouble"))
            writer.uint32(/* id 34, wireType 1 =*/273).double(message.singularDouble);
        if (message.optionalDouble != null && Object.hasOwnProperty.call(message, "optionalDouble"))
            writer.uint32(/* id 35, wireType 1 =*/281).double(message.optionalDouble);
        if (message.repeatedDouble != null && message.repeatedDouble.length) {
            writer.uint32(/* id 36, wireType 2 =*/290).fork();
            for (let i = 0; i < message.repeatedDouble.length; ++i)
                writer.double(message.repeatedDouble[i]);
            writer.ldelim();
        }
        if (message.singularBool != null && Object.hasOwnProperty.call(message, "singularBool"))
            writer.uint32(/* id 37, wireType 0 =*/296).bool(message.singularBool);
        if (message.optionalBool != null && Object.hasOwnProperty.call(message, "optionalBool"))
            writer.uint32(/* id 38, wireType 0 =*/304).bool(message.optionalBool);
        if (message.repeatedBool != null && message.repeatedBool.length) {
            writer.uint32(/* id 39, wireType 2 =*/314).fork();
            for (let i = 0; i < message.repeatedBool.length; ++i)
                writer.bool(message.repeatedBool[i]);
            writer.ldelim();
        }
        if (message.singularString != null && Object.hasOwnProperty.call(message, "singularString"))
            writer.uint32(/* id 40, wireType 2 =*/322).string(message.singularString);
        if (message.optionalString != null && Object.hasOwnProperty.call(message, "optionalString"))
            writer.uint32(/* id 41, wireType 2 =*/330).string(message.optionalString);
        if (message.repeatedString != null && message.repeatedString.length)
            for (let i = 0; i < message.repeatedString.length; ++i)
                writer.uint32(/* id 42, wireType 2 =*/338).string(message.repeatedString[i]);
        if (message.singularBytes != null && Object.hasOwnProperty.call(message, "singularBytes"))
            writer.uint32(/* id 43, wireType 2 =*/346).bytes(message.singularBytes);
        if (message.optionalBytes != null && Object.hasOwnProperty.call(message, "optionalBytes"))
            writer.uint32(/* id 44, wireType 2 =*/354).bytes(message.optionalBytes);
        if (message.repeatedBytes != null && message.repeatedBytes.length)
            for (let i = 0; i < message.repeatedBytes.length; ++i)
                writer.uint32(/* id 45, wireType 2 =*/362).bytes(message.repeatedBytes[i]);
        return writer;
    };

    /**
     * Encodes the specified simple_test_pb3 message, length delimited. Does not implicitly {@link simple_test_pb3.verify|verify} messages.
     * @function encodeDelimited
     * @memberof simple_test_pb3
     * @static
     * @param {Isimple_test_pb3} message simple_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    simple_test_pb3.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a simple_test_pb3 message from the specified reader or buffer.
     * @function decode
     * @memberof simple_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {simple_test_pb3} simple_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    simple_test_pb3.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.simple_test_pb3();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.singularInt32 = reader.int32();
                    break;
                }
            case 2: {
                    message.optionalInt32 = reader.int32();
                    break;
                }
            case 3: {
                    if (!(message.repeatedInt32 && message.repeatedInt32.length))
                        message.repeatedInt32 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedInt32.push(reader.int32());
                    } else
                        message.repeatedInt32.push(reader.int32());
                    break;
                }
            case 4: {
                    message.singularInt64 = reader.int64();
                    break;
                }
            case 5: {
                    message.optionalInt64 = reader.int64();
                    break;
                }
            case 6: {
                    if (!(message.repeatedInt64 && message.repeatedInt64.length))
                        message.repeatedInt64 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedInt64.push(reader.int64());
                    } else
                        message.repeatedInt64.push(reader.int64());
                    break;
                }
            case 7: {
                    message.singularUint32 = reader.uint32();
                    break;
                }
            case 8: {
                    message.optionalUint32 = reader.uint32();
                    break;
                }
            case 9: {
                    if (!(message.repeatedUint32 && message.repeatedUint32.length))
                        message.repeatedUint32 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedUint32.push(reader.uint32());
                    } else
                        message.repeatedUint32.push(reader.uint32());
                    break;
                }
            case 10: {
                    message.singularUint64 = reader.uint64();
                    break;
                }
            case 11: {
                    message.optionalUint64 = reader.uint64();
                    break;
                }
            case 12: {
                    if (!(message.repeatedUint64 && message.repeatedUint64.length))
                        message.repeatedUint64 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedUint64.push(reader.uint64());
                    } else
                        message.repeatedUint64.push(reader.uint64());
                    break;
                }
            case 13: {
                    message.singularSint32 = reader.sint32();
                    break;
                }
            case 14: {
                    message.optionalSint32 = reader.sint32();
                    break;
                }
            case 15: {
                    if (!(message.repeatedSint32 && message.repeatedSint32.length))
                        message.repeatedSint32 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedSint32.push(reader.sint32());
                    } else
                        message.repeatedSint32.push(reader.sint32());
                    break;
                }
            case 16: {
                    message.singularSint64 = reader.sint64();
                    break;
                }
            case 17: {
                    message.optionalSint64 = reader.sint64();
                    break;
                }
            case 18: {
                    if (!(message.repeatedSint64 && message.repeatedSint64.length))
                        message.repeatedSint64 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedSint64.push(reader.sint64());
                    } else
                        message.repeatedSint64.push(reader.sint64());
                    break;
                }
            case 19: {
                    message.singularFixed32 = reader.fixed32();
                    break;
                }
            case 20: {
                    message.optionalFixed32 = reader.fixed32();
                    break;
                }
            case 21: {
                    if (!(message.repeatedFixed32 && message.repeatedFixed32.length))
                        message.repeatedFixed32 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedFixed32.push(reader.fixed32());
                    } else
                        message.repeatedFixed32.push(reader.fixed32());
                    break;
                }
            case 22: {
                    message.singularFixed64 = reader.fixed64();
                    break;
                }
            case 23: {
                    message.optionalFixed64 = reader.fixed64();
                    break;
                }
            case 24: {
                    if (!(message.repeatedFixed64 && message.repeatedFixed64.length))
                        message.repeatedFixed64 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedFixed64.push(reader.fixed64());
                    } else
                        message.repeatedFixed64.push(reader.fixed64());
                    break;
                }
            case 25: {
                    message.singularSfixed32 = reader.sfixed32();
                    break;
                }
            case 26: {
                    message.optionalSfixed32 = reader.sfixed32();
                    break;
                }
            case 27: {
                    if (!(message.repeatedSfixed32 && message.repeatedSfixed32.length))
                        message.repeatedSfixed32 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedSfixed32.push(reader.sfixed32());
                    } else
                        message.repeatedSfixed32.push(reader.sfixed32());
                    break;
                }
            case 28: {
                    message.singularSfixed64 = reader.sfixed64();
                    break;
                }
            case 29: {
                    message.optionalSfixed64 = reader.sfixed64();
                    break;
                }
            case 30: {
                    if (!(message.repeatedSfixed64 && message.repeatedSfixed64.length))
                        message.repeatedSfixed64 = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedSfixed64.push(reader.sfixed64());
                    } else
                        message.repeatedSfixed64.push(reader.sfixed64());
                    break;
                }
            case 31: {
                    message.singularFloat = reader.float();
                    break;
                }
            case 32: {
                    message.optionalFloat = reader.float();
                    break;
                }
            case 33: {
                    if (!(message.repeatedFloat && message.repeatedFloat.length))
                        message.repeatedFloat = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedFloat.push(reader.float());
                    } else
                        message.repeatedFloat.push(reader.float());
                    break;
                }
            case 34: {
                    message.singularDouble = reader.double();
                    break;
                }
            case 35: {
                    message.optionalDouble = reader.double();
                    break;
                }
            case 36: {
                    if (!(message.repeatedDouble && message.repeatedDouble.length))
                        message.repeatedDouble = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedDouble.push(reader.double());
                    } else
                        message.repeatedDouble.push(reader.double());
                    break;
                }
            case 37: {
                    message.singularBool = reader.bool();
                    break;
                }
            case 38: {
                    message.optionalBool = reader.bool();
                    break;
                }
            case 39: {
                    if (!(message.repeatedBool && message.repeatedBool.length))
                        message.repeatedBool = [];
                    if ((tag & 7) === 2) {
                        let end2 = reader.uint32() + reader.pos;
                        while (reader.pos < end2)
                            message.repeatedBool.push(reader.bool());
                    } else
                        message.repeatedBool.push(reader.bool());
                    break;
                }
            case 40: {
                    message.singularString = reader.string();
                    break;
                }
            case 41: {
                    message.optionalString = reader.string();
                    break;
                }
            case 42: {
                    if (!(message.repeatedString && message.repeatedString.length))
                        message.repeatedString = [];
                    message.repeatedString.push(reader.string());
                    break;
                }
            case 43: {
                    message.singularBytes = reader.bytes();
                    break;
                }
            case 44: {
                    message.optionalBytes = reader.bytes();
                    break;
                }
            case 45: {
                    if (!(message.repeatedBytes && message.repeatedBytes.length))
                        message.repeatedBytes = [];
                    message.repeatedBytes.push(reader.bytes());
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes a simple_test_pb3 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof simple_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {simple_test_pb3} simple_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    simple_test_pb3.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a simple_test_pb3 message.
     * @function verify
     * @memberof simple_test_pb3
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    simple_test_pb3.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        let properties = {};
        if (message.singularInt32 != null && message.hasOwnProperty("singularInt32"))
            if (!$util.isInteger(message.singularInt32))
                return "singularInt32: integer expected";
        if (message.optionalInt32 != null && message.hasOwnProperty("optionalInt32")) {
            properties._optionalInt32 = 1;
            if (!$util.isInteger(message.optionalInt32))
                return "optionalInt32: integer expected";
        }
        if (message.repeatedInt32 != null && message.hasOwnProperty("repeatedInt32")) {
            if (!Array.isArray(message.repeatedInt32))
                return "repeatedInt32: array expected";
            for (let i = 0; i < message.repeatedInt32.length; ++i)
                if (!$util.isInteger(message.repeatedInt32[i]))
                    return "repeatedInt32: integer[] expected";
        }
        if (message.singularInt64 != null && message.hasOwnProperty("singularInt64"))
            if (!$util.isInteger(message.singularInt64) && !(message.singularInt64 && $util.isInteger(message.singularInt64.low) && $util.isInteger(message.singularInt64.high)))
                return "singularInt64: integer|Long expected";
        if (message.optionalInt64 != null && message.hasOwnProperty("optionalInt64")) {
            properties._optionalInt64 = 1;
            if (!$util.isInteger(message.optionalInt64) && !(message.optionalInt64 && $util.isInteger(message.optionalInt64.low) && $util.isInteger(message.optionalInt64.high)))
                return "optionalInt64: integer|Long expected";
        }
        if (message.repeatedInt64 != null && message.hasOwnProperty("repeatedInt64")) {
            if (!Array.isArray(message.repeatedInt64))
                return "repeatedInt64: array expected";
            for (let i = 0; i < message.repeatedInt64.length; ++i)
                if (!$util.isInteger(message.repeatedInt64[i]) && !(message.repeatedInt64[i] && $util.isInteger(message.repeatedInt64[i].low) && $util.isInteger(message.repeatedInt64[i].high)))
                    return "repeatedInt64: integer|Long[] expected";
        }
        if (message.singularUint32 != null && message.hasOwnProperty("singularUint32"))
            if (!$util.isInteger(message.singularUint32))
                return "singularUint32: integer expected";
        if (message.optionalUint32 != null && message.hasOwnProperty("optionalUint32")) {
            properties._optionalUint32 = 1;
            if (!$util.isInteger(message.optionalUint32))
                return "optionalUint32: integer expected";
        }
        if (message.repeatedUint32 != null && message.hasOwnProperty("repeatedUint32")) {
            if (!Array.isArray(message.repeatedUint32))
                return "repeatedUint32: array expected";
            for (let i = 0; i < message.repeatedUint32.length; ++i)
                if (!$util.isInteger(message.repeatedUint32[i]))
                    return "repeatedUint32: integer[] expected";
        }
        if (message.singularUint64 != null && message.hasOwnProperty("singularUint64"))
            if (!$util.isInteger(message.singularUint64) && !(message.singularUint64 && $util.isInteger(message.singularUint64.low) && $util.isInteger(message.singularUint64.high)))
                return "singularUint64: integer|Long expected";
        if (message.optionalUint64 != null && message.hasOwnProperty("optionalUint64")) {
            properties._optionalUint64 = 1;
            if (!$util.isInteger(message.optionalUint64) && !(message.optionalUint64 && $util.isInteger(message.optionalUint64.low) && $util.isInteger(message.optionalUint64.high)))
                return "optionalUint64: integer|Long expected";
        }
        if (message.repeatedUint64 != null && message.hasOwnProperty("repeatedUint64")) {
            if (!Array.isArray(message.repeatedUint64))
                return "repeatedUint64: array expected";
            for (let i = 0; i < message.repeatedUint64.length; ++i)
                if (!$util.isInteger(message.repeatedUint64[i]) && !(message.repeatedUint64[i] && $util.isInteger(message.repeatedUint64[i].low) && $util.isInteger(message.repeatedUint64[i].high)))
                    return "repeatedUint64: integer|Long[] expected";
        }
        if (message.singularSint32 != null && message.hasOwnProperty("singularSint32"))
            if (!$util.isInteger(message.singularSint32))
                return "singularSint32: integer expected";
        if (message.optionalSint32 != null && message.hasOwnProperty("optionalSint32")) {
            properties._optionalSint32 = 1;
            if (!$util.isInteger(message.optionalSint32))
                return "optionalSint32: integer expected";
        }
        if (message.repeatedSint32 != null && message.hasOwnProperty("repeatedSint32")) {
            if (!Array.isArray(message.repeatedSint32))
                return "repeatedSint32: array expected";
            for (let i = 0; i < message.repeatedSint32.length; ++i)
                if (!$util.isInteger(message.repeatedSint32[i]))
                    return "repeatedSint32: integer[] expected";
        }
        if (message.singularSint64 != null && message.hasOwnProperty("singularSint64"))
            if (!$util.isInteger(message.singularSint64) && !(message.singularSint64 && $util.isInteger(message.singularSint64.low) && $util.isInteger(message.singularSint64.high)))
                return "singularSint64: integer|Long expected";
        if (message.optionalSint64 != null && message.hasOwnProperty("optionalSint64")) {
            properties._optionalSint64 = 1;
            if (!$util.isInteger(message.optionalSint64) && !(message.optionalSint64 && $util.isInteger(message.optionalSint64.low) && $util.isInteger(message.optionalSint64.high)))
                return "optionalSint64: integer|Long expected";
        }
        if (message.repeatedSint64 != null && message.hasOwnProperty("repeatedSint64")) {
            if (!Array.isArray(message.repeatedSint64))
                return "repeatedSint64: array expected";
            for (let i = 0; i < message.repeatedSint64.length; ++i)
                if (!$util.isInteger(message.repeatedSint64[i]) && !(message.repeatedSint64[i] && $util.isInteger(message.repeatedSint64[i].low) && $util.isInteger(message.repeatedSint64[i].high)))
                    return "repeatedSint64: integer|Long[] expected";
        }
        if (message.singularFixed32 != null && message.hasOwnProperty("singularFixed32"))
            if (!$util.isInteger(message.singularFixed32))
                return "singularFixed32: integer expected";
        if (message.optionalFixed32 != null && message.hasOwnProperty("optionalFixed32")) {
            properties._optionalFixed32 = 1;
            if (!$util.isInteger(message.optionalFixed32))
                return "optionalFixed32: integer expected";
        }
        if (message.repeatedFixed32 != null && message.hasOwnProperty("repeatedFixed32")) {
            if (!Array.isArray(message.repeatedFixed32))
                return "repeatedFixed32: array expected";
            for (let i = 0; i < message.repeatedFixed32.length; ++i)
                if (!$util.isInteger(message.repeatedFixed32[i]))
                    return "repeatedFixed32: integer[] expected";
        }
        if (message.singularFixed64 != null && message.hasOwnProperty("singularFixed64"))
            if (!$util.isInteger(message.singularFixed64) && !(message.singularFixed64 && $util.isInteger(message.singularFixed64.low) && $util.isInteger(message.singularFixed64.high)))
                return "singularFixed64: integer|Long expected";
        if (message.optionalFixed64 != null && message.hasOwnProperty("optionalFixed64")) {
            properties._optionalFixed64 = 1;
            if (!$util.isInteger(message.optionalFixed64) && !(message.optionalFixed64 && $util.isInteger(message.optionalFixed64.low) && $util.isInteger(message.optionalFixed64.high)))
                return "optionalFixed64: integer|Long expected";
        }
        if (message.repeatedFixed64 != null && message.hasOwnProperty("repeatedFixed64")) {
            if (!Array.isArray(message.repeatedFixed64))
                return "repeatedFixed64: array expected";
            for (let i = 0; i < message.repeatedFixed64.length; ++i)
                if (!$util.isInteger(message.repeatedFixed64[i]) && !(message.repeatedFixed64[i] && $util.isInteger(message.repeatedFixed64[i].low) && $util.isInteger(message.repeatedFixed64[i].high)))
                    return "repeatedFixed64: integer|Long[] expected";
        }
        if (message.singularSfixed32 != null && message.hasOwnProperty("singularSfixed32"))
            if (!$util.isInteger(message.singularSfixed32))
                return "singularSfixed32: integer expected";
        if (message.optionalSfixed32 != null && message.hasOwnProperty("optionalSfixed32")) {
            properties._optionalSfixed32 = 1;
            if (!$util.isInteger(message.optionalSfixed32))
                return "optionalSfixed32: integer expected";
        }
        if (message.repeatedSfixed32 != null && message.hasOwnProperty("repeatedSfixed32")) {
            if (!Array.isArray(message.repeatedSfixed32))
                return "repeatedSfixed32: array expected";
            for (let i = 0; i < message.repeatedSfixed32.length; ++i)
                if (!$util.isInteger(message.repeatedSfixed32[i]))
                    return "repeatedSfixed32: integer[] expected";
        }
        if (message.singularSfixed64 != null && message.hasOwnProperty("singularSfixed64"))
            if (!$util.isInteger(message.singularSfixed64) && !(message.singularSfixed64 && $util.isInteger(message.singularSfixed64.low) && $util.isInteger(message.singularSfixed64.high)))
                return "singularSfixed64: integer|Long expected";
        if (message.optionalSfixed64 != null && message.hasOwnProperty("optionalSfixed64")) {
            properties._optionalSfixed64 = 1;
            if (!$util.isInteger(message.optionalSfixed64) && !(message.optionalSfixed64 && $util.isInteger(message.optionalSfixed64.low) && $util.isInteger(message.optionalSfixed64.high)))
                return "optionalSfixed64: integer|Long expected";
        }
        if (message.repeatedSfixed64 != null && message.hasOwnProperty("repeatedSfixed64")) {
            if (!Array.isArray(message.repeatedSfixed64))
                return "repeatedSfixed64: array expected";
            for (let i = 0; i < message.repeatedSfixed64.length; ++i)
                if (!$util.isInteger(message.repeatedSfixed64[i]) && !(message.repeatedSfixed64[i] && $util.isInteger(message.repeatedSfixed64[i].low) && $util.isInteger(message.repeatedSfixed64[i].high)))
                    return "repeatedSfixed64: integer|Long[] expected";
        }
        if (message.singularFloat != null && message.hasOwnProperty("singularFloat"))
            if (typeof message.singularFloat !== "number")
                return "singularFloat: number expected";
        if (message.optionalFloat != null && message.hasOwnProperty("optionalFloat")) {
            properties._optionalFloat = 1;
            if (typeof message.optionalFloat !== "number")
                return "optionalFloat: number expected";
        }
        if (message.repeatedFloat != null && message.hasOwnProperty("repeatedFloat")) {
            if (!Array.isArray(message.repeatedFloat))
                return "repeatedFloat: array expected";
            for (let i = 0; i < message.repeatedFloat.length; ++i)
                if (typeof message.repeatedFloat[i] !== "number")
                    return "repeatedFloat: number[] expected";
        }
        if (message.singularDouble != null && message.hasOwnProperty("singularDouble"))
            if (typeof message.singularDouble !== "number")
                return "singularDouble: number expected";
        if (message.optionalDouble != null && message.hasOwnProperty("optionalDouble")) {
            properties._optionalDouble = 1;
            if (typeof message.optionalDouble !== "number")
                return "optionalDouble: number expected";
        }
        if (message.repeatedDouble != null && message.hasOwnProperty("repeatedDouble")) {
            if (!Array.isArray(message.repeatedDouble))
                return "repeatedDouble: array expected";
            for (let i = 0; i < message.repeatedDouble.length; ++i)
                if (typeof message.repeatedDouble[i] !== "number")
                    return "repeatedDouble: number[] expected";
        }
        if (message.singularBool != null && message.hasOwnProperty("singularBool"))
            if (typeof message.singularBool !== "boolean")
                return "singularBool: boolean expected";
        if (message.optionalBool != null && message.hasOwnProperty("optionalBool")) {
            properties._optionalBool = 1;
            if (typeof message.optionalBool !== "boolean")
                return "optionalBool: boolean expected";
        }
        if (message.repeatedBool != null && message.hasOwnProperty("repeatedBool")) {
            if (!Array.isArray(message.repeatedBool))
                return "repeatedBool: array expected";
            for (let i = 0; i < message.repeatedBool.length; ++i)
                if (typeof message.repeatedBool[i] !== "boolean")
                    return "repeatedBool: boolean[] expected";
        }
        if (message.singularString != null && message.hasOwnProperty("singularString"))
            if (!$util.isString(message.singularString))
                return "singularString: string expected";
        if (message.optionalString != null && message.hasOwnProperty("optionalString")) {
            properties._optionalString = 1;
            if (!$util.isString(message.optionalString))
                return "optionalString: string expected";
        }
        if (message.repeatedString != null && message.hasOwnProperty("repeatedString")) {
            if (!Array.isArray(message.repeatedString))
                return "repeatedString: array expected";
            for (let i = 0; i < message.repeatedString.length; ++i)
                if (!$util.isString(message.repeatedString[i]))
                    return "repeatedString: string[] expected";
        }
        if (message.singularBytes != null && message.hasOwnProperty("singularBytes"))
            if (!(message.singularBytes && typeof message.singularBytes.length === "number" || $util.isString(message.singularBytes)))
                return "singularBytes: buffer expected";
        if (message.optionalBytes != null && message.hasOwnProperty("optionalBytes")) {
            properties._optionalBytes = 1;
            if (!(message.optionalBytes && typeof message.optionalBytes.length === "number" || $util.isString(message.optionalBytes)))
                return "optionalBytes: buffer expected";
        }
        if (message.repeatedBytes != null && message.hasOwnProperty("repeatedBytes")) {
            if (!Array.isArray(message.repeatedBytes))
                return "repeatedBytes: array expected";
            for (let i = 0; i < message.repeatedBytes.length; ++i)
                if (!(message.repeatedBytes[i] && typeof message.repeatedBytes[i].length === "number" || $util.isString(message.repeatedBytes[i])))
                    return "repeatedBytes: buffer[] expected";
        }
        return null;
    };

    /**
     * Creates a simple_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof simple_test_pb3
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {simple_test_pb3} simple_test_pb3
     */
    simple_test_pb3.fromObject = function fromObject(object) {
        if (object instanceof $root.simple_test_pb3)
            return object;
        let message = new $root.simple_test_pb3();
        if (object.singularInt32 != null)
            message.singularInt32 = object.singularInt32 | 0;
        if (object.optionalInt32 != null)
            message.optionalInt32 = object.optionalInt32 | 0;
        if (object.repeatedInt32) {
            if (!Array.isArray(object.repeatedInt32))
                throw TypeError(".simple_test_pb3.repeatedInt32: array expected");
            message.repeatedInt32 = [];
            for (let i = 0; i < object.repeatedInt32.length; ++i)
                message.repeatedInt32[i] = object.repeatedInt32[i] | 0;
        }
        if (object.singularInt64 != null)
            if ($util.Long)
                (message.singularInt64 = $util.Long.fromValue(object.singularInt64)).unsigned = false;
            else if (typeof object.singularInt64 === "string")
                message.singularInt64 = parseInt(object.singularInt64, 10);
            else if (typeof object.singularInt64 === "number")
                message.singularInt64 = object.singularInt64;
            else if (typeof object.singularInt64 === "object")
                message.singularInt64 = new $util.LongBits(object.singularInt64.low >>> 0, object.singularInt64.high >>> 0).toNumber();
        if (object.optionalInt64 != null)
            if ($util.Long)
                (message.optionalInt64 = $util.Long.fromValue(object.optionalInt64)).unsigned = false;
            else if (typeof object.optionalInt64 === "string")
                message.optionalInt64 = parseInt(object.optionalInt64, 10);
            else if (typeof object.optionalInt64 === "number")
                message.optionalInt64 = object.optionalInt64;
            else if (typeof object.optionalInt64 === "object")
                message.optionalInt64 = new $util.LongBits(object.optionalInt64.low >>> 0, object.optionalInt64.high >>> 0).toNumber();
        if (object.repeatedInt64) {
            if (!Array.isArray(object.repeatedInt64))
                throw TypeError(".simple_test_pb3.repeatedInt64: array expected");
            message.repeatedInt64 = [];
            for (let i = 0; i < object.repeatedInt64.length; ++i)
                if ($util.Long)
                    (message.repeatedInt64[i] = $util.Long.fromValue(object.repeatedInt64[i])).unsigned = false;
                else if (typeof object.repeatedInt64[i] === "string")
                    message.repeatedInt64[i] = parseInt(object.repeatedInt64[i], 10);
                else if (typeof object.repeatedInt64[i] === "number")
                    message.repeatedInt64[i] = object.repeatedInt64[i];
                else if (typeof object.repeatedInt64[i] === "object")
                    message.repeatedInt64[i] = new $util.LongBits(object.repeatedInt64[i].low >>> 0, object.repeatedInt64[i].high >>> 0).toNumber();
        }
        if (object.singularUint32 != null)
            message.singularUint32 = object.singularUint32 >>> 0;
        if (object.optionalUint32 != null)
            message.optionalUint32 = object.optionalUint32 >>> 0;
        if (object.repeatedUint32) {
            if (!Array.isArray(object.repeatedUint32))
                throw TypeError(".simple_test_pb3.repeatedUint32: array expected");
            message.repeatedUint32 = [];
            for (let i = 0; i < object.repeatedUint32.length; ++i)
                message.repeatedUint32[i] = object.repeatedUint32[i] >>> 0;
        }
        if (object.singularUint64 != null)
            if ($util.Long)
                (message.singularUint64 = $util.Long.fromValue(object.singularUint64)).unsigned = true;
            else if (typeof object.singularUint64 === "string")
                message.singularUint64 = parseInt(object.singularUint64, 10);
            else if (typeof object.singularUint64 === "number")
                message.singularUint64 = object.singularUint64;
            else if (typeof object.singularUint64 === "object")
                message.singularUint64 = new $util.LongBits(object.singularUint64.low >>> 0, object.singularUint64.high >>> 0).toNumber(true);
        if (object.optionalUint64 != null)
            if ($util.Long)
                (message.optionalUint64 = $util.Long.fromValue(object.optionalUint64)).unsigned = true;
            else if (typeof object.optionalUint64 === "string")
                message.optionalUint64 = parseInt(object.optionalUint64, 10);
            else if (typeof object.optionalUint64 === "number")
                message.optionalUint64 = object.optionalUint64;
            else if (typeof object.optionalUint64 === "object")
                message.optionalUint64 = new $util.LongBits(object.optionalUint64.low >>> 0, object.optionalUint64.high >>> 0).toNumber(true);
        if (object.repeatedUint64) {
            if (!Array.isArray(object.repeatedUint64))
                throw TypeError(".simple_test_pb3.repeatedUint64: array expected");
            message.repeatedUint64 = [];
            for (let i = 0; i < object.repeatedUint64.length; ++i)
                if ($util.Long)
                    (message.repeatedUint64[i] = $util.Long.fromValue(object.repeatedUint64[i])).unsigned = true;
                else if (typeof object.repeatedUint64[i] === "string")
                    message.repeatedUint64[i] = parseInt(object.repeatedUint64[i], 10);
                else if (typeof object.repeatedUint64[i] === "number")
                    message.repeatedUint64[i] = object.repeatedUint64[i];
                else if (typeof object.repeatedUint64[i] === "object")
                    message.repeatedUint64[i] = new $util.LongBits(object.repeatedUint64[i].low >>> 0, object.repeatedUint64[i].high >>> 0).toNumber(true);
        }
        if (object.singularSint32 != null)
            message.singularSint32 = object.singularSint32 | 0;
        if (object.optionalSint32 != null)
            message.optionalSint32 = object.optionalSint32 | 0;
        if (object.repeatedSint32) {
            if (!Array.isArray(object.repeatedSint32))
                throw TypeError(".simple_test_pb3.repeatedSint32: array expected");
            message.repeatedSint32 = [];
            for (let i = 0; i < object.repeatedSint32.length; ++i)
                message.repeatedSint32[i] = object.repeatedSint32[i] | 0;
        }
        if (object.singularSint64 != null)
            if ($util.Long)
                (message.singularSint64 = $util.Long.fromValue(object.singularSint64)).unsigned = false;
            else if (typeof object.singularSint64 === "string")
                message.singularSint64 = parseInt(object.singularSint64, 10);
            else if (typeof object.singularSint64 === "number")
                message.singularSint64 = object.singularSint64;
            else if (typeof object.singularSint64 === "object")
                message.singularSint64 = new $util.LongBits(object.singularSint64.low >>> 0, object.singularSint64.high >>> 0).toNumber();
        if (object.optionalSint64 != null)
            if ($util.Long)
                (message.optionalSint64 = $util.Long.fromValue(object.optionalSint64)).unsigned = false;
            else if (typeof object.optionalSint64 === "string")
                message.optionalSint64 = parseInt(object.optionalSint64, 10);
            else if (typeof object.optionalSint64 === "number")
                message.optionalSint64 = object.optionalSint64;
            else if (typeof object.optionalSint64 === "object")
                message.optionalSint64 = new $util.LongBits(object.optionalSint64.low >>> 0, object.optionalSint64.high >>> 0).toNumber();
        if (object.repeatedSint64) {
            if (!Array.isArray(object.repeatedSint64))
                throw TypeError(".simple_test_pb3.repeatedSint64: array expected");
            message.repeatedSint64 = [];
            for (let i = 0; i < object.repeatedSint64.length; ++i)
                if ($util.Long)
                    (message.repeatedSint64[i] = $util.Long.fromValue(object.repeatedSint64[i])).unsigned = false;
                else if (typeof object.repeatedSint64[i] === "string")
                    message.repeatedSint64[i] = parseInt(object.repeatedSint64[i], 10);
                else if (typeof object.repeatedSint64[i] === "number")
                    message.repeatedSint64[i] = object.repeatedSint64[i];
                else if (typeof object.repeatedSint64[i] === "object")
                    message.repeatedSint64[i] = new $util.LongBits(object.repeatedSint64[i].low >>> 0, object.repeatedSint64[i].high >>> 0).toNumber();
        }
        if (object.singularFixed32 != null)
            message.singularFixed32 = object.singularFixed32 >>> 0;
        if (object.optionalFixed32 != null)
            message.optionalFixed32 = object.optionalFixed32 >>> 0;
        if (object.repeatedFixed32) {
            if (!Array.isArray(object.repeatedFixed32))
                throw TypeError(".simple_test_pb3.repeatedFixed32: array expected");
            message.repeatedFixed32 = [];
            for (let i = 0; i < object.repeatedFixed32.length; ++i)
                message.repeatedFixed32[i] = object.repeatedFixed32[i] >>> 0;
        }
        if (object.singularFixed64 != null)
            if ($util.Long)
                (message.singularFixed64 = $util.Long.fromValue(object.singularFixed64)).unsigned = false;
            else if (typeof object.singularFixed64 === "string")
                message.singularFixed64 = parseInt(object.singularFixed64, 10);
            else if (typeof object.singularFixed64 === "number")
                message.singularFixed64 = object.singularFixed64;
            else if (typeof object.singularFixed64 === "object")
                message.singularFixed64 = new $util.LongBits(object.singularFixed64.low >>> 0, object.singularFixed64.high >>> 0).toNumber();
        if (object.optionalFixed64 != null)
            if ($util.Long)
                (message.optionalFixed64 = $util.Long.fromValue(object.optionalFixed64)).unsigned = false;
            else if (typeof object.optionalFixed64 === "string")
                message.optionalFixed64 = parseInt(object.optionalFixed64, 10);
            else if (typeof object.optionalFixed64 === "number")
                message.optionalFixed64 = object.optionalFixed64;
            else if (typeof object.optionalFixed64 === "object")
                message.optionalFixed64 = new $util.LongBits(object.optionalFixed64.low >>> 0, object.optionalFixed64.high >>> 0).toNumber();
        if (object.repeatedFixed64) {
            if (!Array.isArray(object.repeatedFixed64))
                throw TypeError(".simple_test_pb3.repeatedFixed64: array expected");
            message.repeatedFixed64 = [];
            for (let i = 0; i < object.repeatedFixed64.length; ++i)
                if ($util.Long)
                    (message.repeatedFixed64[i] = $util.Long.fromValue(object.repeatedFixed64[i])).unsigned = false;
                else if (typeof object.repeatedFixed64[i] === "string")
                    message.repeatedFixed64[i] = parseInt(object.repeatedFixed64[i], 10);
                else if (typeof object.repeatedFixed64[i] === "number")
                    message.repeatedFixed64[i] = object.repeatedFixed64[i];
                else if (typeof object.repeatedFixed64[i] === "object")
                    message.repeatedFixed64[i] = new $util.LongBits(object.repeatedFixed64[i].low >>> 0, object.repeatedFixed64[i].high >>> 0).toNumber();
        }
        if (object.singularSfixed32 != null)
            message.singularSfixed32 = object.singularSfixed32 | 0;
        if (object.optionalSfixed32 != null)
            message.optionalSfixed32 = object.optionalSfixed32 | 0;
        if (object.repeatedSfixed32) {
            if (!Array.isArray(object.repeatedSfixed32))
                throw TypeError(".simple_test_pb3.repeatedSfixed32: array expected");
            message.repeatedSfixed32 = [];
            for (let i = 0; i < object.repeatedSfixed32.length; ++i)
                message.repeatedSfixed32[i] = object.repeatedSfixed32[i] | 0;
        }
        if (object.singularSfixed64 != null)
            if ($util.Long)
                (message.singularSfixed64 = $util.Long.fromValue(object.singularSfixed64)).unsigned = false;
            else if (typeof object.singularSfixed64 === "string")
                message.singularSfixed64 = parseInt(object.singularSfixed64, 10);
            else if (typeof object.singularSfixed64 === "number")
                message.singularSfixed64 = object.singularSfixed64;
            else if (typeof object.singularSfixed64 === "object")
                message.singularSfixed64 = new $util.LongBits(object.singularSfixed64.low >>> 0, object.singularSfixed64.high >>> 0).toNumber();
        if (object.optionalSfixed64 != null)
            if ($util.Long)
                (message.optionalSfixed64 = $util.Long.fromValue(object.optionalSfixed64)).unsigned = false;
            else if (typeof object.optionalSfixed64 === "string")
                message.optionalSfixed64 = parseInt(object.optionalSfixed64, 10);
            else if (typeof object.optionalSfixed64 === "number")
                message.optionalSfixed64 = object.optionalSfixed64;
            else if (typeof object.optionalSfixed64 === "object")
                message.optionalSfixed64 = new $util.LongBits(object.optionalSfixed64.low >>> 0, object.optionalSfixed64.high >>> 0).toNumber();
        if (object.repeatedSfixed64) {
            if (!Array.isArray(object.repeatedSfixed64))
                throw TypeError(".simple_test_pb3.repeatedSfixed64: array expected");
            message.repeatedSfixed64 = [];
            for (let i = 0; i < object.repeatedSfixed64.length; ++i)
                if ($util.Long)
                    (message.repeatedSfixed64[i] = $util.Long.fromValue(object.repeatedSfixed64[i])).unsigned = false;
                else if (typeof object.repeatedSfixed64[i] === "string")
                    message.repeatedSfixed64[i] = parseInt(object.repeatedSfixed64[i], 10);
                else if (typeof object.repeatedSfixed64[i] === "number")
                    message.repeatedSfixed64[i] = object.repeatedSfixed64[i];
                else if (typeof object.repeatedSfixed64[i] === "object")
                    message.repeatedSfixed64[i] = new $util.LongBits(object.repeatedSfixed64[i].low >>> 0, object.repeatedSfixed64[i].high >>> 0).toNumber();
        }
        if (object.singularFloat != null)
            message.singularFloat = Number(object.singularFloat);
        if (object.optionalFloat != null)
            message.optionalFloat = Number(object.optionalFloat);
        if (object.repeatedFloat) {
            if (!Array.isArray(object.repeatedFloat))
                throw TypeError(".simple_test_pb3.repeatedFloat: array expected");
            message.repeatedFloat = [];
            for (let i = 0; i < object.repeatedFloat.length; ++i)
                message.repeatedFloat[i] = Number(object.repeatedFloat[i]);
        }
        if (object.singularDouble != null)
            message.singularDouble = Number(object.singularDouble);
        if (object.optionalDouble != null)
            message.optionalDouble = Number(object.optionalDouble);
        if (object.repeatedDouble) {
            if (!Array.isArray(object.repeatedDouble))
                throw TypeError(".simple_test_pb3.repeatedDouble: array expected");
            message.repeatedDouble = [];
            for (let i = 0; i < object.repeatedDouble.length; ++i)
                message.repeatedDouble[i] = Number(object.repeatedDouble[i]);
        }
        if (object.singularBool != null)
            message.singularBool = Boolean(object.singularBool);
        if (object.optionalBool != null)
            message.optionalBool = Boolean(object.optionalBool);
        if (object.repeatedBool) {
            if (!Array.isArray(object.repeatedBool))
                throw TypeError(".simple_test_pb3.repeatedBool: array expected");
            message.repeatedBool = [];
            for (let i = 0; i < object.repeatedBool.length; ++i)
                message.repeatedBool[i] = Boolean(object.repeatedBool[i]);
        }
        if (object.singularString != null)
            message.singularString = String(object.singularString);
        if (object.optionalString != null)
            message.optionalString = String(object.optionalString);
        if (object.repeatedString) {
            if (!Array.isArray(object.repeatedString))
                throw TypeError(".simple_test_pb3.repeatedString: array expected");
            message.repeatedString = [];
            for (let i = 0; i < object.repeatedString.length; ++i)
                message.repeatedString[i] = String(object.repeatedString[i]);
        }
        if (object.singularBytes != null)
            if (typeof object.singularBytes === "string")
                $util.base64.decode(object.singularBytes, message.singularBytes = $util.newBuffer($util.base64.length(object.singularBytes)), 0);
            else if (object.singularBytes.length >= 0)
                message.singularBytes = object.singularBytes;
        if (object.optionalBytes != null)
            if (typeof object.optionalBytes === "string")
                $util.base64.decode(object.optionalBytes, message.optionalBytes = $util.newBuffer($util.base64.length(object.optionalBytes)), 0);
            else if (object.optionalBytes.length >= 0)
                message.optionalBytes = object.optionalBytes;
        if (object.repeatedBytes) {
            if (!Array.isArray(object.repeatedBytes))
                throw TypeError(".simple_test_pb3.repeatedBytes: array expected");
            message.repeatedBytes = [];
            for (let i = 0; i < object.repeatedBytes.length; ++i)
                if (typeof object.repeatedBytes[i] === "string")
                    $util.base64.decode(object.repeatedBytes[i], message.repeatedBytes[i] = $util.newBuffer($util.base64.length(object.repeatedBytes[i])), 0);
                else if (object.repeatedBytes[i].length >= 0)
                    message.repeatedBytes[i] = object.repeatedBytes[i];
        }
        return message;
    };

    /**
     * Creates a plain object from a simple_test_pb3 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof simple_test_pb3
     * @static
     * @param {simple_test_pb3} message simple_test_pb3
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    simple_test_pb3.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.arrays || options.defaults) {
            object.repeatedInt32 = [];
            object.repeatedInt64 = [];
            object.repeatedUint32 = [];
            object.repeatedUint64 = [];
            object.repeatedSint32 = [];
            object.repeatedSint64 = [];
            object.repeatedFixed32 = [];
            object.repeatedFixed64 = [];
            object.repeatedSfixed32 = [];
            object.repeatedSfixed64 = [];
            object.repeatedFloat = [];
            object.repeatedDouble = [];
            object.repeatedBool = [];
            object.repeatedString = [];
            object.repeatedBytes = [];
        }
        if (options.defaults) {
            object.singularInt32 = 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.singularInt64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.singularInt64 = options.longs === String ? "0" : 0;
            object.singularUint32 = 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, true);
                object.singularUint64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.singularUint64 = options.longs === String ? "0" : 0;
            object.singularSint32 = 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.singularSint64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.singularSint64 = options.longs === String ? "0" : 0;
            object.singularFixed32 = 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.singularFixed64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.singularFixed64 = options.longs === String ? "0" : 0;
            object.singularSfixed32 = 0;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.singularSfixed64 = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.singularSfixed64 = options.longs === String ? "0" : 0;
            object.singularFloat = 0;
            object.singularDouble = 0;
            object.singularBool = false;
            object.singularString = "";
            if (options.bytes === String)
                object.singularBytes = "";
            else {
                object.singularBytes = [];
                if (options.bytes !== Array)
                    object.singularBytes = $util.newBuffer(object.singularBytes);
            }
        }
        if (message.singularInt32 != null && message.hasOwnProperty("singularInt32"))
            object.singularInt32 = message.singularInt32;
        if (message.optionalInt32 != null && message.hasOwnProperty("optionalInt32")) {
            object.optionalInt32 = message.optionalInt32;
            if (options.oneofs)
                object._optionalInt32 = "optionalInt32";
        }
        if (message.repeatedInt32 && message.repeatedInt32.length) {
            object.repeatedInt32 = [];
            for (let j = 0; j < message.repeatedInt32.length; ++j)
                object.repeatedInt32[j] = message.repeatedInt32[j];
        }
        if (message.singularInt64 != null && message.hasOwnProperty("singularInt64"))
            if (typeof message.singularInt64 === "number")
                object.singularInt64 = options.longs === String ? String(message.singularInt64) : message.singularInt64;
            else
                object.singularInt64 = options.longs === String ? $util.Long.prototype.toString.call(message.singularInt64) : options.longs === Number ? new $util.LongBits(message.singularInt64.low >>> 0, message.singularInt64.high >>> 0).toNumber() : message.singularInt64;
        if (message.optionalInt64 != null && message.hasOwnProperty("optionalInt64")) {
            if (typeof message.optionalInt64 === "number")
                object.optionalInt64 = options.longs === String ? String(message.optionalInt64) : message.optionalInt64;
            else
                object.optionalInt64 = options.longs === String ? $util.Long.prototype.toString.call(message.optionalInt64) : options.longs === Number ? new $util.LongBits(message.optionalInt64.low >>> 0, message.optionalInt64.high >>> 0).toNumber() : message.optionalInt64;
            if (options.oneofs)
                object._optionalInt64 = "optionalInt64";
        }
        if (message.repeatedInt64 && message.repeatedInt64.length) {
            object.repeatedInt64 = [];
            for (let j = 0; j < message.repeatedInt64.length; ++j)
                if (typeof message.repeatedInt64[j] === "number")
                    object.repeatedInt64[j] = options.longs === String ? String(message.repeatedInt64[j]) : message.repeatedInt64[j];
                else
                    object.repeatedInt64[j] = options.longs === String ? $util.Long.prototype.toString.call(message.repeatedInt64[j]) : options.longs === Number ? new $util.LongBits(message.repeatedInt64[j].low >>> 0, message.repeatedInt64[j].high >>> 0).toNumber() : message.repeatedInt64[j];
        }
        if (message.singularUint32 != null && message.hasOwnProperty("singularUint32"))
            object.singularUint32 = message.singularUint32;
        if (message.optionalUint32 != null && message.hasOwnProperty("optionalUint32")) {
            object.optionalUint32 = message.optionalUint32;
            if (options.oneofs)
                object._optionalUint32 = "optionalUint32";
        }
        if (message.repeatedUint32 && message.repeatedUint32.length) {
            object.repeatedUint32 = [];
            for (let j = 0; j < message.repeatedUint32.length; ++j)
                object.repeatedUint32[j] = message.repeatedUint32[j];
        }
        if (message.singularUint64 != null && message.hasOwnProperty("singularUint64"))
            if (typeof message.singularUint64 === "number")
                object.singularUint64 = options.longs === String ? String(message.singularUint64) : message.singularUint64;
            else
                object.singularUint64 = options.longs === String ? $util.Long.prototype.toString.call(message.singularUint64) : options.longs === Number ? new $util.LongBits(message.singularUint64.low >>> 0, message.singularUint64.high >>> 0).toNumber(true) : message.singularUint64;
        if (message.optionalUint64 != null && message.hasOwnProperty("optionalUint64")) {
            if (typeof message.optionalUint64 === "number")
                object.optionalUint64 = options.longs === String ? String(message.optionalUint64) : message.optionalUint64;
            else
                object.optionalUint64 = options.longs === String ? $util.Long.prototype.toString.call(message.optionalUint64) : options.longs === Number ? new $util.LongBits(message.optionalUint64.low >>> 0, message.optionalUint64.high >>> 0).toNumber(true) : message.optionalUint64;
            if (options.oneofs)
                object._optionalUint64 = "optionalUint64";
        }
        if (message.repeatedUint64 && message.repeatedUint64.length) {
            object.repeatedUint64 = [];
            for (let j = 0; j < message.repeatedUint64.length; ++j)
                if (typeof message.repeatedUint64[j] === "number")
                    object.repeatedUint64[j] = options.longs === String ? String(message.repeatedUint64[j]) : message.repeatedUint64[j];
                else
                    object.repeatedUint64[j] = options.longs === String ? $util.Long.prototype.toString.call(message.repeatedUint64[j]) : options.longs === Number ? new $util.LongBits(message.repeatedUint64[j].low >>> 0, message.repeatedUint64[j].high >>> 0).toNumber(true) : message.repeatedUint64[j];
        }
        if (message.singularSint32 != null && message.hasOwnProperty("singularSint32"))
            object.singularSint32 = message.singularSint32;
        if (message.optionalSint32 != null && message.hasOwnProperty("optionalSint32")) {
            object.optionalSint32 = message.optionalSint32;
            if (options.oneofs)
                object._optionalSint32 = "optionalSint32";
        }
        if (message.repeatedSint32 && message.repeatedSint32.length) {
            object.repeatedSint32 = [];
            for (let j = 0; j < message.repeatedSint32.length; ++j)
                object.repeatedSint32[j] = message.repeatedSint32[j];
        }
        if (message.singularSint64 != null && message.hasOwnProperty("singularSint64"))
            if (typeof message.singularSint64 === "number")
                object.singularSint64 = options.longs === String ? String(message.singularSint64) : message.singularSint64;
            else
                object.singularSint64 = options.longs === String ? $util.Long.prototype.toString.call(message.singularSint64) : options.longs === Number ? new $util.LongBits(message.singularSint64.low >>> 0, message.singularSint64.high >>> 0).toNumber() : message.singularSint64;
        if (message.optionalSint64 != null && message.hasOwnProperty("optionalSint64")) {
            if (typeof message.optionalSint64 === "number")
                object.optionalSint64 = options.longs === String ? String(message.optionalSint64) : message.optionalSint64;
            else
                object.optionalSint64 = options.longs === String ? $util.Long.prototype.toString.call(message.optionalSint64) : options.longs === Number ? new $util.LongBits(message.optionalSint64.low >>> 0, message.optionalSint64.high >>> 0).toNumber() : message.optionalSint64;
            if (options.oneofs)
                object._optionalSint64 = "optionalSint64";
        }
        if (message.repeatedSint64 && message.repeatedSint64.length) {
            object.repeatedSint64 = [];
            for (let j = 0; j < message.repeatedSint64.length; ++j)
                if (typeof message.repeatedSint64[j] === "number")
                    object.repeatedSint64[j] = options.longs === String ? String(message.repeatedSint64[j]) : message.repeatedSint64[j];
                else
                    object.repeatedSint64[j] = options.longs === String ? $util.Long.prototype.toString.call(message.repeatedSint64[j]) : options.longs === Number ? new $util.LongBits(message.repeatedSint64[j].low >>> 0, message.repeatedSint64[j].high >>> 0).toNumber() : message.repeatedSint64[j];
        }
        if (message.singularFixed32 != null && message.hasOwnProperty("singularFixed32"))
            object.singularFixed32 = message.singularFixed32;
        if (message.optionalFixed32 != null && message.hasOwnProperty("optionalFixed32")) {
            object.optionalFixed32 = message.optionalFixed32;
            if (options.oneofs)
                object._optionalFixed32 = "optionalFixed32";
        }
        if (message.repeatedFixed32 && message.repeatedFixed32.length) {
            object.repeatedFixed32 = [];
            for (let j = 0; j < message.repeatedFixed32.length; ++j)
                object.repeatedFixed32[j] = message.repeatedFixed32[j];
        }
        if (message.singularFixed64 != null && message.hasOwnProperty("singularFixed64"))
            if (typeof message.singularFixed64 === "number")
                object.singularFixed64 = options.longs === String ? String(message.singularFixed64) : message.singularFixed64;
            else
                object.singularFixed64 = options.longs === String ? $util.Long.prototype.toString.call(message.singularFixed64) : options.longs === Number ? new $util.LongBits(message.singularFixed64.low >>> 0, message.singularFixed64.high >>> 0).toNumber() : message.singularFixed64;
        if (message.optionalFixed64 != null && message.hasOwnProperty("optionalFixed64")) {
            if (typeof message.optionalFixed64 === "number")
                object.optionalFixed64 = options.longs === String ? String(message.optionalFixed64) : message.optionalFixed64;
            else
                object.optionalFixed64 = options.longs === String ? $util.Long.prototype.toString.call(message.optionalFixed64) : options.longs === Number ? new $util.LongBits(message.optionalFixed64.low >>> 0, message.optionalFixed64.high >>> 0).toNumber() : message.optionalFixed64;
            if (options.oneofs)
                object._optionalFixed64 = "optionalFixed64";
        }
        if (message.repeatedFixed64 && message.repeatedFixed64.length) {
            object.repeatedFixed64 = [];
            for (let j = 0; j < message.repeatedFixed64.length; ++j)
                if (typeof message.repeatedFixed64[j] === "number")
                    object.repeatedFixed64[j] = options.longs === String ? String(message.repeatedFixed64[j]) : message.repeatedFixed64[j];
                else
                    object.repeatedFixed64[j] = options.longs === String ? $util.Long.prototype.toString.call(message.repeatedFixed64[j]) : options.longs === Number ? new $util.LongBits(message.repeatedFixed64[j].low >>> 0, message.repeatedFixed64[j].high >>> 0).toNumber() : message.repeatedFixed64[j];
        }
        if (message.singularSfixed32 != null && message.hasOwnProperty("singularSfixed32"))
            object.singularSfixed32 = message.singularSfixed32;
        if (message.optionalSfixed32 != null && message.hasOwnProperty("optionalSfixed32")) {
            object.optionalSfixed32 = message.optionalSfixed32;
            if (options.oneofs)
                object._optionalSfixed32 = "optionalSfixed32";
        }
        if (message.repeatedSfixed32 && message.repeatedSfixed32.length) {
            object.repeatedSfixed32 = [];
            for (let j = 0; j < message.repeatedSfixed32.length; ++j)
                object.repeatedSfixed32[j] = message.repeatedSfixed32[j];
        }
        if (message.singularSfixed64 != null && message.hasOwnProperty("singularSfixed64"))
            if (typeof message.singularSfixed64 === "number")
                object.singularSfixed64 = options.longs === String ? String(message.singularSfixed64) : message.singularSfixed64;
            else
                object.singularSfixed64 = options.longs === String ? $util.Long.prototype.toString.call(message.singularSfixed64) : options.longs === Number ? new $util.LongBits(message.singularSfixed64.low >>> 0, message.singularSfixed64.high >>> 0).toNumber() : message.singularSfixed64;
        if (message.optionalSfixed64 != null && message.hasOwnProperty("optionalSfixed64")) {
            if (typeof message.optionalSfixed64 === "number")
                object.optionalSfixed64 = options.longs === String ? String(message.optionalSfixed64) : message.optionalSfixed64;
            else
                object.optionalSfixed64 = options.longs === String ? $util.Long.prototype.toString.call(message.optionalSfixed64) : options.longs === Number ? new $util.LongBits(message.optionalSfixed64.low >>> 0, message.optionalSfixed64.high >>> 0).toNumber() : message.optionalSfixed64;
            if (options.oneofs)
                object._optionalSfixed64 = "optionalSfixed64";
        }
        if (message.repeatedSfixed64 && message.repeatedSfixed64.length) {
            object.repeatedSfixed64 = [];
            for (let j = 0; j < message.repeatedSfixed64.length; ++j)
                if (typeof message.repeatedSfixed64[j] === "number")
                    object.repeatedSfixed64[j] = options.longs === String ? String(message.repeatedSfixed64[j]) : message.repeatedSfixed64[j];
                else
                    object.repeatedSfixed64[j] = options.longs === String ? $util.Long.prototype.toString.call(message.repeatedSfixed64[j]) : options.longs === Number ? new $util.LongBits(message.repeatedSfixed64[j].low >>> 0, message.repeatedSfixed64[j].high >>> 0).toNumber() : message.repeatedSfixed64[j];
        }
        if (message.singularFloat != null && message.hasOwnProperty("singularFloat"))
            object.singularFloat = options.json && !isFinite(message.singularFloat) ? String(message.singularFloat) : message.singularFloat;
        if (message.optionalFloat != null && message.hasOwnProperty("optionalFloat")) {
            object.optionalFloat = options.json && !isFinite(message.optionalFloat) ? String(message.optionalFloat) : message.optionalFloat;
            if (options.oneofs)
                object._optionalFloat = "optionalFloat";
        }
        if (message.repeatedFloat && message.repeatedFloat.length) {
            object.repeatedFloat = [];
            for (let j = 0; j < message.repeatedFloat.length; ++j)
                object.repeatedFloat[j] = options.json && !isFinite(message.repeatedFloat[j]) ? String(message.repeatedFloat[j]) : message.repeatedFloat[j];
        }
        if (message.singularDouble != null && message.hasOwnProperty("singularDouble"))
            object.singularDouble = options.json && !isFinite(message.singularDouble) ? String(message.singularDouble) : message.singularDouble;
        if (message.optionalDouble != null && message.hasOwnProperty("optionalDouble")) {
            object.optionalDouble = options.json && !isFinite(message.optionalDouble) ? String(message.optionalDouble) : message.optionalDouble;
            if (options.oneofs)
                object._optionalDouble = "optionalDouble";
        }
        if (message.repeatedDouble && message.repeatedDouble.length) {
            object.repeatedDouble = [];
            for (let j = 0; j < message.repeatedDouble.length; ++j)
                object.repeatedDouble[j] = options.json && !isFinite(message.repeatedDouble[j]) ? String(message.repeatedDouble[j]) : message.repeatedDouble[j];
        }
        if (message.singularBool != null && message.hasOwnProperty("singularBool"))
            object.singularBool = message.singularBool;
        if (message.optionalBool != null && message.hasOwnProperty("optionalBool")) {
            object.optionalBool = message.optionalBool;
            if (options.oneofs)
                object._optionalBool = "optionalBool";
        }
        if (message.repeatedBool && message.repeatedBool.length) {
            object.repeatedBool = [];
            for (let j = 0; j < message.repeatedBool.length; ++j)
                object.repeatedBool[j] = message.repeatedBool[j];
        }
        if (message.singularString != null && message.hasOwnProperty("singularString"))
            object.singularString = message.singularString;
        if (message.optionalString != null && message.hasOwnProperty("optionalString")) {
            object.optionalString = message.optionalString;
            if (options.oneofs)
                object._optionalString = "optionalString";
        }
        if (message.repeatedString && message.repeatedString.length) {
            object.repeatedString = [];
            for (let j = 0; j < message.repeatedString.length; ++j)
                object.repeatedString[j] = message.repeatedString[j];
        }
        if (message.singularBytes != null && message.hasOwnProperty("singularBytes"))
            object.singularBytes = options.bytes === String ? $util.base64.encode(message.singularBytes, 0, message.singularBytes.length) : options.bytes === Array ? Array.prototype.slice.call(message.singularBytes) : message.singularBytes;
        if (message.optionalBytes != null && message.hasOwnProperty("optionalBytes")) {
            object.optionalBytes = options.bytes === String ? $util.base64.encode(message.optionalBytes, 0, message.optionalBytes.length) : options.bytes === Array ? Array.prototype.slice.call(message.optionalBytes) : message.optionalBytes;
            if (options.oneofs)
                object._optionalBytes = "optionalBytes";
        }
        if (message.repeatedBytes && message.repeatedBytes.length) {
            object.repeatedBytes = [];
            for (let j = 0; j < message.repeatedBytes.length; ++j)
                object.repeatedBytes[j] = options.bytes === String ? $util.base64.encode(message.repeatedBytes[j], 0, message.repeatedBytes[j].length) : options.bytes === Array ? Array.prototype.slice.call(message.repeatedBytes[j]) : message.repeatedBytes[j];
        }
        return object;
    };

    /**
     * Converts this simple_test_pb3 to JSON.
     * @function toJSON
     * @memberof simple_test_pb3
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    simple_test_pb3.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for simple_test_pb3
     * @function getTypeUrl
     * @memberof simple_test_pb3
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    simple_test_pb3.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/simple_test_pb3";
    };

    return simple_test_pb3;
})();

/**
 * singular_test_pb3_enum enum.
 * @exports singular_test_pb3_enum
 * @enum {number}
 * @property {number} SINGULAR_TEST_PB3_UNKNOWN=0 SINGULAR_TEST_PB3_UNKNOWN value
 * @property {number} SINGULAR_TEST_PB3_ACTIVE=1 SINGULAR_TEST_PB3_ACTIVE value
 * @property {number} SINGULAR_TEST_PB3_INACTIVE=2 SINGULAR_TEST_PB3_INACTIVE value
 */
export const singular_test_pb3_enum = $root.singular_test_pb3_enum = (() => {
    const valuesById = {}, values = Object.create(valuesById);
    values[valuesById[0] = "SINGULAR_TEST_PB3_UNKNOWN"] = 0;
    values[valuesById[1] = "SINGULAR_TEST_PB3_ACTIVE"] = 1;
    values[valuesById[2] = "SINGULAR_TEST_PB3_INACTIVE"] = 2;
    return values;
})();

export const singular_test_pb3_message = $root.singular_test_pb3_message = (() => {

    /**
     * Properties of a singular_test_pb3_message.
     * @exports Isingular_test_pb3_message
     * @interface Isingular_test_pb3_message
     * @property {string|null} [content] singular_test_pb3_message content
     */

    /**
     * Constructs a new singular_test_pb3_message.
     * @exports singular_test_pb3_message
     * @classdesc Represents a singular_test_pb3_message.
     * @implements Isingular_test_pb3_message
     * @constructor
     * @param {Isingular_test_pb3_message=} [properties] Properties to set
     */
    function singular_test_pb3_message(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * singular_test_pb3_message content.
     * @member {string} content
     * @memberof singular_test_pb3_message
     * @instance
     */
    singular_test_pb3_message.prototype.content = "";

    /**
     * Creates a new singular_test_pb3_message instance using the specified properties.
     * @function create
     * @memberof singular_test_pb3_message
     * @static
     * @param {Isingular_test_pb3_message=} [properties] Properties to set
     * @returns {singular_test_pb3_message} singular_test_pb3_message instance
     */
    singular_test_pb3_message.create = function create(properties) {
        return new singular_test_pb3_message(properties);
    };

    /**
     * Encodes the specified singular_test_pb3_message message. Does not implicitly {@link singular_test_pb3_message.verify|verify} messages.
     * @function encode
     * @memberof singular_test_pb3_message
     * @static
     * @param {Isingular_test_pb3_message} message singular_test_pb3_message message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    singular_test_pb3_message.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.content != null && Object.hasOwnProperty.call(message, "content"))
            writer.uint32(/* id 1, wireType 2 =*/10).string(message.content);
        return writer;
    };

    /**
     * Encodes the specified singular_test_pb3_message message, length delimited. Does not implicitly {@link singular_test_pb3_message.verify|verify} messages.
     * @function encodeDelimited
     * @memberof singular_test_pb3_message
     * @static
     * @param {Isingular_test_pb3_message} message singular_test_pb3_message message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    singular_test_pb3_message.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a singular_test_pb3_message message from the specified reader or buffer.
     * @function decode
     * @memberof singular_test_pb3_message
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {singular_test_pb3_message} singular_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    singular_test_pb3_message.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.singular_test_pb3_message();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.content = reader.string();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes a singular_test_pb3_message message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof singular_test_pb3_message
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {singular_test_pb3_message} singular_test_pb3_message
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    singular_test_pb3_message.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a singular_test_pb3_message message.
     * @function verify
     * @memberof singular_test_pb3_message
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    singular_test_pb3_message.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.content != null && message.hasOwnProperty("content"))
            if (!$util.isString(message.content))
                return "content: string expected";
        return null;
    };

    /**
     * Creates a singular_test_pb3_message message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof singular_test_pb3_message
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {singular_test_pb3_message} singular_test_pb3_message
     */
    singular_test_pb3_message.fromObject = function fromObject(object) {
        if (object instanceof $root.singular_test_pb3_message)
            return object;
        let message = new $root.singular_test_pb3_message();
        if (object.content != null)
            message.content = String(object.content);
        return message;
    };

    /**
     * Creates a plain object from a singular_test_pb3_message message. Also converts values to other types if specified.
     * @function toObject
     * @memberof singular_test_pb3_message
     * @static
     * @param {singular_test_pb3_message} message singular_test_pb3_message
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    singular_test_pb3_message.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults)
            object.content = "";
        if (message.content != null && message.hasOwnProperty("content"))
            object.content = message.content;
        return object;
    };

    /**
     * Converts this singular_test_pb3_message to JSON.
     * @function toJSON
     * @memberof singular_test_pb3_message
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    singular_test_pb3_message.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for singular_test_pb3_message
     * @function getTypeUrl
     * @memberof singular_test_pb3_message
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    singular_test_pb3_message.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/singular_test_pb3_message";
    };

    return singular_test_pb3_message;
})();

export const singular_test_pb3 = $root.singular_test_pb3 = (() => {

    /**
     * Properties of a singular_test_pb3.
     * @exports Isingular_test_pb3
     * @interface Isingular_test_pb3
     * @property {string|null} [singularStringNoDefault] singular_test_pb3 singularStringNoDefault
     * @property {Uint8Array|null} [singularBytesNoDefault] singular_test_pb3 singularBytesNoDefault
     * @property {singular_test_pb3_enum|null} [singularEnumNoDefault] singular_test_pb3 singularEnumNoDefault
     * @property {Isingular_test_pb3_message|null} [singularMessage] singular_test_pb3 singularMessage
     * @property {number|Long|null} [singularInt64NoDefault] singular_test_pb3 singularInt64NoDefault
     */

    /**
     * Constructs a new singular_test_pb3.
     * @exports singular_test_pb3
     * @classdesc Represents a singular_test_pb3.
     * @implements Isingular_test_pb3
     * @constructor
     * @param {Isingular_test_pb3=} [properties] Properties to set
     */
    function singular_test_pb3(properties) {
        if (properties)
            for (let keys = Object.keys(properties), i = 0; i < keys.length; ++i)
                if (properties[keys[i]] != null)
                    this[keys[i]] = properties[keys[i]];
    }

    /**
     * singular_test_pb3 singularStringNoDefault.
     * @member {string} singularStringNoDefault
     * @memberof singular_test_pb3
     * @instance
     */
    singular_test_pb3.prototype.singularStringNoDefault = "";

    /**
     * singular_test_pb3 singularBytesNoDefault.
     * @member {Uint8Array} singularBytesNoDefault
     * @memberof singular_test_pb3
     * @instance
     */
    singular_test_pb3.prototype.singularBytesNoDefault = $util.newBuffer([]);

    /**
     * singular_test_pb3 singularEnumNoDefault.
     * @member {singular_test_pb3_enum} singularEnumNoDefault
     * @memberof singular_test_pb3
     * @instance
     */
    singular_test_pb3.prototype.singularEnumNoDefault = 0;

    /**
     * singular_test_pb3 singularMessage.
     * @member {Isingular_test_pb3_message|null|undefined} singularMessage
     * @memberof singular_test_pb3
     * @instance
     */
    singular_test_pb3.prototype.singularMessage = null;

    /**
     * singular_test_pb3 singularInt64NoDefault.
     * @member {number|Long} singularInt64NoDefault
     * @memberof singular_test_pb3
     * @instance
     */
    singular_test_pb3.prototype.singularInt64NoDefault = $util.Long ? $util.Long.fromBits(0,0,false) : 0;

    /**
     * Creates a new singular_test_pb3 instance using the specified properties.
     * @function create
     * @memberof singular_test_pb3
     * @static
     * @param {Isingular_test_pb3=} [properties] Properties to set
     * @returns {singular_test_pb3} singular_test_pb3 instance
     */
    singular_test_pb3.create = function create(properties) {
        return new singular_test_pb3(properties);
    };

    /**
     * Encodes the specified singular_test_pb3 message. Does not implicitly {@link singular_test_pb3.verify|verify} messages.
     * @function encode
     * @memberof singular_test_pb3
     * @static
     * @param {Isingular_test_pb3} message singular_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    singular_test_pb3.encode = function encode(message, writer) {
        if (!writer)
            writer = $Writer.create();
        if (message.singularStringNoDefault != null && Object.hasOwnProperty.call(message, "singularStringNoDefault"))
            writer.uint32(/* id 1, wireType 2 =*/10).string(message.singularStringNoDefault);
        if (message.singularBytesNoDefault != null && Object.hasOwnProperty.call(message, "singularBytesNoDefault"))
            writer.uint32(/* id 2, wireType 2 =*/18).bytes(message.singularBytesNoDefault);
        if (message.singularEnumNoDefault != null && Object.hasOwnProperty.call(message, "singularEnumNoDefault"))
            writer.uint32(/* id 3, wireType 0 =*/24).int32(message.singularEnumNoDefault);
        if (message.singularMessage != null && Object.hasOwnProperty.call(message, "singularMessage"))
            $root.singular_test_pb3_message.encode(message.singularMessage, writer.uint32(/* id 4, wireType 2 =*/34).fork()).ldelim();
        if (message.singularInt64NoDefault != null && Object.hasOwnProperty.call(message, "singularInt64NoDefault"))
            writer.uint32(/* id 5, wireType 0 =*/40).int64(message.singularInt64NoDefault);
        return writer;
    };

    /**
     * Encodes the specified singular_test_pb3 message, length delimited. Does not implicitly {@link singular_test_pb3.verify|verify} messages.
     * @function encodeDelimited
     * @memberof singular_test_pb3
     * @static
     * @param {Isingular_test_pb3} message singular_test_pb3 message or plain object to encode
     * @param {$protobuf.Writer} [writer] Writer to encode to
     * @returns {$protobuf.Writer} Writer
     */
    singular_test_pb3.encodeDelimited = function encodeDelimited(message, writer) {
        return this.encode(message, writer).ldelim();
    };

    /**
     * Decodes a singular_test_pb3 message from the specified reader or buffer.
     * @function decode
     * @memberof singular_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @param {number} [length] Message length if known beforehand
     * @returns {singular_test_pb3} singular_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    singular_test_pb3.decode = function decode(reader, length, error) {
        if (!(reader instanceof $Reader))
            reader = $Reader.create(reader);
        let end = length === undefined ? reader.len : reader.pos + length, message = new $root.singular_test_pb3();
        while (reader.pos < end) {
            let tag = reader.uint32();
            if (tag === error)
                break;
            switch (tag >>> 3) {
            case 1: {
                    message.singularStringNoDefault = reader.string();
                    break;
                }
            case 2: {
                    message.singularBytesNoDefault = reader.bytes();
                    break;
                }
            case 3: {
                    message.singularEnumNoDefault = reader.int32();
                    break;
                }
            case 4: {
                    message.singularMessage = $root.singular_test_pb3_message.decode(reader, reader.uint32());
                    break;
                }
            case 5: {
                    message.singularInt64NoDefault = reader.int64();
                    break;
                }
            default:
                reader.skipType(tag & 7);
                break;
            }
        }
        return message;
    };

    /**
     * Decodes a singular_test_pb3 message from the specified reader or buffer, length delimited.
     * @function decodeDelimited
     * @memberof singular_test_pb3
     * @static
     * @param {$protobuf.Reader|Uint8Array} reader Reader or buffer to decode from
     * @returns {singular_test_pb3} singular_test_pb3
     * @throws {Error} If the payload is not a reader or valid buffer
     * @throws {$protobuf.util.ProtocolError} If required fields are missing
     */
    singular_test_pb3.decodeDelimited = function decodeDelimited(reader) {
        if (!(reader instanceof $Reader))
            reader = new $Reader(reader);
        return this.decode(reader, reader.uint32());
    };

    /**
     * Verifies a singular_test_pb3 message.
     * @function verify
     * @memberof singular_test_pb3
     * @static
     * @param {Object.<string,*>} message Plain object to verify
     * @returns {string|null} `null` if valid, otherwise the reason why it is not
     */
    singular_test_pb3.verify = function verify(message) {
        if (typeof message !== "object" || message === null)
            return "object expected";
        if (message.singularStringNoDefault != null && message.hasOwnProperty("singularStringNoDefault"))
            if (!$util.isString(message.singularStringNoDefault))
                return "singularStringNoDefault: string expected";
        if (message.singularBytesNoDefault != null && message.hasOwnProperty("singularBytesNoDefault"))
            if (!(message.singularBytesNoDefault && typeof message.singularBytesNoDefault.length === "number" || $util.isString(message.singularBytesNoDefault)))
                return "singularBytesNoDefault: buffer expected";
        if (message.singularEnumNoDefault != null && message.hasOwnProperty("singularEnumNoDefault"))
            switch (message.singularEnumNoDefault) {
            default:
                return "singularEnumNoDefault: enum value expected";
            case 0:
            case 1:
            case 2:
                break;
            }
        if (message.singularMessage != null && message.hasOwnProperty("singularMessage")) {
            let error = $root.singular_test_pb3_message.verify(message.singularMessage);
            if (error)
                return "singularMessage." + error;
        }
        if (message.singularInt64NoDefault != null && message.hasOwnProperty("singularInt64NoDefault"))
            if (!$util.isInteger(message.singularInt64NoDefault) && !(message.singularInt64NoDefault && $util.isInteger(message.singularInt64NoDefault.low) && $util.isInteger(message.singularInt64NoDefault.high)))
                return "singularInt64NoDefault: integer|Long expected";
        return null;
    };

    /**
     * Creates a singular_test_pb3 message from a plain object. Also converts values to their respective internal types.
     * @function fromObject
     * @memberof singular_test_pb3
     * @static
     * @param {Object.<string,*>} object Plain object
     * @returns {singular_test_pb3} singular_test_pb3
     */
    singular_test_pb3.fromObject = function fromObject(object) {
        if (object instanceof $root.singular_test_pb3)
            return object;
        let message = new $root.singular_test_pb3();
        if (object.singularStringNoDefault != null)
            message.singularStringNoDefault = String(object.singularStringNoDefault);
        if (object.singularBytesNoDefault != null)
            if (typeof object.singularBytesNoDefault === "string")
                $util.base64.decode(object.singularBytesNoDefault, message.singularBytesNoDefault = $util.newBuffer($util.base64.length(object.singularBytesNoDefault)), 0);
            else if (object.singularBytesNoDefault.length >= 0)
                message.singularBytesNoDefault = object.singularBytesNoDefault;
        switch (object.singularEnumNoDefault) {
        default:
            if (typeof object.singularEnumNoDefault === "number") {
                message.singularEnumNoDefault = object.singularEnumNoDefault;
                break;
            }
            break;
        case "SINGULAR_TEST_PB3_UNKNOWN":
        case 0:
            message.singularEnumNoDefault = 0;
            break;
        case "SINGULAR_TEST_PB3_ACTIVE":
        case 1:
            message.singularEnumNoDefault = 1;
            break;
        case "SINGULAR_TEST_PB3_INACTIVE":
        case 2:
            message.singularEnumNoDefault = 2;
            break;
        }
        if (object.singularMessage != null) {
            if (typeof object.singularMessage !== "object")
                throw TypeError(".singular_test_pb3.singularMessage: object expected");
            message.singularMessage = $root.singular_test_pb3_message.fromObject(object.singularMessage);
        }
        if (object.singularInt64NoDefault != null)
            if ($util.Long)
                (message.singularInt64NoDefault = $util.Long.fromValue(object.singularInt64NoDefault)).unsigned = false;
            else if (typeof object.singularInt64NoDefault === "string")
                message.singularInt64NoDefault = parseInt(object.singularInt64NoDefault, 10);
            else if (typeof object.singularInt64NoDefault === "number")
                message.singularInt64NoDefault = object.singularInt64NoDefault;
            else if (typeof object.singularInt64NoDefault === "object")
                message.singularInt64NoDefault = new $util.LongBits(object.singularInt64NoDefault.low >>> 0, object.singularInt64NoDefault.high >>> 0).toNumber();
        return message;
    };

    /**
     * Creates a plain object from a singular_test_pb3 message. Also converts values to other types if specified.
     * @function toObject
     * @memberof singular_test_pb3
     * @static
     * @param {singular_test_pb3} message singular_test_pb3
     * @param {$protobuf.IConversionOptions} [options] Conversion options
     * @returns {Object.<string,*>} Plain object
     */
    singular_test_pb3.toObject = function toObject(message, options) {
        if (!options)
            options = {};
        let object = {};
        if (options.defaults) {
            object.singularStringNoDefault = "";
            if (options.bytes === String)
                object.singularBytesNoDefault = "";
            else {
                object.singularBytesNoDefault = [];
                if (options.bytes !== Array)
                    object.singularBytesNoDefault = $util.newBuffer(object.singularBytesNoDefault);
            }
            object.singularEnumNoDefault = options.enums === String ? "SINGULAR_TEST_PB3_UNKNOWN" : 0;
            object.singularMessage = null;
            if ($util.Long) {
                let long = new $util.Long(0, 0, false);
                object.singularInt64NoDefault = options.longs === String ? long.toString() : options.longs === Number ? long.toNumber() : long;
            } else
                object.singularInt64NoDefault = options.longs === String ? "0" : 0;
        }
        if (message.singularStringNoDefault != null && message.hasOwnProperty("singularStringNoDefault"))
            object.singularStringNoDefault = message.singularStringNoDefault;
        if (message.singularBytesNoDefault != null && message.hasOwnProperty("singularBytesNoDefault"))
            object.singularBytesNoDefault = options.bytes === String ? $util.base64.encode(message.singularBytesNoDefault, 0, message.singularBytesNoDefault.length) : options.bytes === Array ? Array.prototype.slice.call(message.singularBytesNoDefault) : message.singularBytesNoDefault;
        if (message.singularEnumNoDefault != null && message.hasOwnProperty("singularEnumNoDefault"))
            object.singularEnumNoDefault = options.enums === String ? $root.singular_test_pb3_enum[message.singularEnumNoDefault] === undefined ? message.singularEnumNoDefault : $root.singular_test_pb3_enum[message.singularEnumNoDefault] : message.singularEnumNoDefault;
        if (message.singularMessage != null && message.hasOwnProperty("singularMessage"))
            object.singularMessage = $root.singular_test_pb3_message.toObject(message.singularMessage, options);
        if (message.singularInt64NoDefault != null && message.hasOwnProperty("singularInt64NoDefault"))
            if (typeof message.singularInt64NoDefault === "number")
                object.singularInt64NoDefault = options.longs === String ? String(message.singularInt64NoDefault) : message.singularInt64NoDefault;
            else
                object.singularInt64NoDefault = options.longs === String ? $util.Long.prototype.toString.call(message.singularInt64NoDefault) : options.longs === Number ? new $util.LongBits(message.singularInt64NoDefault.low >>> 0, message.singularInt64NoDefault.high >>> 0).toNumber() : message.singularInt64NoDefault;
        return object;
    };

    /**
     * Converts this singular_test_pb3 to JSON.
     * @function toJSON
     * @memberof singular_test_pb3
     * @instance
     * @returns {Object.<string,*>} JSON object
     */
    singular_test_pb3.prototype.toJSON = function toJSON() {
        return this.constructor.toObject(this, $protobuf.util.toJSONOptions);
    };

    /**
     * Gets the default type url for singular_test_pb3
     * @function getTypeUrl
     * @memberof singular_test_pb3
     * @static
     * @param {string} [typeUrlPrefix] your custom typeUrlPrefix(default "type.googleapis.com")
     * @returns {string} The default type url
     */
    singular_test_pb3.getTypeUrl = function getTypeUrl(typeUrlPrefix) {
        if (typeUrlPrefix === undefined) {
            typeUrlPrefix = "type.googleapis.com";
        }
        return typeUrlPrefix + "/singular_test_pb3";
    };

    return singular_test_pb3;
})();

export { $root as default };

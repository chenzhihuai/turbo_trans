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
import { collections } from "@kit.ArkTS";

/**
 • 通过C++序列化的结果

 */
export const getRepeatedTestPb3EncodeRes: () => ArrayBuffer;

export const GetSimpleTestPb2EncodeRes: () => ArrayBuffer;

export const GetOneofTestPb3EncodeRes: () => ArrayBuffer;

export const GetMapTestPb3EncodeRes: () => ArrayBuffer;

export const GetEnumTestPb3EncodeRes: () => ArrayBuffer;

export const GetEnumTestPb2EncodeRes: () => ArrayBuffer;

export const GetSimpleTestPb3EncodeRes: () => ArrayBuffer;

export const GetAnyEncodeRes: () => ArrayBuffer;

/**
 • 通过C++反序列化

 */
export const getRepeatedTestPb3DecodeRes: (a: ArrayBuffer) => string;

export const GetSimpleTestPb2DecodeRes: (a: ArrayBuffer) => string;

export const GetOneofTestPb3DecodeRes: (a: ArrayBuffer) => string;

export const GetMapTestPb3DecodeRes: (a: ArrayBuffer) => string;

export const GetEnumTestPb3DecodeRes: (a: ArrayBuffer) => string;

export const GetSimpleTestPb3DecodeRes: (a: ArrayBuffer) => string;

export const GetEnumTestPb2DecodeRes: (a: ArrayBuffer) => string;

export const GetAnyDecodeRes: (a: ArrayBuffer) => string;


/**
 * a:随机生成条数
 * b:种子，种子一致，随机生成的数据一致
 */
export const getAllTypesByCount: (a: number, b: number) => ArrayBuffer | undefined;

/**
 * a:数据大小xxMB
 * b:种子，种子一致，随机生成的数据一致
 */
export const generateAllTypesBySize: (a: number, b: number) => ArrayBuffer | undefined;

/**
 * a:随机生成条数
 * b:种子，种子一致，随机生成的数据一致
 */
export const getAddressBookByCount: (a: number, b: number) => ArrayBuffer | undefined;

export const getAddressBookDecodeStr: (a: ArrayBuffer) => string;

/**
 * 转换为collections.ArrayBuffer
 */
export const getCollectionsArraybuffer: (a: ArrayBuffer | collections.ArrayBuffer) => collections.ArrayBuffer;

/**
 * 转换为ArrayBuffer
 */
export const getArraybuffer: (a: ArrayBuffer | collections.ArrayBuffer) => ArrayBuffer;
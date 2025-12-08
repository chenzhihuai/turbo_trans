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

const epsilonFloat = 0.0001;

export function IsFloatEqual(a: number, b: number): boolean {
  return Math.abs(a - b) < epsilonFloat;
}

const epsilonDouble = 0.0000001;

export function IsDoubleEqual(a: number, b: number): boolean {
  return Math.abs(a - b) < epsilonDouble;
}

export function getUint8ArrayChecksum(data: Uint8Array): number {
  const checksum = data.reduce((sum, byte) => sum + byte, 0);
  return checksum;
}

export function getHexString(data: Uint8Array|collections.Uint8Array): string {
  let hexOutput = '';

  for (let i = 0; i < data.length; i++) {
    hexOutput += data[i].toString(16).padStart(2, '0') + ' ';
    if ((i + 1) % 16 === 0) {
      hexOutput += '\n';
    }
  }
  return hexOutput;
}

export function getDecimalString(data: Uint8Array): string {
  return "" + Array.from(data).join;
}

export function validateUint8Array(data: Uint8Array): number {
  const checksum = data.reduce((sum, byte) => sum + byte, 0);
  return checksum;
}
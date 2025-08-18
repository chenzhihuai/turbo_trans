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
import { SerialDescriptor } from "../../../interface/SerialDescriptor";
import { ArrayLikeSerialDescriptor } from "./ArrayLikeDescriptor";
import { MapLikeSerialDescriptor } from "./MapLikeDescriptor";

/**
 * @Brief Serial descriptor for array type.
 */
export class ArraySerializerDescriptor extends ArrayLikeSerialDescriptor {
  /**
   * constructor.
   * @param elementDescriptor element descriptor.
   */
  constructor(elementDescriptor: SerialDescriptor) {
    super('Array', elementDescriptor);
  }
}

/**
 * @Brief Serial descriptor for map type.
 */
export class MapSerialDescriptor extends MapLikeSerialDescriptor {
  /**
   * constructor.
   * @param keyDescriptor key descriptor.
   * @param valueDescriptor value descriptor.
   */
  constructor(keyDescriptor: SerialDescriptor, valueDescriptor: SerialDescriptor) {
    super('Map', keyDescriptor, valueDescriptor);
  }
}
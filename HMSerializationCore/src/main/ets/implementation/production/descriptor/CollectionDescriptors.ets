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
import { SerialDescriptor } from '../../../interface/SerialDescriptor';
import { ArrayLikeSerialDescriptor } from './ArrayLikeDescriptor';
import { MapLikeSerialDescriptor } from './MapLikeDescriptor';

/**
 * @brief Serial descriptor for array type.
 */
export class ArraySerialDescriptor extends ArrayLikeSerialDescriptor {
  /**
   * constructor.
   * @param serialName The serial name for the array type.
   * @param elementDescriptor element descriptor.
   */
  constructor(serialName: string, elementDescriptor: SerialDescriptor) {
    super(serialName, elementDescriptor);
  }
}

/**
 * @brief Serial descriptor for set type.
 */
export class SetSerialDescriptor extends ArrayLikeSerialDescriptor {
  /**
   * constructor.
   * @param serialName The serial name for the set type.
   * @param elementDescriptor element descriptor.
   */
  constructor(serialName: string, elementDescriptor: SerialDescriptor) {
    super(serialName, elementDescriptor);
  }
}

/**
 * @brief Serial descriptor for map type.
 */
export class MapSerialDescriptor extends MapLikeSerialDescriptor {
  /**
   * constructor.
   * @param serialName The serial name for the map type.
   * @param keyDescriptor key descriptor.
   * @param valueDescriptor value descriptor.
   */
  constructor(serialName: string, keyDescriptor: SerialDescriptor, valueDescriptor: SerialDescriptor) {
    super(serialName, keyDescriptor, valueDescriptor);
  }
}
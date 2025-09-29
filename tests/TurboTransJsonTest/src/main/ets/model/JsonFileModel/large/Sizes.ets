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
import { Serializable } from '@hadss/hmserialization-core';
import { Large } from './Large';
import { Medium } from './Medium';
import { Small } from './Small';
import { Thumb } from './Thumb';

@Serializable()
export class Sizes {
  large: Large;
  medium: Medium;
  small: Small;
  thumb: Thumb;

  constructor(
    large: Large,
    medium: Medium,
    small: Small,
    thumb: Thumb
  ) {
    this.large = large;
    this.medium = medium;
    this.small = small;
    this.thumb = thumb;
  }
}

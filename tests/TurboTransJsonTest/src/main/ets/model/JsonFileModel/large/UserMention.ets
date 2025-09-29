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

@Serializable()
export class UserMention {
  id: number;
  id_str: string;
  indices: Array<number>;
  name: string;
  screen_name: string;

  constructor(
    id: number,
    id_str: string,
    indices: Array<number>,
    name: string,
    screen_name: string
  ) {
    this.id = id;
    this.id_str = id_str;
    this.indices = indices;
    this.name = name;
    this.screen_name = screen_name;
  }
}

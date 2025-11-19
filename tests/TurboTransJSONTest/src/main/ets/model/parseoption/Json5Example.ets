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
import { Serializable } from '@hadss/turbo-trans-core';

/**
 * @brief A demonstration model for example.json5 file content.
 */
@Serializable()
export class Json5Example {
  public id: number;
  public name: string;
  public color: number;
  public min: number;
  public max: number;
  public data: string;

  constructor(id: number, name: string, color: number, min: number, max: number, data: string) {
    this.id = id;
    this.name = name;
    this.color = color;
    this.min = min;
    this.max = max;
    this.data = data;
  }
}
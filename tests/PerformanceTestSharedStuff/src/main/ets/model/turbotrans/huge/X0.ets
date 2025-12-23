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
import { Serializable, SerialName } from '@hadss/turbo-trans-core';
import { HugeAuthor } from './HugeAuthor';
import { Sponsor } from './Sponsor';

@Serializable()
export class X0 {
  @SerialName({ name: '@context' })
  public _context: string | null = null;
  @SerialName({ name: '@type' })
  public _type: string | null = null;
  public author: HugeAuthor;
  public description: string;
  public name: string;
  public sponsor: Sponsor | null;

  constructor(
    _context: string | null,
    _type: string | null,
    author: HugeAuthor,
    description: string,
    name: string,
    sponsor: Sponsor | null
  ) {
    this._context = _context;
    this._type = _type;
    this.author = author;
    this.description = description;
    this.name = name;
    this.sponsor = sponsor;
  }
}

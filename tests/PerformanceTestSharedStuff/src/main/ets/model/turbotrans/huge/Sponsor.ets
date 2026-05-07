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

@Serializable()
export class Sponsor {
  @SerialName({ name: '@type' })
  public _type: string | null;
  public description: string | null;
  public disambiguatingDescription: string | null;
  public logo: string | null;
  public name: string;
  public url: string | null;

  constructor(
    _type: string | null,
    description: string | null,
    disambiguatingDescription: string | null,
    logo: string | null,
    name: string,
    url: string | null
  ) {
    this._type = _type;
    this.description = description;
    this.disambiguatingDescription = disambiguatingDescription;
    this.logo = logo;
    this.name = name;
    this.url = url;
  }
}

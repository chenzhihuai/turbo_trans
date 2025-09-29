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
import { Sizes } from './Sizes';

@Serializable()
export class Media {
  display_url: string;
  expanded_url: string;
  id: number;
  id_str: string;
  indices: Array<number>;
  media_url: string;
  media_url_https: string;
  sizes: Sizes;
  source_status_id: number | undefined;
  source_status_id_str: string | undefined;
  type: string;
  url: string;

  constructor(
    display_url: string,
    expanded_url: string,
    id: number,
    id_str: string,
    indices: Array<number>,
    media_url: string,
    media_url_https: string,
    sizes: Sizes,
    source_status_id: number | undefined,
    source_status_id_str: string | undefined,
    type: string,
    url: string
  ) {
    this.display_url = display_url;
    this.expanded_url = expanded_url;
    this.id = id;
    this.id_str = id_str;
    this.indices = indices;
    this.media_url = media_url;
    this.media_url_https = media_url_https;
    this.sizes = sizes;
    this.source_status_id = source_status_id;
    this.source_status_id_str = source_status_id_str;
    this.type = type;
    this.url = url;
  }
}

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
import { Hashtag } from './Hashtag';
import { Media } from './Media';
import { Url } from './Url';
import { UserMention } from './UserMention';

@Serializable()
export class EntitiesX {
  hashtags: Array<Hashtag>;
  media: Array<Media> | undefined;
  symbols: Array<string>;
  urls: Array<Url>;
  user_mentions: Array<UserMention>;

  constructor(
    hashtags: Array<Hashtag>,
    media: Array<Media> | undefined,
    symbols: Array<string>,
    urls: Array<Url>,
    user_mentions: Array<UserMention>
  ) {
    this.hashtags = hashtags;
    this.media = media;
    this.symbols = symbols;
    this.urls = urls;
    this.user_mentions = user_mentions;
  }
}

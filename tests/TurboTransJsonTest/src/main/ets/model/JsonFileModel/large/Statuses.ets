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
import { Entities } from './Entities';
import { Metadata } from './Metadata';
import { RetweetedStatus } from './RetweetedStatus';
import { UserX } from './UserX';

@Serializable()
export class Statuse {
  contributors: null;
  coordinates: null;
  created_at: string;
  entities: Entities;
  favorite_count: number;
  favorited: boolean;
  geo: null;
  id: number;
  id_str: string;
  in_reply_to_screen_name: string | undefined;
  in_reply_to_status_id: number | null;
  in_reply_to_status_id_str: string | null;
  in_reply_to_user_id: number | null;
  in_reply_to_user_id_str: string | null;
  lang: string;
  metadata: Metadata;
  place: null;
  possibly_sensitive: boolean | undefined;
  retweet_count: number;
  retweeted: boolean;
  retweeted_status: RetweetedStatus | undefined;
  source: string;
  text: string;
  truncated: boolean;
  user: UserX;

  constructor(
    contributors: null,
    coordinates: null,
    created_at: string,
    entities: Entities,
    favorite_count: number,
    favorited: boolean,
    geo: null,
    id: number,
    id_str: string,
    in_reply_to_screen_name: string | undefined,
    in_reply_to_status_id: number | null,
    in_reply_to_status_id_str: string | null,
    in_reply_to_user_id: number | null,
    in_reply_to_user_id_str: string | null,
    lang: string,
    metadata: Metadata,
    place: null,
    possibly_sensitive: boolean | undefined,
    retweet_count: number,
    retweeted: boolean,
    retweeted_status: RetweetedStatus | undefined,
    source: string,
    text: string,
    truncated: boolean,
    user: UserX
  ) {
    this.contributors = contributors;
    this.coordinates = coordinates;
    this.created_at = created_at;
    this.entities = entities;
    this.favorite_count = favorite_count;
    this.favorited = favorited;
    this.geo = geo;
    this.id = id;
    this.id_str = id_str;
    this.in_reply_to_screen_name = in_reply_to_screen_name;
    this.in_reply_to_status_id = in_reply_to_status_id;
    this.in_reply_to_status_id_str = in_reply_to_status_id_str;
    this.in_reply_to_user_id = in_reply_to_user_id;
    this.in_reply_to_user_id_str = in_reply_to_user_id_str;
    this.lang = lang;
    this.metadata = metadata;
    this.place = place;
    this.possibly_sensitive = possibly_sensitive;
    this.retweet_count = retweet_count;
    this.retweeted = retweeted;
    this.retweeted_status = retweeted_status;
    this.source = source;
    this.text = text;
    this.truncated = truncated;
    this.user = user;
  }
}

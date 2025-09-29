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
import { Serializable, SerialName } from '@hadss/hmserialization-core';
import { EntitiesXX } from './EntitiesXX';

@Serializable()
export class UserX {
  contributors_enabled: boolean;
  created_at: string;
  default_profile: boolean;
  default_profile_image: boolean;
  description: string;
  entities: EntitiesXX;
  favourites_count: number;
  follow_request_sent: boolean;
  followers_count: number;
  following: boolean;
  friends_count: number;
  geo_enabled: boolean;
  id: number;
  id_str: string;
  is_translation_enabled: boolean;
  is_translator: boolean;
  lang: string;
  listed_count: number;
  location: string;
  name: string;
  notifications: boolean;
  profile_background_color: string;
  profile_background_image_url: string;
  profile_background_image_url_https: string;
  profile_background_tile: boolean;
  profile_banner_url: string | undefined;
  profile_image_url: string;
  profile_image_url_https: string;
  profile_link_color: string;
  profile_sidebar_border_color: string;
  profile_sidebar_fill_color: string;
  profile_text_color: string;
  profile_use_background_image: boolean;
  @SerialName({ name: 'protected' })
  _protected: boolean;
  screen_name: string;
  statuses_count: number;
  time_zone: string | null;
  url: string | null;
  utc_offset: number | null;
  verified: boolean;

  constructor(
    contributors_enabled: boolean,
    created_at: string,
    default_profile: boolean,
    default_profile_image: boolean,
    description: string,
    entities: EntitiesXX,
    favourites_count: number,
    follow_request_sent: boolean,
    followers_count: number,
    following: boolean,
    friends_count: number,
    geo_enabled: boolean,
    id: number,
    id_str: string,
    is_translation_enabled: boolean,
    is_translator: boolean,
    lang: string,
    listed_count: number,
    location: string,
    name: string,
    notifications: boolean,
    profile_background_color: string,
    profile_background_image_url: string,
    profile_background_image_url_https: string,
    profile_background_tile: boolean,
    profile_banner_url: string | undefined,
    profile_image_url: string,
    profile_image_url_https: string,
    profile_link_color: string,
    profile_sidebar_border_color: string,
    profile_sidebar_fill_color: string,
    profile_text_color: string,
    profile_use_background_image: boolean,
    _protected: boolean,
    screen_name: string,
    statuses_count: number,
    time_zone: string | null,
    url: string | null,
    utc_offset: number | null,
    verified: boolean
  ) {
    this.contributors_enabled = contributors_enabled;
    this.created_at = created_at;
    this.default_profile = default_profile;
    this.default_profile_image = default_profile_image;
    this.description = description;
    this.entities = entities;
    this.favourites_count = favourites_count;
    this.follow_request_sent = follow_request_sent;
    this.followers_count = followers_count;
    this.following = following;
    this.friends_count = friends_count;
    this.geo_enabled = geo_enabled;
    this.id = id;
    this.id_str = id_str;
    this.is_translation_enabled = is_translation_enabled;
    this.is_translator = is_translator;
    this.lang = lang;
    this.listed_count = listed_count;
    this.location = location;
    this.name = name;
    this.notifications = notifications;
    this.profile_background_color = profile_background_color;
    this.profile_background_image_url = profile_background_image_url;
    this.profile_background_image_url_https = profile_background_image_url_https;
    this.profile_background_tile = profile_background_tile;
    this.profile_banner_url = profile_banner_url;
    this.profile_image_url = profile_image_url;
    this.profile_image_url_https = profile_image_url_https;
    this.profile_link_color = profile_link_color;
    this.profile_sidebar_border_color = profile_sidebar_border_color;
    this.profile_sidebar_fill_color = profile_sidebar_fill_color;
    this.profile_text_color = profile_text_color;
    this.profile_use_background_image = profile_use_background_image;
    this._protected = _protected;
    this.screen_name = screen_name;
    this.statuses_count = statuses_count;
    this.time_zone = time_zone;
    this.url = url;
    this.utc_offset = utc_offset;
    this.verified = verified;
  }
}

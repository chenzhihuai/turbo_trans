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
export class User {
  avatar_url: string | undefined;
  events_url: string | undefined;
  followers_url: string | undefined;
  following_url: string | undefined;
  gists_url: string | undefined;
  gravatar_id: string | undefined;
  id: number;
  login: string | undefined;
  organizations_url: string | undefined;
  received_events_url: string | undefined;
  repos_url: string | undefined;
  starred_url: string | undefined;
  subscriptions_url: string | undefined;
  type: string | undefined;
  url: string | null;

  constructor(
    avatar_url: string | undefined,
    events_url: string | undefined,
    followers_url: string | undefined,
    following_url: string | undefined,
    gists_url: string | undefined,
    gravatar_id: string | undefined,
    id: number,
    login: string | undefined,
    organizations_url: string | undefined,
    received_events_url: string | undefined,
    repos_url: string | undefined,
    starred_url: string | undefined,
    subscriptions_url: string | undefined,
    type: string | undefined,
    url: string | null
  ) {
    this.avatar_url = avatar_url;
    this.events_url = events_url;
    this.followers_url = followers_url;
    this.following_url = following_url;
    this.gists_url = gists_url;
    this.gravatar_id = gravatar_id;
    this.id = id;
    this.login = login;
    this.organizations_url = organizations_url;
    this.received_events_url = received_events_url;
    this.repos_url = repos_url;
    this.starred_url = starred_url;
    this.subscriptions_url = subscriptions_url;
    this.type = type;
    this.url = url;
  }
}

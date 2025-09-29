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
export class Assignee {
  avatar_url: string;
  events_url: string;
  followers_url: string;
  following_url: string;
  gists_url: string;
  gravatar_id: string;
  id: number;
  login: string;
  organizations_url: string;
  received_events_url: string;
  repos_url: string;
  starred_url: string;
  subscriptions_url: string;
  type: string;
  url: string;

  constructor(avatar_url: string, events_url: string, followers_url: string, following_url: string, gists_url: string,
    gravatar_id: string, id: number, login: string, organizations_url: string, received_events_url: string,
    repos_url: string, starred_url: string, subscriptions_url: string, type: string, url: string) {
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

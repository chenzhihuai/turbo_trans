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
import { User } from './User';

@Serializable()
export class Comment {
  body: string;
  created_at: string;
  id: number;
  issue_url: string;
  updated_at: string;
  url: string;
  user: User;

  constructor(body: string, created_at: string, id: number, issue_url: string, updated_at: string, url: string,
    user: User) {
    this.body = body;
    this.created_at = created_at;
    this.id = id;
    this.issue_url = issue_url;
    this.updated_at = updated_at;
    this.url = url;
    this.user = user;
  }
}

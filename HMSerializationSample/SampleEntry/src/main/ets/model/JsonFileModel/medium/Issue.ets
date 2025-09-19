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
import { Assignee } from './Assignee';
import { PullRequest } from './PullRequest';
import { User } from './User';

@Serializable()
export class Issue {
  assignee: Assignee | undefined;
  body: string;
  closed_at: string | null;
  comments: number;
  comments_url: string;
  created_at: string;
  events_url: string;
  html_url: string;
  id: number;
  labels: string[];
  labels_url: string;
  milestone: string | null;
  number: number;
  pull_request: PullRequest;
  state: string;
  title: string;
  updated_at: string;
  url: string;
  user: User;

  constructor(assignee: Assignee | undefined, body: string, closed_at: string | null, comments: number,
    comments_url: string,
    created_at: string, events_url: string, html_url: string, id: number, labels: string[], labels_url: string,
    milestone: string | null, number: number, pull_request: PullRequest, state: string, title: string,
    updated_at: string, url: string, user: User) {
    this.assignee = assignee;
    this.body = body;
    this.closed_at = closed_at;
    this.comments = comments;
    this.comments_url = comments_url;
    this.created_at = created_at;
    this.events_url = events_url;
    this.html_url = html_url;
    this.id = id;
    this.labels = labels;
    this.labels_url = labels_url;
    this.milestone = milestone;
    this.number = number;
    this.pull_request = pull_request;
    this.state = state;
    this.title = title;
    this.updated_at = updated_at;
    this.url = url;
    this.user = user;
  }
}

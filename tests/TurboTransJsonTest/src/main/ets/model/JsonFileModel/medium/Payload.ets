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
import { Comment } from './Comment';
import { Commit } from './Commit';
import { Forkee } from './Forkee';
import { Issue } from './Issue';
import { Page } from './Page';

@Serializable()
export class Payload {
  action: string | undefined;
  before: string | undefined;
  comment: Comment | undefined;
  commits: Commit[] | undefined;
  description: string | undefined;
  distinct_size: number | undefined;
  forkee: Forkee | undefined;
  head: string | undefined;
  issue: Issue | undefined;
  master_branch: string | undefined;
  pages: Page[] | undefined;
  push_id: number | undefined;
  ref: string | undefined;
  ref_type: string | undefined;
  size: number | undefined;

  constructor(action: string | undefined, before: string | undefined, comment: Comment | undefined,
    commits: Commit[] | undefined,
    description: string | undefined,
    distinct_size: number | undefined, forkee: Forkee | undefined, head: string | undefined, issue: Issue | undefined,
    master_branch: string | undefined,
    pages: Page[] | undefined,
    push_id: number | undefined, ref: string | undefined, ref_type: string | undefined, size: number | undefined) {
    this.action = action;
    this.before = before;
    this.comment = comment;
    this.commits = commits;
    this.description = description;
    this.distinct_size = distinct_size;
    this.forkee = forkee;
    this.head = head;
    this.issue = issue;
    this.master_branch = master_branch;
    this.pages = pages;
    this.push_id = push_id;
    this.ref = ref;
    this.ref_type = ref_type;
    this.size = size;
  }
}

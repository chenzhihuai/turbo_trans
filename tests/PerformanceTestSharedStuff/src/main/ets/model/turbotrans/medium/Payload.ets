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
import { Comment } from './Comment';
import { Commit } from './Commit';
import { Forkee } from './Forkee';
import { Issue } from './Issue';
import { Page } from './Page';

@Serializable()
export class Payload {
  public action: string | undefined;
  public before: string | undefined;
  public comment: Comment | undefined;
  public commits: Commit[] | undefined;
  public description: string | undefined;
  @SerialName({ name: 'distinct_size' })
  public distinctSize: number | undefined;
  public forkee: Forkee | undefined;
  public head: string | undefined;
  public issue: Issue | undefined;
  @SerialName({ name: 'master_branch' })
  public masterBranch: string | undefined;
  public pages: Page[] | undefined;
  @SerialName({ name: 'push_id' })
  public pushId: number | undefined;
  public ref: string | undefined;
  @SerialName({ name: 'ref_type' })
  public refType: string | undefined;
  public size: number | undefined;

  constructor(
    action: string | undefined,
    before: string | undefined,
    comment: Comment | undefined,
    commits: Commit[] | undefined,
    description: string | undefined,
    distinctSize: number | undefined,
    forkee: Forkee | undefined,
    head: string | undefined,
    issue: Issue | undefined,
    masterBranch: string | undefined,
    pages: Page[] | undefined,
    pushId: number | undefined,
    ref: string | undefined,
    refType: string | undefined,
    size: number | undefined
  ) {
    this.action = action;
    this.before = before;
    this.comment = comment;
    this.commits = commits;
    this.description = description;
    this.distinctSize = distinctSize;
    this.forkee = forkee;
    this.head = head;
    this.issue = issue;
    this.masterBranch = masterBranch;
    this.pages = pages;
    this.pushId = pushId;
    this.ref = ref;
    this.refType = refType;
    this.size = size;
  }
}

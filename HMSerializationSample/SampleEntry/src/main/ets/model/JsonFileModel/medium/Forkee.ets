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
import { Owner } from './Owner';

@Serializable()
export class Forkee {
  archive_url: string;
  assignees_url: string;
  blobs_url: string;
  branches_url: string;
  clone_url: string;
  collaborators_url: string;
  comments_url: string;
  commits_url: string;
  compare_url: string;
  contents_url: string;
  contributors_url: string;
  created_at: string;
  description: string;
  downloads_url: string;
  events_url: string;
  fork: boolean;
  forks: number;
  forks_count: number;
  forks_url: string;
  full_name: string;
  git_commits_url: string;
  git_refs_url: string;
  git_tags_url: string;
  git_url: string;
  has_downloads: boolean;
  has_issues: boolean;
  has_wiki: boolean;
  homepage: string | null;
  hooks_url: string;
  html_url: string;
  id: number;
  issue_comment_url: string;
  issue_events_url: string;
  issues_url: string;
  keys_url: string;
  labels_url: string;
  language: string;
  languages_url: string;
  merges_url: string;
  milestones_url: string;
  mirror_url: string | null;
  name: string;
  notifications_url: string;
  open_issues: number;
  open_issues_count: number;
  owner: Owner;
  @SerialName({ name: 'private' })
  _private: boolean;
  @SerialName({ name: 'public' })
  _public: boolean;
  pulls_url: string;
  pushed_at: string;
  size: number;
  ssh_url: string;
  stargazers_url: string;
  statuses_url: string;
  subscribers_url: string;
  subscription_url: string;
  svn_url: string;
  tags_url: string;
  teams_url: string;
  trees_url: string;
  updated_at: string;
  url: string;
  watchers: number;
  watchers_count: number;

  constructor(archive_url: string, assignees_url: string, blobs_url: string, branches_url: string, clone_url: string,
    collaborators_url: string, comments_url: string, commits_url: string, compare_url: string, contents_url: string,
    contributors_url: string, created_at: string, description: string, downloads_url: string, events_url: string,
    fork: boolean, forks: number, forks_count: number, forks_url: string, full_name: string, git_commits_url: string,
    git_refs_url: string, git_tags_url: string, git_url: string, has_downloads: boolean, has_issues: boolean,
    has_wiki: boolean, homepage: string | null, hooks_url: string, html_url: string, id: number,
    issue_comment_url: string,
    issue_events_url: string, issues_url: string, keys_url: string, labels_url: string, language: string,
    languages_url: string, merges_url: string, milestones_url: string, mirror_url: string | null, name: string,
    notifications_url: string, open_issues: number, open_issues_count: number, owner: Owner, _private: boolean,
    _public: boolean, pulls_url: string, pushed_at: string, size: number, ssh_url: string, stargazers_url: string,
    statuses_url: string, subscribers_url: string, subscription_url: string, svn_url: string, tags_url: string,
    teams_url: string, trees_url: string, updated_at: string, url: string, watchers: number, watchers_count: number) {
    this.archive_url = archive_url;
    this.assignees_url = assignees_url;
    this.blobs_url = blobs_url;
    this.branches_url = branches_url;
    this.clone_url = clone_url;
    this.collaborators_url = collaborators_url;
    this.comments_url = comments_url;
    this.commits_url = commits_url;
    this.compare_url = compare_url;
    this.contents_url = contents_url;
    this.contributors_url = contributors_url;
    this.created_at = created_at;
    this.description = description;
    this.downloads_url = downloads_url;
    this.events_url = events_url;
    this.fork = fork;
    this.forks = forks;
    this.forks_count = forks_count;
    this.forks_url = forks_url;
    this.full_name = full_name;
    this.git_commits_url = git_commits_url;
    this.git_refs_url = git_refs_url;
    this.git_tags_url = git_tags_url;
    this.git_url = git_url;
    this.has_downloads = has_downloads;
    this.has_issues = has_issues;
    this.has_wiki = has_wiki;
    this.homepage = homepage;
    this.hooks_url = hooks_url;
    this.html_url = html_url;
    this.id = id;
    this.issue_comment_url = issue_comment_url;
    this.issue_events_url = issue_events_url;
    this.issues_url = issues_url;
    this.keys_url = keys_url;
    this.labels_url = labels_url;
    this.language = language;
    this.languages_url = languages_url;
    this.merges_url = merges_url;
    this.milestones_url = milestones_url;
    this.mirror_url = mirror_url;
    this.name = name;
    this.notifications_url = notifications_url;
    this.open_issues = open_issues;
    this.open_issues_count = open_issues_count;
    this.owner = owner;
    this._private = _private;
    this._public = _public;
    this.pulls_url = pulls_url;
    this.pushed_at = pushed_at;
    this.size = size;
    this.ssh_url = ssh_url;
    this.stargazers_url = stargazers_url;
    this.statuses_url = statuses_url;
    this.subscribers_url = subscribers_url;
    this.subscription_url = subscription_url;
    this.svn_url = svn_url;
    this.tags_url = tags_url;
    this.teams_url = teams_url;
    this.trees_url = trees_url;
    this.updated_at = updated_at;
    this.url = url;
    this.watchers = watchers;
    this.watchers_count = watchers_count;
  }
}

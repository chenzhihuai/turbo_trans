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
export class Page {
  action: string;
  html_url: string;
  page_name: string;
  sha: string;
  summary: string | null;
  title: string;

  constructor(action: string, html_url: string, page_name: string, sha: string, summary: string | null, title: string) {
    this.action = action;
    this.html_url = html_url;
    this.page_name = page_name;
    this.sha = sha;
    this.summary = summary;
    this.title = title;
  }
}

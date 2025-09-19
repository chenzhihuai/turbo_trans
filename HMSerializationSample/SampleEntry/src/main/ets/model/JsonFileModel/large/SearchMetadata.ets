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
export class SearchMetadata {
  completed_in: number;
  count: number;
  max_id: number;
  max_id_str: string;
  next_results: string;
  query: string;
  refresh_url: string;
  since_id: number;
  since_id_str: string;

  constructor(
    completed_in: number,
    count: number,
    max_id: number,
    max_id_str: string,
    next_results: string,
    query: string,
    refresh_url: string,
    since_id: number,
    since_id_str: string
  ) {
    this.completed_in = completed_in;
    this.count = count;
    this.max_id = max_id;
    this.max_id_str = max_id_str;
    this.next_results = next_results;
    this.query = query;
    this.refresh_url = refresh_url;
    this.since_id = since_id;
    this.since_id_str = since_id_str;
  }
}

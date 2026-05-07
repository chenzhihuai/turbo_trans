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
import { ASendable } from './ASendable';

/**
 * @brief A class that owns property of sendable classes, though the class itself is not sendable.
 */
export class SendableOwner {
  public name: string;
  public aSendable: ASendable;

  constructor(name: string, aSendable: ASendable) {
    this.name = name;
    this.aSendable = aSendable;
  }
}
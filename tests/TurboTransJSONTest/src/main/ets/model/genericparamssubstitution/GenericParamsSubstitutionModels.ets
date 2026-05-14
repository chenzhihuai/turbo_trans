/*
 * Copyright (c) 2026 Huawei Device Co., Ltd.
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
import { Serializable } from '@hadss/turbo-trans-core';

@Serializable()
export class GrandParent<K, V> {
  public map: Map<K, V>;
  public key: K;
  public value: V;

  constructor(map: Map<K, V>, key: K, value: V) {
    this.map = map;
    this.key = key;
    this.value = value;
  }
}

@Serializable()
export class Parent<T> extends GrandParent<string, T> {
  public set: Set<T>;
  public setElement: T;

  constructor(map: Map<string, T>, key: string, value: T, set: Set<T>, setElement: T) {
    super(map, key, value);
    this.set = set;
    this.setElement = setElement;
  }
}

@Serializable()
export class Me<K, P, Q> extends Parent<K> {
  public array: P[];
  public extra: Q;

  constructor(map: Map<string, K>, key: string, value: K, set: Set<K>, setElement: K, array: P[], extra: Q) {
    super(map, key, value, set, setElement);
    this.array = array;
    this.extra = extra;
  }
}
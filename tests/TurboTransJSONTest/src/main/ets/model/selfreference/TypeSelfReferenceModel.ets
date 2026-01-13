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

/**
 * @brief A message model for type self-reference serialization test.
 */
@Serializable()
export class Message {
  /**
   * message code.
   */
  public what: number;
  /**
   * next message.
   */
  public next: Message | undefined;

  constructor(what: number, next: Message | undefined) {
    this.what = what;
    this.next = next;
  }
}

/**
 * @brief A generic tree node model for type self-reference serialization test.
 * @param { T } - Generic type of node value
 */
@Serializable()
export class TreeNode<T> {
  /**
   * node id.
   */
  public id: number;
  /**
   * node value.
   */
  public value: T;
  /**
   * child nodes.
   */
  public child: TreeNode<T>[];

  constructor(id: number, value: T, child: TreeNode<T>[]) {
    this.id = id;
    this.value = value;
    this.child = child;
  }
}

/**
 * @brief Generic tree node for two-level nested self-reference serialization test.
 * This class appears functionally redundant, which is intentional — it is specifically designed
 * to validate serialization stability in type self-reference scenarios.
 * @param { T } - Generic type of the innermost TreeNode's value
 */
@Serializable()
export class TreeNodeTreeNode<T> extends TreeNode<TreeNode<T>> {
}

/**
 * @brief Generic tree node for recursive self-reference serialization test.
 * This class appears functionally redundant, which is intentional — it is specifically designed
 * to validate serialization stability in type self-reference scenarios.
 * @param { T } - May be confusing but not import in target test scenarios
 */
@Serializable()
export class NestedTreeNode<T> extends TreeNode<NestedTreeNode<T> | null> {
}

/**
 * @brief Class with circular reference to `TypeCircularReferenceModelB`.
 */
@Serializable()
export class TypeCircularReferenceModelA {
  /**
   * name
   */
  public name: string;
  /**
   * @brief Property referencing `TypeCircularReferenceModelB`.
   */
  public b: TypeCircularReferenceModelB | undefined;

  constructor(name: string, b: TypeCircularReferenceModelB | undefined) {
    this.name = name;
    this.b = b;
  }
}

/**
 * @brief Class with circular reference to `TypeCircularReferenceModelA`.
 */
@Serializable()
export class TypeCircularReferenceModelB {
  /**
   * name
   */
  public name: string;
  /**
   * @brief Property referencing `TypeCircularReferenceModelA`.
   */
  public a: TypeCircularReferenceModelA | undefined;

  constructor(name: string, a: TypeCircularReferenceModelA | undefined) {
    this.name = name;
    this.a = a;
  }
}
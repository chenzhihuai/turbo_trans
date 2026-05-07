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

/**
 * An interface that represents a lazy-initialized value.
 * A lazy value is not created immediately;
 * instead, it is instantiated only when explicitly requested (via `getValue()`),
 * which helps optimize resource usage and defer expensive initialization operations.
 * @param { T } - The type of the lazy-initialized value.
 */
export interface Lazy<T> {
  /**
   * Retrieves the lazy-initialized value.
   * If the value has not been created yet,
   * it will be initialized on the first call to this method by invoking the creator function.
   * Subsequent calls will return the already instantiated (cached) value internally.
   *
   *  ⚠️ Critical Warning: Do NOT cache the `getValue` method itself externally
   * (e.g., storing a reference to this method in a variable/object outside the `Lazy` instance).
   * The concrete implementation of the `Lazy` interface may
   * adopt a strategy of replacing the `getValue` method dynamically.
   * Externally caching a reference to the `getValue` method may bypass its dynamic replacement logic,
   * which could unexpectedly lead to multiple repeated executions of the original creator function.
   * @returns The lazy-initialized value of type `T`.
   */
  getValue(): T;

  /**
   * Creates a new derived `Lazy` instance by applying a mapper function to the current lazy value.
   * The mapper function will only be executed when the derived `Lazy` instance's `getValue()` method is called,
   * maintaining the lazy-initialization semantics for the derived value.
   * @param { U } - The type of the value held by the derived `Lazy` instance.
   * @param { (value: T) => U } mapper - A transformation function that
   * takes the current lazy value (type `T`) and returns a new value (type `U`).
   * @returns A new `Lazy<U>` instance representing the derived lazy value.
   */
  map<U>(mapper: (value: T) => U): Lazy<U>;
}

/**
 * Creates a concrete `Lazy` instance with the provided value creator function.
 * The creator function will be invoked only once (on the first call to `getValue()`) to initialize the value,
 * and the result will be cached internally for subsequent calls.
 *
 * Note: The internal logic of the returned `Lazy` instance may rely on dynamic modification of the `getValue` method.
 * Avoid caching references to the `getValue` method externally,
 * as this may cause unexpected repeated execution of the creator function.
 * @param { T } - The type of the lazy-initialized value to be created.
 * @param { () => T } creator - A function that generates the lazy-initialized value of type `T`.
 * This function is deferred until the first `getValue()` invocation.
 * @returns { Lazy<T> } A `Lazy<T>` instance that wraps the deferred value creation logic.
 */
export function lazy<T>(creator: () => T): Lazy<T> {
  return new LazyImpl<T>(creator);
}

export class LazyImpl<T> implements Lazy<T> {
  private readonly creator: () => T;
  public getValue: () => T;

  constructor(creator: () => T) {
    this.creator = creator;
    this.getValue = () => {
      const instance = this.creator();
      this.getValue = () => instance;
      return instance;
    };
  }

  map<U>(mapper: (value: T) => U): Lazy<U> {
    return lazy<U>(() => mapper(this.getValue()));
  }
}
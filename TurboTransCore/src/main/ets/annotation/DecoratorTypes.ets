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
 * @brief An interface that serves as both a class decorator and a property decorator.
 *
 * This interface combines the capabilities of `ClassDecorator` and `PropertyDecorator`,
 * allowing it to be applied to both classes and their properties to modify or enhance their behavior.
 */
export interface ClassAndPropertyDecorator extends ClassDecorator, PropertyDecorator {}
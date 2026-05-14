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

#ifndef TURBO_TRANS_ARKTS_GENERATOR_UTIL_H
#define TURBO_TRANS_ARKTS_GENERATOR_UTIL_H

#include <iostream>
#include <string>

#include "arkts_generator.h"
#include "arkts_generator_error.h"
#include "arkts_generator_logger.h"
#include "arkts_generator_node.h"
#include "arkts_generator_options.h"

namespace google {
namespace protobuf {
namespace compiler {
namespace arkts {

/**
 * 将 string_view 转换为 string
 * @param sv
 * @return
 */
std::string StringViewToString(std::string_view sv);

/**
 * 去掉 .proto 后缀
 * @param name
 * @return
 */
std::string StripProtoSuffix(std::string_view name);

/**
 * 获取生成 ArkTS 文件名
 * @param proto_name
 * @return
 */
std::string GetArkTSOutputFileName(std::string_view protoFileName);

/**
 * 关键字命名转换
 * 如果标识符命中关键字或内建类型，则在前面加前缀 "PB_"；
 * 如果本身已经以 "PB_" 开头，也继续再加一个 "PB_"（即 "PB_PB_xxx"）；
 * @param name_sv
 * @return
 */
std::string GetArkTSSafeIdentifier(std::string_view msgName);

/**
 * 获取指定 proto 文件的模块名
 * 具体逻辑：
 * 1. 去掉文件名的 ".proto" 后缀；
 * 2. 截取文件路径中的最后一部分（去除目录路径，只保留文件名）；
 * 3. 将文件名中包含的非法标识符字符（如 '-' 和 '.'）替换为下划线 '_'；
 * @param f
 * @return
 */
std::string GetProtoModuleName(const FileDescriptor* file);

/**
 * 根据 sendable 情况选取 Uint8Array 容器
 * @return
 */
std::string GetUint8ArrayType();

/**
 * 根据 sendable 情况选取 Array 容器
 * @return
 */
std::string GetArrayType();

/**
 * 根据 sendable 情况选取 Map 容器
 * @return
 */
std::string GetMapType();

/**
 * 把任意字符串（如带下划线、短横线或空格的）转换为 驼峰形式
 * @param input
 * @return
 */
std::string ToCamelCase(const std::string& input);

/**
 * 根据全局命名选项生成对应命名（例如驼峰式命名）
 * @param name
 * @return
 */
std::string GetConvertName(std::string name);

/**
 * 递归检查 message 是否需要 collections
 * @param message
 * @return
 */
bool MessageNeedsCollections(const Descriptor* message);

/**
 * 判断整个文件是否需要 collections
 * @param file
 * @return
 */
bool NeedsCollections(const FileDescriptor* file);

/**
 * 生成包含包名和嵌套层级的完整消息的类（接口）或枚举名称，例如：package.subpackage.Message.SubMessage/Enum
 * @param desc
 * @param isInterface 是否返回接口名称
 * @param isAlias 是否使用别名
 * @return
 */
template <typename T>
std::string GetMsgFullNameWithNs(T desc, bool isInterface = true, bool isAlias = true);

/**
 * 根据字段类型返回对应的 ArkTS 类型名称，例如：int32 → number，int64 → bigint，string → string 等。
 * @param field
 * @return
 */
std::string MapProtoScalarTypeToArkTS(const FieldDescriptor* field);

/**
 * 支持普通字段、repeated 数组字段及 map<K,V> 字段类型的转换。
 * @param field
 * @return
 */
std::string MapProtoTypeToArkTS(const FieldDescriptor* field);

/**
 * 处理 float 和 double 字段显式设置的默认值
 * @param field
 * @return
 */
template <typename T>
std::string DefaultValueForFloatingPoint(T value);

/**
 * 处理不可打印字符
 * @param c
 * @return
 */
std::string HandleNonPrintableChars(unsigned char c);

/**
 * 处理 string 字段显式设置的默认值
 * @param field
 * @return
 */
std::string DefaultValueForString(const FieldDescriptor* field);

/**
 * 处理 bytes 字段显式设置的默认值
 * @param field
 * @return
 */
std::string DefaultValueForBytes(const FieldDescriptor* field);

/**
 * 有符号64位整数默认值处理
 * @param defaultValue
 * @return
 */
std::string DefaultValueForSign64(int64_t defaultValue);

/**
 * 无符号64位整数默认值处理
 * @param defaultValue
 * @return
 */
std::string DefaultValueForUnSign64(uint64_t defaultValue);

/**
 * 处理显式设置了默认值的字段
 * @param field
 * @return
 */
std::string DealWithHasDefaultValue(const FieldDescriptor* field);

/**
 * 处理未显式设置默认值的字段
 * @param field
 * @return
 */
std::string DealWithNoDefaultValue(const FieldDescriptor* field);

/**
 * 支持 protobuf 各类型字段（含 repeated、map、enum、message 等），根据字段类型与默认值生成对应的 ArkTS 默认值字符串。
 * @param field
 * @return
 */
std::string DefaultValue(const FieldDescriptor* field);

/**
 * 根据字段类型与属性，返回在 ArkTS 中的实际访问名。
 * @param field
 * @return 带或不带下划线的字段名
 */
std::string GetFieldAccessName(const FieldDescriptor* field);

/**
 * 生成message对应接口名
 * @param msgName
 * @return
 */
std::string GetInterfaceName(std::string_view msgName);

/**
 * 获取 message 的 typeUrl
 * @param msg
 * @return
 */
std::string GetMsgLocalTypeUrl(const Descriptor* msg);

/**
 * 打印单个字段的关键信息，便于调试或生成日志。
 * @param field
 */
void PrintProcessField(const FieldDescriptor* field);

/**
 * 根据给定的字段描述符生成条件字符串，用于检查字段值是否不等于枚举类型的所有可能值。
 * @param field
 * @return
 */
std::string GetEnumValuesCondition(const FieldDescriptor* field, std::string parameter);

/**
 * 根据字段情况和sendable选项添加 collections 和 lang 的 imports
 * @param root
 * @param file
 */
void AddCollectionsAndLangImports(PbFileNode* root, const FileDescriptor* file);

/**
 * 根据sendable选项生成 any 的 imports
 * @param root
 */
void AddAnyImports(PbFileNode* root);

/**
 * 添加 message 类型和 enum 类型的 imports
 * @param root
 * @param dep
 * @param depFile
 * @param imported
 */
void AddMessageImports(PbFileNode* root, const FileDescriptor* dep, const std::string& depFile,
                       std::set<std::string>& imported);

/**
 * 为每个依赖添加 imports
 */
void AddDependencyImports(PbFileNode* root, const FileDescriptor* dep, std::set<std::string>& imported);

/**
 * 计算相对路径前缀
 */
std::string GetRelativePrefix(const std::string& rootName);

/**
 * 判断字段是否需要有前缀
 * @param field
 * @return
 */
bool IfFieldHasPrefix(const FieldDescriptor* field);

/**
 * 收集 message 中所有字段的原名和别名
 * @param msg
 * @param nameArray
 * @param aliasArray
 */
void GenerateMsgFieldNameAndAliasArray(const Descriptor* msg, std::vector<std::string>& nameArray,
    std::vector<std::string>& aliasArray);

/**
 * 将字符串数组转换为字符串，形如：[a, b, ......]
 * @param array
 * @return
 */
std::string ConvertStringArrayToString(const std::vector<std::string>& array);

/**
 * 递归收集文件或 message 内的所有 message descriptor
 * @param parent
 * @param out
 */
void CollectAllMessages(const Descriptor* parent, std::vector<const Descriptor*>& out);

/**
 * 从 FileDescriptor 收集所有 message，包括嵌套
 * @param file
 * @return
 */
std::vector<const Descriptor*> CollectAllMessages(const FileDescriptor* file);

/**
 * 获取 oneof 所有成员类型的联合（去重）
 * @param oneOf
 * @return
 */
std::string GetUnionAllTypes(const OneofDescriptor* oneOf);

}  // namespace arkts
}  // namespace compiler
}  // namespace protobuf
}  // namespace google

#endif  // TURBO_TRANS_ARKTS_GENERATOR_UTIL_H

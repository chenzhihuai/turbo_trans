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

#include "pb_node.h"

PbNodeType PbBaseNodeTree::GetNodeType() const
{
    return PB_NODE_TYPE_BASE_E;
}

// 生成当前节点及其所有子节点的字符串表示
std::string PbBaseNodeTree::GetTreeNodeStr()
{
    std::ostringstream ss;
    for (const auto& c : children_) {
        ss << c->GetTreeNodeStr();
    }
    return ss.str();
}

// 获取节点名称的虚函数（由子类实现）
std::string PbBaseNodeTree::GetNodeName() const
{
    return ""; // 基类默认返回空字符串
}

// 获取树结构
std::string PbBaseNodeTree::GetTreeStructure(int level)
{
    std::ostringstream ss;

    // 按照顺序对子节点进行排序
    std::vector<std::unique_ptr<PbBaseNodeTree>> sortedChildren = std::move(children_);
    std::sort(sortedChildren.begin(), sortedChildren.end(), [](const auto& a, const auto& b) {
        return a->GetNodeType() < b->GetNodeType();
    });

    // 打印当前节点类型和名称
    std::string indentation(level * 4, ' ');  // 每一级缩进4个空格
    ss << indentation << GetNodeTypeName();

    // 打印节点的名称
    std::string nodeName = GetNodeName();
    if (!nodeName.empty()) {
        ss << " - " << nodeName;
    }
    ss << "\n";

    // 递归打印排序后的子节点
    for (auto& child : sortedChildren) {
        if (child->GetNodeType() == PB_NODE_TYPE_TEXT_E) {
            break;
        }
        ss << child->GetTreeStructure(level + 1);
    }

    return ss.str();
}

// 获取节点类型的字符串（用于打印）
std::string PbBaseNodeTree::GetNodeTypeName() const
{
    switch (GetNodeType()) {
        case PB_NODE_TYPE_FILE_E: return "file";
        case PB_NODE_TYPE_IMPORT_E: return "import";
        case PB_NODE_TYPE_NAMESPACE_E: return "namespace";
        case PB_NODE_TYPE_INTERFACE_E: return "interface";
        case PB_NODE_TYPE_CLASS_E: return "class";
        case PB_NODE_TYPE_FUN_E: return "function";
        case PB_NODE_TYPE_PROPERTY_E: return "property";
        case PB_NODE_TYPE_ENUM_E: return "enum";
        case PB_NODE_TYPE_TEXT_E: return "text";
        default: return "unknown";
    }
}

PbTextNode* PbBaseNodeTree::AddText(const std::string& text)
{
    return AddNode<PbTextNode>(text);
}

// 缩进控制，每一级默认增加 2 个空格
std::string PbBaseNodeTree::GetSpaceStr() const
{
    return std::string(std::max(0, spaceCount_) * INDENT_PER_LEVEL, ' ');
}

void PbBaseNodeTree::SetSpaceCount(int count)
{
    spaceCount_ = count;
}

// 默认每增加一级子节点，缩进 +1
int PbBaseNodeTree::GetChildIndentOffset() const
{
    return 1;
}

// 添加子节点
void PbBaseNodeTree::PushBack(std::unique_ptr<PbBaseNodeTree> child)
{
    if (!child) {
        return;
    }
    child->SetSpaceCount(spaceCount_ + GetChildIndentOffset());
    children_.push_back(std::move(child));
}

bool PbBaseNodeTree::AcceptsChild(PbNodeType) const
{
    return false;
}

PbNodeType PbFileNode::GetNodeType() const
{
    return PB_NODE_TYPE_FILE_E;
}

// 顶层节点不增加缩进
int PbFileNode::GetChildIndentOffset() const
{
    return 0;
}

std::string PbFileNode::GetNodeName() const
{
    return fileName_;
}

std::string PbFileNode::GetTreeNodeStr()
{
    std::ostringstream ss;
    ss << "// Auto-generated ArkTS file: " << fileName_ << "\n\n";
    for (const auto& c : children_) {
        ss << c->GetTreeNodeStr();
    }
    return ss.str();
}

PbImportNode* PbFileNode::AddImport(const std::string& importedSymbols, const std::string& source)
{
    return AddNode<PbImportNode>(importedSymbols, source);
}

PbNsNode* PbFileNode::AddNamespace(const std::string& name)
{
    return AddNode<PbNsNode>(name);
}

PbInterfaceNode* PbFileNode::AddInterface(const std::string& name, const bool sendable)
{
    return AddNode<PbInterfaceNode>(name, sendable);
}

PbClassNode* PbFileNode::AddClass(const std::string& name, const std::string& iName)
{
    return AddNode<PbClassNode>(name, iName);
}

PbPropertyNode* PbFileNode::AddProperty(const std::string& name, const std::string& type,
                                        const std::string& modifier, bool optional, const std::string& defaultValue)
{
    return AddNode<PbPropertyNode>(name, type, modifier, optional, defaultValue);
}

PbFunNode* PbFileNode::AddMethod(const std::string& name, const std::string& returnType, const std::string& modifier)
{
    return AddNode<PbFunNode>(name, returnType, modifier);
}

PbEnumNode* PbFileNode::AddEnum(const std::string& name)
{
    return AddNode<PbEnumNode>(name);
}

PbTextNode* PbFileNode::AddText(const std::string& text)
{
    return AddNode<PbTextNode>(text);
}

bool PbFileNode::AcceptsChild(PbNodeType t) const
{
    return t == PB_NODE_TYPE_IMPORT_E ||
            t == PB_NODE_TYPE_NAMESPACE_E ||
            t == PB_NODE_TYPE_INTERFACE_E ||
            t == PB_NODE_TYPE_CLASS_E ||
            t == PB_NODE_TYPE_ENUM_E ||
            t == PB_NODE_TYPE_PROPERTY_E ||
            t == PB_NODE_TYPE_FUN_E ||
            t == PB_NODE_TYPE_TEXT_E;
}

PbNodeType PbImportNode::GetNodeType() const
{
    return PB_NODE_TYPE_IMPORT_E;
}

// 实现 GetNodeName 方法，返回节点的名称
std::string PbImportNode::GetNodeName() const
{
    return importedSymbols_;
}

std::string PbImportNode::GetTreeNodeStr()
{
    std::ostringstream ss;
    ss << GetSpaceStr() << "import { " << importedSymbols_ << " } from '" << source_ << "';\n";
    return ss.str();
}

PbNodeType PbNsNode::GetNodeType() const
{
    return PB_NODE_TYPE_NAMESPACE_E;
}

std::string PbNsNode::GetNodeName() const
{
    return name_;
}

std::string PbNsNode::GetTreeNodeStr()
{
    std::ostringstream ss;
    ss << GetSpaceStr() << "export namespace " << name_ << " {\n";
    for (const auto& c : children_) {
        ss << c->GetTreeNodeStr();
    }
    ss << GetSpaceStr() << "}\n";
    return ss.str();
}

PbNsNode* PbNsNode::AddNamespace(const std::string& name)
{
    return AddNode<PbNsNode>(name);
}

PbInterfaceNode* PbNsNode::AddInterface(const std::string& name, const bool sendable)
{
    return AddNode<PbInterfaceNode>(name, sendable);
}

PbClassNode* PbNsNode::AddClass(const std::string& name, const std::string& iName)
{
    return AddNode<PbClassNode>(name, iName);
}

PbEnumNode* PbNsNode::AddEnum(const std::string& name)
{
    return AddNode<PbEnumNode>(name);
}

PbTextNode* PbNsNode::AddText(const std::string& text)
{
    return AddNode<PbTextNode>(text);
}

bool PbNsNode::AcceptsChild(PbNodeType t) const
{
    return t == PB_NODE_TYPE_NAMESPACE_E ||
            t == PB_NODE_TYPE_INTERFACE_E ||
            t == PB_NODE_TYPE_CLASS_E ||
            t == PB_NODE_TYPE_ENUM_E ||
            t == PB_NODE_TYPE_TEXT_E;
}

PbNodeType PbEnumNode::GetNodeType() const
{
    return PB_NODE_TYPE_ENUM_E;
}

std::string PbEnumNode::GetNodeName() const
{
    return name_;
}

std::string PbEnumNode::GetTreeNodeStr()
{
    std::ostringstream ss;
    ss << GetSpaceStr() << "export enum " << name_ << " {\n";
    for (size_t i = 0; i < values_.size(); ++i) {
        const auto& kv = values_[i];
        ss << GetSpaceStr() << "  " << kv.first << " = " << kv.second;
        if (i + 1 < values_.size()) {
            ss << ",";
        }
        ss << "\n";
    }
    ss << GetSpaceStr() << "}\n";
    return ss.str();
}

void PbEnumNode::AddValue(std::string name, int number)
{
    values_.emplace_back(std::move(name), number);
}

PbNodeType PbInterfaceNode::GetNodeType() const
{
    return PB_NODE_TYPE_INTERFACE_E;
}

std::string PbInterfaceNode::GetNodeName() const
{
    return name_;
}

std::string PbInterfaceNode::GetTreeNodeStr()
{
    std::ostringstream ss;
    if (sendable_) {
        ss << GetSpaceStr() << "type ISendable = lang.ISendable;\n";
        ss << GetSpaceStr() << "export interface " << name_ << " extends ISendable {\n";
    } else {
        ss << GetSpaceStr() << "export interface " << name_ << " {\n";
    }
    for (const auto& c : children_) {
        ss << c->GetTreeNodeStr();
    }
    ss << GetSpaceStr() << "}\n";
    return ss.str();
}

PbPropertyNode* PbInterfaceNode::AddProperty(const std::string& name, const std::string& type,
                                             const std::string& modifier, bool optional,
                                             const std::string& defaultValue)
{
    return AddNode<PbPropertyNode>(name, type, modifier, optional, defaultValue);
}

PbTextNode* PbInterfaceNode::AddText(const std::string& text)
{
    return AddNode<PbTextNode>(text);
}

bool PbInterfaceNode::AcceptsChild(PbNodeType t) const
{
    return t == PB_NODE_TYPE_PROPERTY_E ||
            t == PB_NODE_TYPE_TEXT_E;
}

PbNodeType PbClassNode::GetNodeType() const
{
    return PB_NODE_TYPE_CLASS_E;
}

std::string PbClassNode::GetNodeName() const
{
    return name_;
}

std::string PbClassNode::GetTreeNodeStr()
{
    std::ostringstream ss;
    
    // --- 打印注解（每行一个，带缩进） ---
    for (const auto& anno : annotations_) {
        ss << GetSpaceStr() << "@" << anno << "\n";
    }
    
    ss << GetSpaceStr() << "export class " << name_ << " implements " << iName_ << " {\n";

    // --- 先输出属性 ---
    for (const auto& c : children_) {
        if (c->GetNodeType() == PB_NODE_TYPE_PROPERTY_E) {
            ss << c->GetTreeNodeStr();
        }
    }
    
    ss << "\n";
    
    // --- 再输出函数 ---
    for (const auto& c : children_) {
        if (c->GetNodeType() == PB_NODE_TYPE_FUN_E) {
            ss << c->GetTreeNodeStr();
            ss << "\n";
        }
    }

    // --- 最后输出其他节点（文本、注释等） ---
    for (const auto& c : children_) {
        if (c->GetNodeType() != PB_NODE_TYPE_PROPERTY_E &&
            c->GetNodeType() != PB_NODE_TYPE_FUN_E) {
            ss << c->GetTreeNodeStr();
            ss << "\n";
        }
    }

    ss << GetSpaceStr() << "}\n";
    return ss.str();
}

/**
 * @brief 添加注解（例如 "@Sendable"）
 * @param annotation 注解名称，不需要带 "@"（内部自动添加）
 * @example AddAnnotation("Sendable");  // 输出为 "@Sendable"
 */
void PbClassNode::AddAnnotation(const std::string& annotation)
{
    if (!annotation.empty()) {
        annotations_.push_back(annotation);
    }
}

PbPropertyNode* PbClassNode::AddProperty(const std::string& name, const std::string& type,
                                         const std::string& modifier, bool optional, const std::string& defaultValue)
{
    return AddNode<PbPropertyNode>(name, type, modifier, optional, defaultValue);
}

PbFunNode* PbClassNode::AddMethod(const std::string& name, const std::string& returnType,
                                  const std::string& modifier)
{
    return AddNode<PbFunNode>(name, returnType, modifier);
}

PbTextNode* PbClassNode::AddText(const std::string& text)
{
    return AddNode<PbTextNode>(text);
}

bool PbClassNode::AcceptsChild(PbNodeType t) const
{
    return t == PB_NODE_TYPE_PROPERTY_E ||
            t == PB_NODE_TYPE_FUN_E ||
            t == PB_NODE_TYPE_TEXT_E;
}

PbNodeType PbPropertyNode::GetNodeType() const
{
    return PB_NODE_TYPE_PROPERTY_E;
}

std::string PbPropertyNode::GetNodeName() const
{
    return name_;
}

std::string PbPropertyNode::GetTreeNodeStr()
{
    std::ostringstream ss;
    ss << GetSpaceStr();
    if (!modifier_.empty()) {
        ss << modifier_ << " ";
    }
    ss << name_;
    if (optional_) {
        ss << "?";
    }
    ss << ": " << type_;
    if (!defaultValue_.empty()) {
        ss << " = " << defaultValue_;
    }
    ss << ";\n";
    return ss.str();
}

PbNodeType PbFunNode::GetNodeType() const
{
    return PB_NODE_TYPE_FUN_E;
}

std::string PbFunNode::GetNodeName() const
{
    return name_;
}

PbFunNode& PbFunNode::AddParam(const std::string& name, const std::string& type,
                               bool optional, const std::string& defaultValue)
{
    params_.push_back(Param{ name, type, optional, defaultValue });
    return *this;
}

PbFunNode& PbFunNode::SetBody(const std::string& body)
{
    body_ = body;
    return *this;
}

std::string PbFunNode::GetTreeNodeStr()
{
    std::ostringstream ss;
    ss << GetSpaceStr();

    // 输出访问修饰符
    if (!modifier_.empty()) {
        ss << modifier_ << " ";
    }

    // 空函数名情况（如纯文本节点）
    if (name_.empty()) {
        if (!body_.empty()) {
            ss << body_ << "\n";
        }
        return ss.str();
    }

    // 函数名与参数列表
    ss << name_ << "(";
    for (size_t i = 0; i < params_.size(); ++i) {
        const auto& p = params_[i];
        ss << p.name;
        if (p.optional) {
            ss << "?";
        }
        ss << ": " << p.type;
        if (!p.defaultValue.empty()) {
            ss << " = " << p.defaultValue;
        }
        if (i + 1 < params_.size()) {
            ss << ", ";
        }
    }
    ss << ")";
    
    if (modifier_ != "set" && returnType_ != "void") {
        ss << ": " << returnType_;
    }

    // 函数体
    ss << " {\n";
    if (!body_.empty()) {
        std::istringstream bodyStream(body_);
        std::string line;
        while (std::getline(bodyStream, line)) {
            ss << GetSpaceStr() << "  " << line << "\n";
        }
    }
    ss << GetSpaceStr() << "}\n";

    return ss.str();
}

PbNodeType PbTextNode::GetNodeType() const
{
    return PB_NODE_TYPE_TEXT_E;
}

std::string PbTextNode::GetTreeNodeStr()
{
    return GetSpaceStr() + text_ + "\n";
}
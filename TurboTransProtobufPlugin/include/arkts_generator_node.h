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

#ifndef TURBO_TRANS_ARKTS_GENERATOR_NODE_H
#define TURBO_TRANS_ARKTS_GENERATOR_NODE_H

#include <algorithm>
#include <memory>
#include <sstream>
#include <string>
#include <utility>
#include <vector>

namespace google {
namespace protobuf {
namespace compiler {
namespace arkts {

/*
 * ============================================================
 *              ArkTS 节点树（PBNodeTree）
 * ------------------------------------------------------------
 *  本文件定义了一个层级化的语法节点树，用于在 C++ 中构建和打印 ArkTS 源码结构。
 *
 *  每种 ArkTS 语言结构（文件、命名空间、类、函数等）都对应一个 Node 类型，例如：
 *
 *    PbBaseNodeTree    -> 所有节点的基类
 *    PbFileNode        -> 整个 ArkTS 文件
 *    PbImportNode      -> import 语句
 *    PbImportSpNode    -> 特殊 import 语句
 *    PbNsNode          -> export namespace
 *    PbEnumNode        -> export enum
 *    PbInterfaceNode   -> export interface
 *    PbClassNode       -> export class
 *    PbPropertyNode    -> 属性声明
 *    PbFunNode         -> 函数声明
 *    PbTextNode        -> 自由文本（直接输出）
 *
 *  构建完树后，调用 rootNode->GetTreeNodeStr() 即可生成完整源码字符串。
 * ============================================================
 */

/* ----------------------------- 节点类型枚举 ----------------------------- */
enum PbNodeType {
    PB_NODE_TYPE_BASE_E,
    PB_NODE_TYPE_FILE_E,
    PB_NODE_TYPE_IMPORT_E,
    PB_NODE_TYPE_NAMESPACE_E,
    PB_NODE_TYPE_ENUM_E,
    PB_NODE_TYPE_INTERFACE_E,
    PB_NODE_TYPE_CLASS_E,
    PB_NODE_TYPE_PROPERTY_E,
    PB_NODE_TYPE_FUN_E,
    PB_NODE_TYPE_TEXT_E,
};

/* ----------------------------- 前置声明 ----------------------------- */
class PbBaseNodeTree;
class PbFileNode;
class PbImportNode;
class PbImportSpNode;
class PbNsNode;
class PbEnumNode;
class PbInterfaceNode;
class PbClassNode;
class PbPropertyNode;
class PbFunNode;
class PbTextNode;

/* ============================================================
 *                  基类：PbBaseNodeTree
 * ------------------------------------------------------------
 *  所有节点的基类，提供统一的树状结构与输出接口。
 * ============================================================
 */
class PbBaseNodeTree {
public:
    static constexpr int INDENT_PER_LEVEL = 2;  // 每一级缩进的空格数

    PbBaseNodeTree() : spaceCount_(0) {}
    virtual ~PbBaseNodeTree() = default;

    virtual PbNodeType GetNodeType() const;

    // 生成当前节点及其所有子节点的字符串表示
    virtual std::string GetTreeNodeStr();

    // 获取节点名称的虚函数（由子类实现）
    virtual std::string GetNodeName() const;

    // 获取树结构
    std::string GetTreeStructure(int level = 0);

    // 获取节点类型的字符串（用于打印）
    std::string GetNodeTypeName() const;

    PbTextNode* AddText(const std::string& text);

    // 缩进控制，每一级默认增加 2 个空格
    std::string GetSpaceStr() const;

    void SetSpaceCount(int count);

    // 默认每增加一级子节点，缩进 +1
    virtual int GetChildIndentOffset() const;

    // 添加子节点
    virtual void PushBack(std::unique_ptr<PbBaseNodeTree> child);

    virtual bool AcceptsChild(PbNodeType) const;

    // 创建并添加子节点
    template <typename T, typename... Args>
    T* AddNode(Args&& ...args);

    virtual void AddComment(std::string comment);

    std::vector<std::unique_ptr<PbBaseNodeTree>> children_;
    int spaceCount_;
    std::vector<std::string> comments_;

private:
    PbBaseNodeTree(const PbBaseNodeTree&) = delete;
    PbBaseNodeTree& operator=(const PbBaseNodeTree&) = delete;
};

// 创建并添加子节点
template <typename T, typename... Args>
T* PbBaseNodeTree::AddNode(Args&&... args)
{
    auto node = std::make_unique<T>(std::forward<Args>(args)...);
    if (!AcceptsChild(node->GetNodeType())) {
        return nullptr;
    }
    T* raw = node.get();
    PushBack(std::move(node));
    return raw;
}

/* ============================================================
 *                   File 节点：PbFileNode
 * ------------------------------------------------------------
 *  表示一个完整的 ArkTS 文件。
 *  顶层节点（FileNode）的子节点不缩进，直接顶头打印。
 * ============================================================
 */
class PbFileNode : public PbBaseNodeTree {
public:
    explicit PbFileNode(std::string fileName) : fileName_(std::move(fileName)) {}

    PbNodeType GetNodeType() const override;

    // 顶层节点不增加缩进
    int GetChildIndentOffset() const override;

    std::string GetNodeName() const override;

    std::string GetTreeNodeStr() override;

    PbImportNode* AddImport(const std::string& importedSymbols, const std::string& source);

    PbImportSpNode* AddImportSp(const std::string& source);

    PbNsNode* AddNamespace(const std::string& name);

    PbInterfaceNode* AddInterface(const std::string& name, const bool sendable);

    PbClassNode* AddClass(const std::string& name, const std::string& iName);

    PbPropertyNode* AddProperty(const std::string& name, const std::string& type, const std::string& modifier = "",
                                bool optional = false, const std::string& defaultValue = "");

    PbFunNode* AddMethod(const std::string& name, const std::string& returnType = "void",
                         const std::string& modifier = "");

    PbEnumNode* AddEnum(const std::string& name);

    PbTextNode* AddText(const std::string& text);

protected:
    bool AcceptsChild(PbNodeType t) const override;

private:
    std::string fileName_;
    std::vector<PbImportNode*> nodes_;
};

/* ============================================================
 *                   Import 节点：PbImportNode
 * ============================================================
 */
class PbImportNode : public PbBaseNodeTree {
public:
    PbImportNode(std::string importedSymbols, std::string source)
        : importedSymbols_(std::move(importedSymbols)), source_(std::move(source))
    {}

    PbNodeType GetNodeType() const override;

    // 实现 GetNodeName 方法，返回节点的名称
    std::string GetNodeName() const override;

    std::string GetTreeNodeStr() override;

    const std::string& GetSource() const;

    const std::string& GetImportedSymbols() const;

    void SetImportedSymbols(const std::string& symbols);

private:
    std::string importedSymbols_;  // 存储导入的符号
    std::string source_;           // 存储源模块
};

/* ============================================================
 *               特殊 Import 节点：PbImportSpNode
 * ============================================================
 */
class PbImportSpNode : public PbBaseNodeTree {
public:
    PbImportSpNode(std::string source)
        : source_(std::move(source))
    {}

    PbNodeType GetNodeType() const override;

    // 实现 GetNodeName 方法，返回节点的名称
    std::string GetNodeName() const override;

    std::string GetTreeNodeStr() override;

private:
    std::string source_;           // 存储源模块
};

/* ============================================================
 *                   Namespace 节点：PbNsNode
 * ============================================================
 */
class PbNsNode : public PbBaseNodeTree {
public:
    explicit PbNsNode(std::string name) : name_(std::move(name)) {}

    PbNodeType GetNodeType() const override;

    std::string GetNodeName() const override;

    std::string GetTreeNodeStr() override;

    PbNsNode* AddNamespace(const std::string& name);

    PbInterfaceNode* AddInterface(const std::string& name, const bool sendable);

    PbClassNode* AddClass(const std::string& name, const std::string& iName);

    PbEnumNode* AddEnum(const std::string& name);

    PbTextNode* AddText(const std::string& text);

protected:
    bool AcceptsChild(PbNodeType t) const override;

private:
    std::string name_;
};

/* ============================================================
 *                   Enum 节点：PbEnumNode
 * ============================================================
 */
class PbEnumNode : public PbBaseNodeTree {
public:
    explicit PbEnumNode(std::string name) : name_(std::move(name)) {}

    PbNodeType GetNodeType() const override;

    std::string GetNodeName() const override;

    std::string GetTreeNodeStr() override;

    void AddValue(std::string name, int number);

private:
    std::string name_;
    std::vector<std::pair<std::string, int>> values_;
};

/* ============================================================
 *                   Interface 节点：PbInterfaceNode
 * ============================================================
 */
class PbInterfaceNode : public PbBaseNodeTree {
public:
    explicit PbInterfaceNode(std::string name, bool sendable) : name_(std::move(name)), sendable_(sendable) {}

    PbNodeType GetNodeType() const override;

    std::string GetNodeName() const override;

    std::string GetTreeNodeStr() override;

    PbFunNode* AddMethod(const std::string& name, const std::string& returnType = "void",
                         const std::string& modifier = "");

    PbPropertyNode* AddProperty(const std::string& name, const std::string& type, const std::string& modifier = "",
                                bool optional = false, const std::string& defaultValue = "");

    PbTextNode* AddText(const std::string& text);

protected:
    bool AcceptsChild(PbNodeType t) const override;

private:
    std::string name_;
    bool sendable_;
};

/* ============================================================
 *                   Class 节点：PbClassNode
 * ============================================================
 */
class PbClassNode : public PbBaseNodeTree {
public:
    explicit PbClassNode(std::string name, std::string iName) : name_(std::move(name)), iName_(std::move(iName)) {}

    PbNodeType GetNodeType() const override;

    std::string GetNodeName() const override;

    std::string GetTreeNodeStr() override;

    /**
     * @brief 添加注解（例如 "@Sendable"）
     * @param annotation 注解名称，不需要带 "@"（内部自动添加）
     * @example AddAnnotation("Sendable");  // 输出为 "@Sendable"
     */
    void AddAnnotation(const std::string& annotation);

    PbPropertyNode* AddProperty(const std::string& name, const std::string& type, const std::string& modifier = "",
                                bool optional = false, const std::string& defaultValue = "");

    PbFunNode* AddMethod(const std::string& name, const std::string& returnType = "void",
                         const std::string& modifier = "");

    PbTextNode* AddText(const std::string& text);

protected:
    bool AcceptsChild(PbNodeType t) const override;

private:
    std::string name_;
    std::string iName_;
    std::vector<std::string> annotations_;  // 注解列表（每个字符串对应一个注解）
};

/* ============================================================
 *                   属性节点：PbPropertyNode
 * ------------------------------------------------------------
 *  表示类或接口中的字段。
 * ============================================================
 */
class PbPropertyNode : public PbBaseNodeTree {
public:
    PbPropertyNode(std::string name, std::string type, std::string modifier = "", bool optional = false,
                   std::string defaultValue = "")
        : name_(std::move(name)),
          type_(std::move(type)),
          modifier_(std::move(modifier)),
          optional_(optional),
          defaultValue_(std::move(defaultValue))
    {}

    PbNodeType GetNodeType() const override;

    std::string GetNodeName() const override;

    std::string GetTreeNodeStr() override;

private:
    std::string name_;
    std::string type_;
    std::string modifier_;
    bool optional_;
    std::string defaultValue_;
};

/* ============================================================
 *                  函数节点：PbFunNode
 * ------------------------------------------------------------
 *  表示类或接口中的函数成员。
 * ============================================================
 */
class PbFunNode : public PbBaseNodeTree {
public:
    struct Param {
        std::string name;
        std::string type;
        bool optional = false;
        std::string defaultValue;
    };

    explicit PbFunNode(std::string name = "", std::string returnType = "void", std::string modifier = "")
        : name_(std::move(name)), returnType_(std::move(returnType)), modifier_(std::move(modifier))
    {}

    PbNodeType GetNodeType() const override;

    std::string GetNodeName() const override;

    PbFunNode& AddParam(const std::string& name, const std::string& type, bool optional = false,
                        const std::string& defaultValue = "");

    PbFunNode& SetBody(const std::string& body);

    std::string GetTreeNodeStr() override;

private:
    std::string name_;
    std::vector<Param> params_;
    std::string returnType_;
    std::string modifier_;
    std::string body_;
};

/* ============================================================
 *                   文本节点：PbTextNode
 * ------------------------------------------------------------
 *  直接输出一行文字（常用于 import、空行或注释）。
 * ============================================================
 */
class PbTextNode : public PbBaseNodeTree {
public:
    explicit PbTextNode(std::string text) : text_(std::move(text)) {}

    PbNodeType GetNodeType() const override;

    std::string GetTreeNodeStr() override;

private:
    std::string text_;
};

/* ============================================================
 *               通用辅助函数：AddNodeSafe 系列
 * ------------------------------------------------------------
 *  用途：
 *    当 parent 可能是 PbFileNode 或 PbNsNode 时，
 *    提供统一、安全的节点添加接口，避免手动 dynamic_cast。
 *
 *  示例：
 *    PbInterfaceNode* iface = AddInterfaceSafe(parent, "IPerson");
 *    PbClassNode* cls = AddClassSafe(parent, "Person", "IPerson");
 *
 *  原理：
 *    通过检查 parent->GetNodeType()，自动选择正确的 AddNode 调用。
 * ============================================================
 */

/**
 * 通用模板：在未知父节点类型（PbFileNode 或 PbNsNode）时安全地添加指定类型节点。
 */
template <typename NodeT, typename... Args>
NodeT* AddNodeSafe(PbBaseNodeTree* parent, Args&&... args)
{
    if (!parent) {
        return nullptr;
    }

    switch (parent->GetNodeType()) {
        case PB_NODE_TYPE_FILE_E: {
            auto* file = dynamic_cast<PbFileNode*>(parent);
            return file ? file->AddNode<NodeT>(std::forward<Args>(args)...) : nullptr;
        }
        case PB_NODE_TYPE_NAMESPACE_E: {
            auto* ns = dynamic_cast<PbNsNode*>(parent);
            return ns ? ns->AddNode<NodeT>(std::forward<Args>(args)...) : nullptr;
        }
        default:
            // 不支持其他类型的父节点
            return nullptr;
    }
}

/**
 * 安全添加 Namespace 节点。
 * 支持 parent 为 PbFileNode 或 PbNsNode。
 */
inline PbNsNode* AddNamespaceSafe(PbBaseNodeTree* parent, const std::string& name)
{
    return AddNodeSafe<PbNsNode>(parent, name);
}

/**
 * 安全添加 Interface 节点。
 * 支持 parent 为 PbFileNode 或 PbNsNode。
 */
inline PbInterfaceNode* AddInterfaceSafe(PbBaseNodeTree* parent, const std::string& name, bool sendable)
{
    return AddNodeSafe<PbInterfaceNode>(parent, name, sendable);
}

/**
 * 安全添加 Class 节点。
 * 支持 parent 为 PbFileNode 或 PbNsNode。
 */
inline PbClassNode* AddClassSafe(PbBaseNodeTree* parent, const std::string& name, const std::string& interfaceName)
{
    return AddNodeSafe<PbClassNode>(parent, name, interfaceName);
}

/**
 * 安全添加 Enum 节点。
 * 支持 parent 为 PbFileNode 或 PbNsNode。
 */
inline PbEnumNode* AddEnumSafe(PbBaseNodeTree* parent, const std::string& name)
{
    return AddNodeSafe<PbEnumNode>(parent, name);
}

}  // namespace arkts
}  // namespace compiler
}  // namespace protobuf
}  // namespace google

#endif  // TURBO_TRANS_ARKTS_GENERATOR_NODE_H
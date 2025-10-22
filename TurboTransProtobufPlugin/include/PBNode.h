#pragma once

#include <string>
#include <vector>
#include <sstream>
#include <memory>
#include <utility>
#include <algorithm>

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
    PbBaseNodeTree() : spaceCount_(0) {}
    virtual ~PbBaseNodeTree() = default;

    virtual PbNodeType GetNodeType() const {
        return PB_NODE_TYPE_BASE_E;
    }

    // 生成当前节点及其所有子节点的字符串表示
    virtual std::string GetTreeNodeStr() {
        std::ostringstream ss;
        for (const auto& c : children_) {
            ss << c->GetTreeNodeStr();
        }
        return ss.str();
    }
    
    // 获取节点名称的虚函数（由子类实现）
    virtual std::string GetNodeName() const {
        return ""; // 基类默认返回空字符串
    }
    
    // 获取树结构
    std::string GetTreeStructure(int level = 0) {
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
    std::string GetNodeTypeName() const {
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
    
    PbTextNode* AddText(const std::string& text) {
        return AddNode<PbTextNode>(text);
    }

    // 缩进控制，每一级默认增加 2 个空格
    std::string GetSpaceStr() const {
        return std::string(std::max(0, spaceCount_) * 2, ' ');
    }
    
    void SetSpaceCount(int count) {
        spaceCount_ = count;
    }

    // 默认每增加一级子节点，缩进 +1
    virtual int GetChildIndentOffset() const {
        return 1;
    }

    // 添加子节点
    virtual void PushBack(std::unique_ptr<PbBaseNodeTree> child) {
        if (!child) {
           return;
        }
        child->SetSpaceCount(spaceCount_ + GetChildIndentOffset());
        children_.push_back(std::move(child));
    }

    virtual bool AcceptsChild(PbNodeType /*childType*/) const {
        return false;
    }

    // 创建并添加子节点
    template<typename T, typename... Args>
    T* AddNode(Args&&... args) {
        auto node = std::make_unique<T>(std::forward<Args>(args)...);
        if (!AcceptsChild(node->GetNodeType())) {
            return nullptr;
        }
        T* raw = node.get();
        PushBack(std::move(node));
        return raw;
    }

    std::vector<std::unique_ptr<PbBaseNodeTree>> children_;
    int spaceCount_;
    
private:
    PbBaseNodeTree(const PbBaseNodeTree&) = delete;
    PbBaseNodeTree& operator=(const PbBaseNodeTree&) = delete;
};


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
    
    PbNodeType GetNodeType() const override {
        return PB_NODE_TYPE_FILE_E;
    }

    // 顶层节点不增加缩进
    int GetChildIndentOffset() const override {
        return 0;
    }
    
    std::string GetNodeName() const override {
        return fileName_;
    }

    std::string GetTreeNodeStr() override {
        std::ostringstream ss;
        ss << "// Auto-generated ArkTS file: " << fileName_ << "\n\n";
        for (const auto& c : children_) {
            ss << c->GetTreeNodeStr();
        }
        return ss.str();
    }
    
    PbImportNode* AddImport(const std::string& importedSymbols, const std::string& source) {
        return AddNode<PbImportNode>(importedSymbols, source);
    }

    PbNsNode* AddNamespace(const std::string& name) {
        return AddNode<PbNsNode>(name);
    }
    
    PbInterfaceNode* AddInterface(const std::string& name) {
        return AddNode<PbInterfaceNode>(name);
    }

    PbClassNode* AddClass(const std::string& name, const std::string& iName) {
        return AddNode<PbClassNode>(name, iName);
    }
    
    PbPropertyNode* AddProperty(const std::string& name, const std::string& type,
                                const std::string& modifier = "", bool optional = false,
                                const std::string& defaultValue = "") {
        return AddNode<PbPropertyNode>(name, type, modifier, optional, defaultValue);
    }
    
    PbFunNode* AddMethod(const std::string& name, const std::string& returnType = "void",
                         const std::string& modifier = "") {
        return AddNode<PbFunNode>(name, returnType, modifier);
    }
    
    PbEnumNode* AddEnum(const std::string& name) {
        return AddNode<PbEnumNode>(name);
    }
    
    PbTextNode* AddText(const std::string& text) {
        return AddNode<PbTextNode>(text);
    }

protected:
    bool AcceptsChild(PbNodeType t) const override {
        return t == PB_NODE_TYPE_IMPORT_E ||
                t == PB_NODE_TYPE_NAMESPACE_E ||
                t == PB_NODE_TYPE_INTERFACE_E ||
                t == PB_NODE_TYPE_CLASS_E ||
                t == PB_NODE_TYPE_ENUM_E ||
                t == PB_NODE_TYPE_PROPERTY_E ||
                t == PB_NODE_TYPE_FUN_E ||
                t == PB_NODE_TYPE_TEXT_E;
    }

private:
    std::string fileName_;
};

/* ============================================================
 *                   Import 节点：PbImportNode
 * ============================================================
 */
class PbImportNode : public PbBaseNodeTree {
public:
    PbImportNode(std::string importedSymbols, std::string source)
        : importedSymbols_(std::move(importedSymbols)), source_(std::move(source)) {}

    PbNodeType GetNodeType() const override {
        return PB_NODE_TYPE_IMPORT_E;
    }
    
    // 实现 GetNodeName 方法，返回节点的名称
    std::string GetNodeName() const override {
        return importedSymbols_;
    }

    std::string GetTreeNodeStr() override {
        std::ostringstream ss;
        ss << GetSpaceStr() << "import { " << importedSymbols_ << " } from '" << source_ << "';\n";
        return ss.str();
    }

private:
    std::string importedSymbols_;  // 存储导入的符号
    std::string source_;           // 存储源模块
};


/* ============================================================
 *                   Namespace 节点：PbNsNode
 * ============================================================
 */
class PbNsNode : public PbBaseNodeTree {
public:
    explicit PbNsNode(std::string name) : name_(std::move(name)) {}
    
    PbNodeType GetNodeType() const override {
        return PB_NODE_TYPE_NAMESPACE_E;
    }
    
    std::string GetNodeName() const override {
        return name_;
    }

    std::string GetTreeNodeStr() override {
        std::ostringstream ss;
        ss << GetSpaceStr() << "export namespace " << name_ << " {\n";
        for (const auto& c : children_) {
            ss << c->GetTreeNodeStr();
        }
        ss << GetSpaceStr() << "}\n";
        return ss.str();
    }
    
    PbNsNode* AddNamespace(const std::string& name) {
        return AddNode<PbNsNode>(name);
    }
    
    PbInterfaceNode* AddInterface(const std::string& name) {
        return AddNode<PbInterfaceNode>(name);
    }

    PbClassNode* AddClass(const std::string& name, const std::string& iName) {
        return AddNode<PbClassNode>(name, iName);
    }
    
    PbEnumNode* AddEnum(const std::string& name) {
        return AddNode<PbEnumNode>(name);
    }
    
    PbTextNode* AddText(const std::string& text) {
        return AddNode<PbTextNode>(text);
    }

protected:
    bool AcceptsChild(PbNodeType t) const override {
        return t == PB_NODE_TYPE_NAMESPACE_E ||
                t == PB_NODE_TYPE_INTERFACE_E ||
                t == PB_NODE_TYPE_CLASS_E ||
                t == PB_NODE_TYPE_ENUM_E ||
                t == PB_NODE_TYPE_TEXT_E;
    }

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
    
    PbNodeType GetNodeType() const override {
        return PB_NODE_TYPE_ENUM_E;
    }
    
    std::string GetNodeName() const override {
        return name_;
    }

    std::string GetTreeNodeStr() override {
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

    void AddValue(std::string name, int number) {
        values_.emplace_back(std::move(name), number);
    }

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
    explicit PbInterfaceNode(std::string name) : name_(std::move(name)) {}
    
    PbNodeType GetNodeType() const override {
        return PB_NODE_TYPE_INTERFACE_E;
    }
    
    std::string GetNodeName() const override {
        return name_;
    }

    std::string GetTreeNodeStr() override {
        std::ostringstream ss;
        ss << GetSpaceStr() << "export interface " << name_ << " {\n";
        for (const auto& c : children_) {
            ss << c->GetTreeNodeStr();
        }
        ss << GetSpaceStr() << "}\n";
        return ss.str();
    }
    
    PbPropertyNode* AddProperty(const std::string& name, const std::string& type,
                                const std::string& modifier = "", bool optional = false,
                                const std::string& defaultValue = "") {
        return AddNode<PbPropertyNode>(name, type, modifier, optional, defaultValue);
    }

    PbTextNode* AddText(const std::string& text) {
        return AddNode<PbTextNode>(text);
    }

protected:
    bool AcceptsChild(PbNodeType t) const override {
        return t == PB_NODE_TYPE_PROPERTY_E ||
                t == PB_NODE_TYPE_TEXT_E;
    }

private:
    std::string name_;
};


/* ============================================================
 *                   Class 节点：PbClassNode
 * ============================================================
 */
class PbClassNode : public PbBaseNodeTree {
public:
    explicit PbClassNode(std::string name, std::string iName)
        : name_(std::move(name)), iName_(std::move(iName)) {}

    PbNodeType GetNodeType() const override {
        return PB_NODE_TYPE_CLASS_E;
    }
    
    std::string GetNodeName() const override {
        return name_;
    }

    std::string GetTreeNodeStr() override {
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
     * 
     * @param annotation 注解名称，不需要带 "@"（内部自动添加）
     * @example AddAnnotation("Sendable");  // 输出为 "@Sendable"
     */
    void AddAnnotation(const std::string& annotation)
    {
        if (!annotation.empty()) {
            annotations_.push_back(annotation);
        }
    }

    PbPropertyNode* AddProperty(const std::string& name, const std::string& type,
                                const std::string& modifier = "", bool optional = false,
                                const std::string& defaultValue = "") {
        return AddNode<PbPropertyNode>(name, type, modifier, optional, defaultValue);
    }

    PbFunNode* AddMethod(const std::string& name, const std::string& returnType = "void",
                         const std::string& modifier = "") {
        return AddNode<PbFunNode>(name, returnType, modifier);
    }

    PbTextNode* AddText(const std::string& text) {
        return AddNode<PbTextNode>(text);
    }

protected:
    bool AcceptsChild(PbNodeType t) const override {
        return t == PB_NODE_TYPE_PROPERTY_E ||
                t == PB_NODE_TYPE_FUN_E ||
                t == PB_NODE_TYPE_TEXT_E;
    }

private:
    std::string name_;
    std::string iName_;
    std::vector<std::string> annotations_; // 注解列表（每个字符串对应一个注解）
};

/* ============================================================
 *                   属性节点：PbPropertyNode
 * ------------------------------------------------------------
 *  表示类或接口中的字段。
 * ============================================================
 */
class PbPropertyNode : public PbBaseNodeTree {
public:
    PbPropertyNode(std::string name, std::string type, std::string modifier = "",
                   bool optional = false, std::string defaultValue = "")
        : name_(std::move(name)), type_(std::move(type)),
          modifier_(std::move(modifier)), optional_(optional),
          defaultValue_(std::move(defaultValue)) {}

    PbNodeType GetNodeType() const override {
        return PB_NODE_TYPE_PROPERTY_E;
    }
    
    std::string GetNodeName() const override {
        return name_;
    }

    std::string GetTreeNodeStr() override {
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

    explicit PbFunNode(std::string name = "", std::string returnType = "void",
                       std::string modifier = "")
        : name_(std::move(name)), returnType_(std::move(returnType)),
          modifier_(std::move(modifier)) {}

    PbNodeType GetNodeType() const override {
        return PB_NODE_TYPE_FUN_E;
    }
    
    std::string GetNodeName() const override {
        return name_;
    }

    PbFunNode& AddParam(const std::string& name, const std::string& type,
                        bool optional = false, const std::string& defaultValue = "") {
        params_.push_back(Param{ name, type, optional, defaultValue });
        return *this;
    }

    PbFunNode& SetBody(const std::string& body) {
        body_ = body;
        return *this;
    }

    std::string GetTreeNodeStr() override {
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
    
    PbNodeType GetNodeType() const override {
        return PB_NODE_TYPE_TEXT_E;
    }

    std::string GetTreeNodeStr() override {
        return GetSpaceStr() + text_ + "\n";
    }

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
template<typename NodeT, typename... Args>
inline NodeT* AddNodeSafe(PbBaseNodeTree* parent, Args&&... args)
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
inline PbInterfaceNode* AddInterfaceSafe(PbBaseNodeTree* parent, const std::string& name)
{
    return AddNodeSafe<PbInterfaceNode>(parent, name);
}

/**
 * 安全添加 Class 节点。
 * 支持 parent 为 PbFileNode 或 PbNsNode。
 */
inline PbClassNode* AddClassSafe(PbBaseNodeTree* parent, const std::string& name,
                                 const std::string& interfaceName)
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
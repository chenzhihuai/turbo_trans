//
// Created on 2025/10/10.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".

#ifndef MYAPPLICATION_PBNODE_H
#define MYAPPLICATION_PBNODE_H

#include <string>
#include <vector>

#ifdef __TEST_PB_NODE__
#define LOG_TAG "testTag"
#include "hilog/log.h"
#endif

using namespace std;

typedef enum PbNodeType {
    PB_NODE_TYPE_NS_E,
    PB_NODE_TYPE_CLASS_E,
    PB_NODE_TYPE_FUNCTION_E,
    PB_NODE_TYPE_PROPERTY_E,
    PB_NODE_TYPE_IMPORT_E,
    PB_NODE_TYPE_FILE_E,

    PB_NODE_TYPE_OTHER = 255
} PbNodeType;

/********---start base node*****---*/
class PbBaseNodeTree {
public:
    virtual PbNodeType GetNodeType() const = 0;
    virtual string GetTreeNodeStr() = 0;

    string GetSpaceStr();
    void PushBack(PbBaseNodeTree *node);

    vector<PbBaseNodeTree *> *GetChildren() {
        return &children_;
    }
    virtual ~PbBaseNodeTree() {
        for (auto item : children_) {
#ifdef __TEST_PB_NODE__
            OH_LOG_INFO(LOG_APP, "free node type:%{public}d", item->GetNodeType());
#endif
            delete item;
        }
    }

protected:
    vector<PbBaseNodeTree *> children_;
    int spaceCount_ = 0; // format: add space count
    string spaceStr_ = "";
};
/********---start base node*****---*/

/********---start namespace node*****---*/
class PbNsNode : public PbBaseNodeTree {
public:
    PbNsNode(string name) {
        nameSpaceInfo_ = name;
    }
    PbNodeType GetNodeType() const {
        return PB_NODE_TYPE_NS_E;
    }
    string GetTreeNodeStr();
private:
    string nameSpaceInfo_;
};
/********---end namespace node*****---*/

/********---start class node*****---*/
class PbClassNode : public PbBaseNodeTree {
public:
    PbClassNode(string name) {
        nameInfo_ = name;
    }
    PbNodeType GetNodeType() const {
        return PB_NODE_TYPE_CLASS_E;
    }
    string GetTreeNodeStr();
private:
    string nameInfo_;
};
/********---end class node*****---*/

/********---start function node*****---*/
class PbFunNode : public PbBaseNodeTree {
public:
    PbFunNode(string name, string param, string body, string returnType, bool isStatic = false) {
        name_ = name;
        param_ = param;
        body_ = body;
        returnType_ = returnType;
        isStatic_ = isStatic;
    }
    PbNodeType GetNodeType() const {
        return PB_NODE_TYPE_FUNCTION_E;
    }
    string GetTreeNodeStr();
    string GetFormatBodyStr();
private:
    string name_;
    string param_;
    string body_;
    string returnType_;
    bool isStatic_;
};
/********---end function node*****---*/

/********---start property node*****---*/
template <typename T>
class PbPropertyNode : public PbBaseNodeTree {
public:
    PbPropertyNode(string name, string type, T defaultValue, bool isRequire = false) {
        name_ = name;
        propertyType_ = type;
        defaultValue_ = defaultValue;
        isRequire_ = isRequire;
    }
    PbNodeType GetNodeType() const {
        return PB_NODE_TYPE_PROPERTY_E;
    }
    string GetTreeNodeStr() {
        string str = "";

        str += GetSpaceStr();
    
        str += name_;
        if (!isRequire_) {
            str += "?";
        }
        str += ": ";
        str += propertyType_;
    
        str+= ";\n";
    
        return str;
    }
private:
    string name_;
    string propertyType_;
    T defaultValue_;
    bool isRequire_;
};
/********---end property node*****---*/

/********---start import node*****---*/
class PbImportNode : public PbBaseNodeTree {
public:
    PbImportNode(string name) {
        importInfo_ = name;
    }
    PbNodeType GetNodeType() const {
        return PB_NODE_TYPE_IMPORT_E;
    }
    string GetTreeNodeStr();
private:
    string importInfo_;
};
/********---end import node*****---*/

/********---start file node*****---*/
class PbFileNode : public PbBaseNodeTree {
public:
    PbFileNode(string info) {
        info_ = info;
    }
    PbNodeType GetNodeType() const {
        return PB_NODE_TYPE_FILE_E;
    }
    string GetTreeNodeStr();
    string GetInfo() {
        return info_;
    }
private:
    string info_;
};
/********---end file node*****---*/

void FileNodeTreeManage(PbFileNode *fileNode);
string GetTreeNodeStrByFileName(string fileName);
void FileNodeTreeDestory();

#endif // MYAPPLICATION_PBNODE_H

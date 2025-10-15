//
// Created on 2025/10/10.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".

#include "PBNode.h"
#include <map>

#define FORMAT_SPACE_COUNT_DEFAULT 1
#define FORMAT_SPACE_STR_DEFAULT "  "
#define FORMAT_BODY_SPLIT_STR "\n"
#define POS_EOF -1

static map<string, PbFileNode *> g_fileNodeMap;

string PbBaseNodeTree::GetSpaceStr() {
    if (spaceStr_ != "") {
        return spaceStr_;
    }
    if (this->spaceCount_ > 0) {
        for (int i = 0; i < this->spaceCount_; i++) {
            spaceStr_ += FORMAT_SPACE_STR_DEFAULT;
        }
    }
    
    return spaceStr_;
}

void PbBaseNodeTree::PushBack(PbBaseNodeTree *node) {
    PbNodeType type = GetNodeType();
    if ((type != PB_NODE_TYPE_FILE_E) && (type != PB_NODE_TYPE_IMPORT_E)) {
        node->spaceCount_ = spaceCount_ + FORMAT_SPACE_COUNT_DEFAULT;
    }
    children_.push_back(node);
}

string PbFileNode::GetTreeNodeStr() {
    string str = "// " + this->info_ + ".proto\n";

    for (auto &item: this->children_) {
        if (item->GetNodeType() != PB_NODE_TYPE_IMPORT_E) {
            continue;
        }
        str += item->GetTreeNodeStr();
    }
    str += "\n";
    for (auto &item: this->children_) {
        if (item->GetNodeType() == PB_NODE_TYPE_IMPORT_E) {
            continue;
        }
        str += item->GetTreeNodeStr();
    }

    return str;
}

string PbImportNode::GetTreeNodeStr() {
    if (this->children_.size() > 0) {
        // print
    }
    return importInfo_ + "\n";
}

string PbNsNode::GetTreeNodeStr() {
    string str = "";

    str += GetSpaceStr();
    str += "export namespace " + this->nameSpaceInfo_ + " {\n";

    PbNodeType type = PB_NODE_TYPE_OTHER;
    for (auto &item: this->children_) {
        type = item->GetNodeType();
        if ((type != PB_NODE_TYPE_FUNCTION_E) && (type != PB_NODE_TYPE_CLASS_E) && (type != PB_NODE_TYPE_NS_E)) {
            continue;
        }
        str += item->GetTreeNodeStr();
    }
    str += GetSpaceStr();
    str+= "}\n";

    return str;
}

string PbClassNode::GetTreeNodeStr()  {
    string str = "";

    str += GetSpaceStr();
    str += "@Sendable\n";

    str += GetSpaceStr();
    str += "export class " + this->nameInfo_ + " {\n";

    PbNodeType type = PB_NODE_TYPE_OTHER;
    for (auto &item: this->children_) {
        type = item->GetNodeType();
        if ((type != PB_NODE_TYPE_FUNCTION_E) && (type != PB_NODE_TYPE_PROPERTY_E)) {
            continue;
        }
        str += item->GetTreeNodeStr();
    }

    str += GetSpaceStr();
    str+= "}\n";

    return str;
}

string PbFunNode::GetFormatBodyStr() {
    string str = "";

    int nPos = 0;
    string bodyTemp = body_;
    nPos = bodyTemp.find(FORMAT_BODY_SPLIT_STR);
    while (nPos != POS_EOF) {
        string temp = bodyTemp.substr(0, nPos);
        str += GetSpaceStr() + FORMAT_SPACE_STR_DEFAULT;
        str += temp + "\n";
        bodyTemp = bodyTemp.substr(nPos + strlen(FORMAT_BODY_SPLIT_STR));
        nPos = bodyTemp.find(FORMAT_BODY_SPLIT_STR);
    }

    str += GetSpaceStr() + FORMAT_SPACE_STR_DEFAULT;
    str += bodyTemp + "\n";
    return str;
}

string PbFunNode::GetTreeNodeStr()  {
    string str = "";

    str += GetSpaceStr();
    str += "public ";
    if (isStatic_) {
        str += "static ";
    }
    
    str += this->name_ + "(";
    if (param_ != "") {
        str += param_;
    }
    str += ")";
    
    if (returnType_ != "") {
        str += ": " + returnType_;
    }
    str += " {\n";
    if (body_ != "") {
        str += GetFormatBodyStr();
    }
    str += GetSpaceStr();
    str += "}\n";

    return str;
}

void FileNodeTreeManage(PbFileNode *fileNode) {   
    g_fileNodeMap[fileNode->GetInfo()] = fileNode;
}

string GetTreeNodeStrByFileName(string fileName) {
    string str = "";
    for (auto it = g_fileNodeMap.begin(); it != g_fileNodeMap.end(); ++it) {
        if (it->first == fileName) {
            str = it->second->GetTreeNodeStr();
        }
    }
    return str;
}

void FileNodeTreeDestory() {
    for (auto it = g_fileNodeMap.begin(); it != g_fileNodeMap.end(); ++it) {
        delete it->second;
    }
    g_fileNodeMap.clear();
}
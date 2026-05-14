#!/bin/bash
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
# TurboTransProtobufPlugin 构建脚本
# 此脚本用于构建所有平台的插件包

# 启用严格模式：命令失败时立即退出
set -e

# 显示执行的命令
# set -x

# 输出颜色定义
GREEN="\033[0;32m"
YELLOW="\033[0;33m"
RED="\033[0;31m"
NC="\033[0m" # No Color

# 成功提示函数
success() {
    echo -e "${GREEN}✓ $1${NC}"
}

# 警告提示函数
warning() {
    echo -e "${YELLOW}! $1${NC}"
}

# 错误提示函数
error() {
    echo -e "${RED}✗ $1${NC}"
}

# 进度提示函数
progress() {
    echo -e "${YELLOW}➜ $1${NC}"
}

# 中断处理函数
cleanup() {
    echo -e "\n${YELLOW}脚本中断！正在清理...${NC}"
    # 切换回原始工作目录（如果设置了的话）
    if [ -n "$ORIGINAL_DIR" ]; then
        cd "$ORIGINAL_DIR"
    fi
    echo -e "${GREEN}清理完成！${NC}"
    exit 1
}

# 注册中断处理
trap cleanup SIGINT SIGTERM

# 保存原始工作目录
ORIGINAL_DIR=$(pwd)

echo -e "${GREEN}==========================================${NC}"
echo -e "${GREEN}TurboTransProtobufPlugin 构建脚本${NC}"
echo -e "${GREEN}==========================================${NC}"

# 构建函数
build_platform() {
    local platform_dir="$1"
    local use_force="$2"
    local npm_install_cmd="npm install"
    
    if [ "$use_force" = true ]; then
        npm_install_cmd="npm install --force"
    fi
    
    echo -e "\n${GREEN}构建平台: ${platform_dir}${NC}"
    echo -e "${GREEN}------------------------------------------${NC}"
    
    progress "切换到目录: $platform_dir"
    cd "$platform_dir"
    
    progress "安装依赖: $npm_install_cmd"
    $npm_install_cmd
    success "依赖安装完成"
    
    progress "构建插件: npm run build:build_plugin"
    npm run build:build_plugin
    success "插件构建完成"
    
    progress "打包插件: npm pack"
    npm pack
    success "插件打包完成"
    
    # 切换回原始目录
    cd "$ORIGINAL_DIR"
    echo -e "${GREEN}------------------------------------------${NC}"
    success "平台 ${platform_dir} 构建完成"
}

# 构建PBPlugin函数
build_pbplugin() {
    local platform_dir="$1"
    
    echo -e "\n${GREEN}构建PBPlugin${NC}"
    echo -e "${GREEN}------------------------------------------${NC}"
    
    progress "切换到目录: $platform_dir"
    cd "$platform_dir"
    
    progress "安装依赖: npm install"
    npm install
    success "依赖安装完成"
    
    progress "编译TypeScript: npx tsc"
    npx tsc
    success "TypeScript编译完成"
    
    progress "打包插件: npm pack"
    npm pack
    success "插件打包完成"
    
    # 切换回原始目录
    cd "$ORIGINAL_DIR"
    echo -e "${GREEN}------------------------------------------${NC}"
    success "PBPlugin 构建完成"
}

# 主构建流程

# 1. 构建Linux平台
build_platform "../linux" true

# 2. 构建Windows平台
build_platform "../windows" true

# 3. 构建macOS x86_64平台
build_platform "../macos-x86_64" true

# 4. 构建macOS arm64平台
build_platform "../macos-arm64" true

# 5. 构建PBPlugin
build_pbplugin "../PBPlugin"

echo -e "\n${GREEN}==========================================${NC}"
echo -e "${GREEN}所有平台构建完成！${NC}"
echo -e "${GREEN}==========================================${NC}"

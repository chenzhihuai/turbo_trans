# Minimum version
cmake_minimum_required(VERSION 3.5)
project(protoc_arkts_grpc)
set(CMAKE_CXX_STANDARD 17)
set(PLUGIN_NAME "protoc_arkts_grpc")

# 1. 编译动态库（不需要链接 protobuf）
add_library(protoc_arkts_grpc SHARED ./src/protobuf_rpc.cpp)
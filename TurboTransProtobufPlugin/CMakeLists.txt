# Minimum version
cmake_minimum_required(VERSION 3.5)
project(protoc-gen-ArkTSPlugin)

set(PLUGIN_NAME "protoc-gen-ArkTSPlugin")

add_compile_options(-D_FORTIFY_SOURCE=2)
set(protobuf_BUILD_SHARED_LIBS OFF)
set(protobuf_BUILD_TESTS OFF)
set(protobuf_WITH_ZLIB OFF)
set(CMAKE_EXE_LINKER_FLAGS "-static -static-libgcc -static-libstdc++") # MinGW 下静态链接 (避免依赖 DLL)

set(PROTOBUF_SRC_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../third_party/protobuf")
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)
add_subdirectory(${PROTOBUF_SRC_DIR} "${CMAKE_BINARY_DIR}/protobuf")

# 可执行文件
add_executable(${PLUGIN_NAME}
    src/arkts_generator.cpp
    src/arkts_generator_node.cpp
    src/arkts_generator_options.cpp
    src/arkts_generator_logger.cpp
    src/arkts_generator_error.cpp)

# 链接 protobuf
target_link_libraries(${PLUGIN_NAME}
    PRIVATE
    protobuf::libprotobuf
    protobuf::libprotoc
)

# 头文件目录
target_include_directories(${PLUGIN_NAME}
    PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}/include
    ${PROTOBUF_SRC_DIR}/src
)
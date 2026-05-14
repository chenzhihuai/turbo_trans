# Minimum version
cmake_minimum_required(VERSION 3.5)
project(protoc-gen-ArkTS)
set(CMAKE_CXX_STANDARD 17)
set(PLUGIN_NAME "protoc-gen-ArkTS")

add_compile_options(-D_FORTIFY_SOURCE=2)
set(protobuf_BUILD_SHARED_LIBS OFF)
set(protobuf_BUILD_TESTS OFF)
set(protobuf_WITH_ZLIB OFF)

if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE "Release")
endif()

IF(WIN32)
    set(CMAKE_EXE_LINKER_FLAGS "-static -static-libgcc -static-libstdc++") # MinGW 下静态链接 (避免依赖 DLL)
ENDIF()

IF(APPLE)
    set(CMAKE_THREAD_LIBS_INIT "-lpthread")
    set(CMAKE_HAVE_THREADS_LIBRARY 1)
    set(CMAKE_USE_WIN32_THREADS_INIT 0)
    set(CMAKE_USE_PTHREADS_INIT 1)
    set(THREADS_PREFER_PTHREAD_FLAG ON)
ENDIF()

set(PROTOBUF_SRC_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../third_party/protobuf")
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_DEBUG ${CMAKE_BINARY_DIR}/bin)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_RELEASE ${CMAKE_BINARY_DIR}/bin)
add_subdirectory(${PROTOBUF_SRC_DIR} "${CMAKE_BINARY_DIR}/protobuf")

# 可执行文件
add_executable(${PLUGIN_NAME}
    src/arkts_generator.cpp
    src/arkts_generator_node.cpp
    src/arkts_generator_options.cpp
    src/arkts_generator_logger.cpp
    src/arkts_generator_error.cpp
    src/arkts_generator_util.cpp)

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
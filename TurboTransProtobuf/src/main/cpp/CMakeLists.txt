cmake_minimum_required(VERSION 3.5)
project(turbotransprotobuf)

# -----------------------
# 编译设置
# -----------------------
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -O3 -DNDEBUG -flto")
add_compile_options(-D_FORTIFY_SOURCE=2 -ftime-trace -Wno-pedantic)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE "Release")
endif()

# -----------------------
# 第三方路径
# -----------------------
set(NATIVERENDER_ROOT_PATH ${CMAKE_CURRENT_SOURCE_DIR})
set(PROTOBUF_SRC_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../../../../third_party/protobuf")
set(BOUNDSCHECK_SRC_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../../../../third_party/libboundscheck")

# -----------------------
# Protobuf 配置
# -----------------------
set(protobuf_BUILD_TESTS OFF CACHE BOOL "")
set(protobuf_WITH_ZLIB OFF CACHE BOOL "")
set(protobuf_ENABLE_UPB ON CACHE BOOL "")
set(protobuf_BUILD_PROTOBUF_UPB ON)
set(ABSL_PROPAGATE_CXX_STD ON CACHE BOOL "")

add_subdirectory(${PROTOBUF_SRC_DIR} ${CMAKE_BINARY_DIR}/protobuf)

# -----------------------
# Include 路径
# -----------------------
file(GLOB_RECURSE HEADER_FILES "${PROTOBUF_SRC_DIR}/upb/*.h")
include_directories(
    ${NATIVERENDER_ROOT_PATH}
    ${NATIVERENDER_ROOT_PATH}/include
    ${PROTOBUF_SRC_DIR}/src
    ${PROTOBUF_SRC_DIR}/src/include
    ${BOUNDSCHECK_SRC_DIR}/include
    # --- UPB include paths ---
    ${PROTOBUF_SRC_DIR}
    ${PROTOBUF_SRC_DIR}/upb
    ${PROTOBUF_SRC_DIR}/upb/base
    ${PROTOBUF_SRC_DIR}/upb/hash
    ${PROTOBUF_SRC_DIR}/upb/mem
    ${PROTOBUF_SRC_DIR}/upb/message
    ${PROTOBUF_SRC_DIR}/upb/mini_table
    ${PROTOBUF_SRC_DIR}/upb/mini_descriptor
    ${PROTOBUF_SRC_DIR}/upb/reflection
    ${PROTOBUF_SRC_DIR}/upb/text
    ${PROTOBUF_SRC_DIR}/upb/util
    ${PROTOBUF_SRC_DIR}/upb/wire
)

# -----------------------
# 生成共享库
# -----------------------


file(GLOB_RECURSE SOURCE_FILES
    "${NATIVERENDER_ROOT_PATH}/napi_init.cpp"
    "${NATIVERENDER_ROOT_PATH}/src/*.cpp"
    "${BOUNDSCHECK_SRC_DIR}/src/*.c"
)
add_library(turbotransprotobuf SHARED ${SOURCE_FILES})


# -----------------------
# 链接库
# -----------------------
# 直接 link protobuf::libprotobuf，upb 已内嵌
target_link_libraries(turbotransprotobuf PRIVATE
    protobuf::libprotobuf
    protobuf::libupb       # upb运行时库
)

# 其他依赖库
target_link_libraries(turbotransprotobuf PUBLIC
    libace_napi.z.so
    libhilog_ndk.z.so
    libhitrace_ndk.z.so
)

# 如果 GENERATED_DIR 已定义，添加 include
if(DEFINED GENERATED_DIR)
    target_include_directories(turbotransprotobuf PRIVATE ${GENERATED_DIR})
endif()

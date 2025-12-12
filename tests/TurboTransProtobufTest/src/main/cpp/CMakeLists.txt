# the minimum version of CMake.
cmake_minimum_required(VERSION 3.5.0)
project(turbotransprotobuftest)

set(NATIVERENDER_ROOT_PATH ${CMAKE_CURRENT_SOURCE_DIR})


set(NATIVERENDER_ROOT_PATH ${CMAKE_CURRENT_SOURCE_DIR})
add_compile_options(-D_FORTIFY_SOURCE=2)
SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -O3 -DNDEBUG -flto")
SET(CMAKE_EXPORT_COMPILE_COMMANDS on)
add_compile_options(-ftime-trace)

if(DEFINED PACKAGE_FIND_FILE)
    include(${PACKAGE_FIND_FILE})
endif()
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE "Release")
endif()
set(protobuf_BUILD_TESTS OFF)
set(protobuf_WITH_ZLIB OFF)
set(ABSL_PROPAGATE_CXX_STD ON)


set(PROTOBUF_SRC_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../third_party/protobuf")
set(BOUNDSCHECK_SRC_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../../../../../third_party/libboundscheck")
add_subdirectory(${PROTOBUF_SRC_DIR} "${CMAKE_BINARY_DIR}/protobuf")

include_directories(${NATIVERENDER_ROOT_PATH}
                    ${NATIVERENDER_ROOT_PATH}/include
                    ${PROTOBUF_SRC_DIR}/src/include
                    ${BOUNDSCHECK_SRC_DIR}/include
                    "${NATIVERENDER_ROOT_PATH}/../../../../../tests/TurboTransProtobufCommon/protobufs/cpp")

file(GLOB_RECURSE SOURCE_FILES
    "${NATIVERENDER_ROOT_PATH}/napi_init.cpp"
    "${NATIVERENDER_ROOT_PATH}/src/*.cpp"
    "${NATIVERENDER_ROOT_PATH}/../../../../../tests/TurboTransProtobufCommon/protobufs/cpp/*.cc"
    "${BOUNDSCHECK_SRC_DIR}/src/*.c"
)
add_library(turbotransprotobuftest SHARED ${SOURCE_FILES})
target_link_libraries(turbotransprotobuftest PRIVATE
                      protobuf::libprotobuf)
target_link_libraries(turbotransprotobuftest PUBLIC libace_napi.z.so libhilog_ndk.z.so)
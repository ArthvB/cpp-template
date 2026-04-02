cmake_minimum_required(VERSION 3.20)
project(playground_app VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_compile_options(-g -O0 -Wall -Wextra -Wshadow -Wconversion -Werror -I../include)

# include(cmake/Settings.cmake)
include(cmake/SourcesAndHeaders.cmake)

file(GLOB_RECURSE SOURCES "${SOURCE_DIR}/*.cpp")
file(GLOB_RECURSE HEADERS "${INCLUDE_DIR}/*.hpp")
file(GLOB_RECURSE LIBRARIES "${INCLUDE_DIR}/*.cpp")

add_executable(${PROJECT_NAME} ${SOURCES} ${HEADERS})

target_include_directories(${PROJECT_NAME} PUBLIC ${INCLUDE_DIR})
cmake_minimum_required(VERSION 3.20)
project(mediapipe_blender_godot VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_compile_options(-Wall -Wextra -Wshadow -Wconversion -Werror -I../include/my_lib)

set(SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/src")
set(INCLUDE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/include")

file(GLOB_RECURSE SOURCES "${SOURCE_DIR}/*.cpp")
file(GLOB_RECURSE HEADERS "${INCLUDE_DIR}/*.hpp")
file(GLOB_RECURSE LIBRARIES "${INCLUDE_DIR}/*.cpp")

message(STATUS ${HEADERS})

add_executable(${PROJECT_NAME} ${SOURCES} ${HEADERS})

target_include_directories(${PROJECT_NAME} PUBLIC ${INCLUDE_DIR})

message(STATUS "Projet configuré. Répertoire d'en-têtes : ${INCLUDE_DIR}")
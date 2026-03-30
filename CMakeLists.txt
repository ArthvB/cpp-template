cmake_minimum_required(VERSION 3.20)
project(mediapipe_blender_godot VERSION 0.1.0 LANGUAGES CXX)

add_library(myproj
  src/main.cpp
)
target_compile_features(mediapipe_blender_godot PUBLIC cxx_std_20)
target_include_directories(myproj
  PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
    $<INSTALL_INTERFACE:include>
)

add_executable(mpg_cli src/main.cpp)
target_link_libraries(myproj_cli PRIVATE myproj)

enable_testing()
add_subdirectory(libs)
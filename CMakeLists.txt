# Project settings
cmake_minimum_required(VERSION 3.20)
project(PLAYGROUND_APP VERSION 0.1.0 LANGUAGES CXX)

# Set cxx version
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Compilation options
add_compile_options(-g -O0 -Wall -Wextra -Wshadow -Wconversion -I../include -I../external/imgui -I../src -I../tests)

# Include the CMakeFiles contained in the cmake subfolder
include(cmake/Settings.cmake)
include(cmake/SourcesAndHeaders.cmake)
include(cmake/Mediapipe.cmake)

# Create the executable and link the librairies
add_executable(${PROJECT_NAME} ${EXE_SOURCES})

add_library(${PROJECT_NAME}_LIB STATIC ${HEADERS} ${SOURCES})
target_include_directories(
  ${PROJECT_NAME}_LIB
  PUBLIC
  $<INSTALL_INTERFACE:include>
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}/src
)

target_link_libraries(${PROJECT_NAME} PRIVATE ${PROJECT_NAME}_LIB vision_hand_landmarker)

# Create the units tests
if(${PROJECT_NAME}_ENABLE_UNIT_TESTING)
  enable_testing()
  message(STATUS "Build unit tests for the project.\n")
  add_subdirectory(tests)
endif()
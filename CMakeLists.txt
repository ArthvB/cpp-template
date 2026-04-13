# Project settings
cmake_minimum_required(VERSION 3.20)
project(PLAYGROUND_APP VERSION 0.1.0 LANGUAGES CXX)

# Set cxx version
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Import project's settings
include(cmake/Settings.cmake)

# Include the CMakeFiles contained in the cmake subfolder
if(${PROJECT_NAME}_BUILD_ON_CICD)
  add_compile_options(-g -O0 -Wall -Wextra -Wshadow -Wconversion -Werror -I../include -I../src -I../tests)
else()
  add_compile_options(-g -O0 -Wall -Wextra -Wshadow -Wconversion -I../include -I../external/imgui -I../src -I../tests)
  include(cmake/Mediapipe.cmake)
endif()

# Import the source and header files
include(cmake/SourcesAndHeaders.cmake)

# Create the library
add_library(${PROJECT_NAME}_LIB STATIC ${HEADERS} ${SOURCES})
target_include_directories(
  ${PROJECT_NAME}_LIB
  PUBLIC
  $<INSTALL_INTERFACE:include>
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}/src
)

# Create the executable and link the library
if(NOT ${PROJECT_NAME}_BUILD_ON_CICD)
  add_executable(${PROJECT_NAME} ${EXE_SOURCES})
  target_link_libraries(${PROJECT_NAME} PRIVATE ${PROJECT_NAME}_LIB vision_hand_landmarker)
endif()

# Create the units tests
if(${PROJECT_NAME}_ENABLE_UNIT_TESTING)
  enable_testing()
  message(STATUS "Build unit tests for the project.\n")
  add_subdirectory(tests)
endif()
# Project settings
cmake_minimum_required(VERSION 3.20)
project(PLAYGROUND_APP VERSION 0.1.0 LANGUAGES CXX)

# Set cxx version
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Import project's settings
include(cmake/Settings.cmake)

# Set compilation options
add_compile_options(-g -O0 -Wall -Wextra -Wshadow -Wconversion -Werror -I../include -I../src -I../tests)

# Include the CMakeFiles contained in the cmake subfolder
if(NOT BUILD_ON_CICD)
  include(cmake/Mediapipe.cmake)
endif()

# Import the source and header files
include(cmake/IncludeFiles.cmake)
if(NOT BUILD_ON_CICD)
  include(cmake/ExternalFiles.cmake)
endif()

# Create the executable and link the library
if(NOT BUILD_ON_CICD)
  add_executable(${PROJECT_NAME} ${EXE_SOURCES})
  target_link_libraries(${PROJECT_NAME} PRIVATE LIB_MEDIAPIPE LIB_TEST vision_hand_landmarker)
endif()

# Create the units tests
if(ENABLE_UNIT_TESTING)
  enable_testing()
  message(STATUS "Build unit tests for the project.\n")
  add_subdirectory(tests)
endif()
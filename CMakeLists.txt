# # Project settings
cmake_minimum_required(VERSION 3.20)
project(PLAYGROUND_APP VERSION 0.1.0 LANGUAGES CXX)

# # Set cxx version
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

set(CMAKE_BUILD_TYPE Debug)

# # Import project's settings
include(cmake/Settings.cmake)

# # Set compilation options
add_compile_options(-g -O0 -Wall -Wextra -Wshadow -Wconversion -Werror -g -O0 -I../include -I../src)# -I../tests)

# # Import the source and header files
include(cmake/IncludeFiles.cmake)
# include(cmake/ExternalFiles.cmake)

# # Create the executable and link the library
add_executable(${PROJECT_NAME} ${EXE_SOURCES})
target_link_libraries(${PROJECT_NAME} PRIVATE LIB_INCLUDE)

# # Create the units tests
# if(ENABLE_UNIT_TESTING)
#   enable_testing()
#   message(STATUS "Build unit tests for the project.\n")
#   add_subdirectory(tests)
# endif()
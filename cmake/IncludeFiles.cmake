# Set the main file
set(EXE_SOURCES ${CMAKE_CURRENT_SOURCE_DIR}/src/main.cpp)

#
# Create the librairies
#

# Test library
set(
    SOURCES_LIB_TEST
    ${CMAKE_CURRENT_SOURCE_DIR}/src/lib2/lib_int.cpp
)
set(
    HEADERS_LIB_TEST
    ${CMAKE_CURRENT_SOURCE_DIR}/include/lib2/lib_int.hpp
)
add_library(LIB_TEST STATIC ${HEADERS_LIB_TEST} ${SOURCES_LIB_TEST})
target_include_directories(
  LIB_TEST
  PUBLIC
  $<INSTALL_INTERFACE:include>
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}/src
)
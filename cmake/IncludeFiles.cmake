# Set the main file
set(EXE_SOURCES ${CMAKE_CURRENT_SOURCE_DIR}/src/main.cpp)

#
# Create the librairies
#
message(STATUS "${CMAKE_CURRENT_SOURCE_DIR}")
# Test library
set(
    SOURCES_INCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/src/calculator.cpp
)
set(
    HEADERS_INCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/include/calculator.hpp
)
add_library(LIB_INCLUDE STATIC ${HEADERS_INCLUDE} ${SOURCES_INCLUDE})
target_include_directories(
  LIB_INCLUDE
  PUBLIC
  $<INSTALL_INTERFACE:include>
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}/src
)
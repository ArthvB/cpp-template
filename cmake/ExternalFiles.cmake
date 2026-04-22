#
# Create the librairies
#

# Mediapipe librairy
set(
    SOURCES_LIB_MEDIAPIPE
    ${CMAKE_CURRENT_SOURCE_DIR}/src/lib_mediapipe/hand_landmarker.cpp
)
set(
    HEADERS_LIB_MEDIAPIPE
    ${CMAKE_CURRENT_SOURCE_DIR}/include/lib_mediapipe/hand_landmarker.hpp
)
add_library(LIB_MEDIAPIPE STATIC ${HEADERS_LIB_MEDIAPIPE} ${SOURCES_LIB_MEDIAPIPE})
target_include_directories(
  LIB_MEDIAPIPE
  PUBLIC
  $<INSTALL_INTERFACE:include>
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}/src
)
target_compile_options(LIB_MEDIAPIPE PRIVATE -w)
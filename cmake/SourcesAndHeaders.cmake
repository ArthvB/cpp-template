set(
    EXE_SOURCES
    ${CMAKE_CURRENT_SOURCE_DIR}/src/main.cpp
)

set(
    SOURCES
    ${CMAKE_CURRENT_SOURCE_DIR}/src/lib_mediapipe/hand_landmarker.cpp
    ${CMAKE_CURRENT_SOURCE_DIR}/src/lib2/lib_int.cpp
)

set(
    HEADERS
    ${CMAKE_CURRENT_SOURCE_DIR}/include/lib_mediapipe/hand_landmarker.hpp
    ${CMAKE_CURRENT_SOURCE_DIR}/include/lib2/lib_int.hpp
)
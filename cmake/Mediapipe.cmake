set(OpenCV_DIR ${CMAKE_CURRENT_SOURCE_DIR}/external/opencv_lite/build)

# Make OpenCV_DIR mandatory
if (NOT DEFINED OpenCV_DIR OR OpenCV_DIR STREQUAL "")
    message(FATAL_ERROR "OpenCV_DIR is required but not set. Please specify it with -DOpenCV_DIR=/path/to/opencv/build")
endif ()

find_package(OpenCV REQUIRED)
if (OpenCV_FOUND)
    message(STATUS "Found OpenCV Lib at ${OpenCV_DIR}!")
    include_directories( ${OpenCV_INCLUDE_DIRS})
else ()
    message(SEND_ERROR "Cound nont found OpenCV lib at ${OpenCV_DIR}")
endif ()

#mpp_vision face detector
unset(SUB_PROJECT)
set(SUB_PROJECT "face_detector")
set(SUB_DIR ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/${SUB_PROJECT})
message(STATUS "SUB_DIR of ${SUB_PROJECT} = ${SUB_DIR}")
include_directories(
    ${SUB_DIR}/include
    ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/utils
)
file(GLOB SRC
        ${SUB_DIR}/src/*.cpp
        ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/utils/*.cpp)
add_library(vision_${SUB_PROJECT} SHARED ${SRC})
target_link_libraries(vision_${SUB_PROJECT}
        ${OpenCV_LIBS})
add_executable(demo_${SUB_PROJECT} ${SUB_DIR}/demo/${SUB_PROJECT}_demo.cpp)
target_link_libraries(demo_${SUB_PROJECT} vision_${SUB_PROJECT})

#mpp_vision face landmarker
#CMake File for face landmarker
unset(SUB_PROJECT)
set(SUB_PROJECT "face_landmarker")
set(SUB_DIR ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/${SUB_PROJECT})
message(STATUS "Face_Landmarker_DIR = ${SUB_DIR}")
include_directories(
        ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/face_detector/include
        ${SUB_DIR}/include
        ${SUB_DIR}/src
        ${SUB_DIR}/3rdparty/eigen-3.4.0
        ${CMAKE_SOURCE_DIR}/utils
)
file(GLOB SRC
        ${SUB_DIR}/src/*.cpp
        ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/face_detector/src/*.cpp # TODO remove this code!
        ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/utils/*.cpp
        ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/face_detector/src/face_geometry/*.cpp
)
add_library(vision_${SUB_PROJECT} SHARED ${SRC})
target_link_libraries(vision_${SUB_PROJECT}
        vision_face_detector
        ${OpenCV_LIBS}
)
add_executable(demo_${SUB_PROJECT} ${SUB_DIR}/demo/${SUB_PROJECT}_demo.cpp)
target_link_libraries(demo_${SUB_PROJECT} vision_${SUB_PROJECT})


#mpp_vision hand detector
set(SUB_DIR ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/hand_detector)
message(STATUS "SUB_DIR = ${SUB_DIR}")
include_directories(
        ${SUB_DIR}/include
        ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/utils
)
file(GLOB SRC
        ${SUB_DIR}/src/*.cpp
        ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/utils/*.cpp
)
add_library(vision_hand_detector SHARED ${SRC})

target_link_libraries(vision_hand_detector
        ${OpenCV_LIBS}
)
add_executable(demo_hand_detector ${SUB_DIR}/demo/hand_detector_demo.cpp)
target_link_libraries(demo_hand_detector vision_hand_detector)

#mpp_vision hand landmark
set(SUB_DIR ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/hand_landmarker)
message(STATUS "HAND_DETECTOR_DIR = ${HAND_DETECTOR_DIR}")
include_directories(
        ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/hand_detector/include
        ${SUB_DIR}/include
        ${SUB_DIR}/src
        ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/utils
)
file(GLOB SRC
        ${SUB_DIR}/src/*.cpp
        ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/hand_detector/src/*.cpp # TODO remove this code!
        ${CMAKE_SOURCE_DIR}/external/mediapipe_cmake/utils/*.cpp
)
add_library(vision_hand_landmarker SHARED ${SRC})
target_link_libraries(vision_hand_landmarker
        ${vision_hand_detector}
        ${OpenCV_LIBS}
)
add_executable(demo_handlandmarker ${SUB_DIR}/demo/hand_landmark_demo.cpp)
target_link_libraries(demo_handlandmarker vision_hand_landmarker)

# #mpp_vision pose detector
# include(${CMAKE_SOURCE_DIR}/pose_detector/CMakeLists.txt)

# #mpp_vision pose landmark
# include(${CMAKE_SOURCE_DIR}/pose_landmarker/CMakeLists.txt)

# #mpp_vision interactive_segmenter
# include(${CMAKE_SOURCE_DIR}/interactive_segmenter/CMakeLists.txt)

# #mpp_vision hair_segmenter
# include(${CMAKE_SOURCE_DIR}/hair_segmenter/CMakeLists.txt)

# #mpp_vision selfie_segmenter
# include(${CMAKE_SOURCE_DIR}/selfie_segmenter/CMakeLists.txt)

# #mpp_vision iris_tracker
# include(${CMAKE_SOURCE_DIR}/iris_tracker/CMakeLists.txt)

# #mpp_vision holistic tracker
# include(${CMAKE_SOURCE_DIR}/holistic_tracker/CMakeLists.txt)
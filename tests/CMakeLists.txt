include(FetchContent)

FetchContent_Declare(
  googletest
  URL https://github.com/google/googletest/archive/refs/tags/v1.14.0.tar.gz
  DOWNLOAD_EXTRACT_TIMESTAMP TRUE
)

set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(googletest)

enable_testing()

add_executable(CALCULATOR_TESTS calculator_tests.cpp)
target_link_libraries(CALCULATOR_TESTS PRIVATE LIB_INCLUDE GTest::gtest_main)

include(GoogleTest)
gtest_discover_tests(CALCULATOR_TESTS)
# Download Google Test
include(FetchContent)
FetchContent_Declare(
    googletest
    GIT_REPOSITORY https://github.com/google/googletest.git
    GIT_TAG release-1.12.1
)
FetchContent_MakeAvailable(googletest)

# Create the test executables
add_executable(
    LIB_STRING_TESTS
    "lib_string_tests.cpp"
)
add_executable(
    LIB_INT_TESTS
    "lib_int_tests.cpp"
)

# Link the executable to the librairies
target_link_libraries(LIB_STRING_TESTS PRIVATE ${PROJECT_NAME}_LIB)
target_link_libraries(LIB_INT_TESTS PRIVATE ${PROJECT_NAME}_LIB)

# Add test to CTest
add_test(NAME tests_string_lib COMMAND LIB_STRING_TESTS)
add_test(NAME tests_int_lib COMMAND LIB_INT_TESTS)
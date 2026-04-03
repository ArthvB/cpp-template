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
    ${PROJECT_NAME}_TESTS
    "lib_string_tests.cpp"
)

# Link the executable to the librairies
target_link_libraries(
    ${PROJECT_NAME}_TESTS
    PRIVATE
    ${PROJECT_NAME}_LIB
)

# Add test to CTest
add_test(NAME librairies_tests COMMAND tests)
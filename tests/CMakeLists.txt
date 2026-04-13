# Create the test executables
add_executable(LIB_INT_TESTS "lib_int_tests.cpp")

# Link the executable to the librairies
target_link_libraries(LIB_INT_TESTS PRIVATE ${PROJECT_NAME}_LIB)

# Add test to CTest
add_test(NAME tests_int_lib COMMAND LIB_INT_TESTS)
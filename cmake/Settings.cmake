#
# Project settings
#
option(BUILD_ON_CICD "Build the project as an executable, rather than a library." OFF)

#
# Compiler options
#
option(WARNINGS_AS_ERRORS "Treat compiler warnings as errors." OFF)

#
# Unit testing
#
option(ENABLE_UNIT_TESTING "Enable unit tests for the projects (from the `test` subfolder)." ON)

#
# Static analyzers
#
# Currently supporting: Clang-Tidy, Cppcheck.
option(ENABLE_CLANG_TIDY "Enable static analysis with Clang-Tidy." OFF)
option(ENABLE_CPPCHECK "Enable static analysis with Cppcheck." OFF)

#
# Code coverage
#
option(ENABLE_CODE_COVERAGE "Enable code coverage through GCC." OFF)

#
# Doxygen
#
option(ENABLE_DOXYGEN "Enable Doxygen documentation builds of source." OFF)

#
# Miscelanious options
#
option(VERBOSE_OUTPUT "Enable verbose output, allowing for a better understanding of each step taken." ON)
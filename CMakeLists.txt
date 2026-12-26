cmake_minimum_required(VERSION 3.25)

project(peanut VERSION 0.1.0 LANGUAGES CXX)

# On when building this project, off when another project uses our library.
option(PEANUT_BUILD_TESTS "Build the unit tests" ${PROJECT_IS_TOP_LEVEL})

include(cmake/warnings.cmake)

add_subdirectory(core)

if(PEANUT_BUILD_TESTS)
    enable_testing()
    include(cmake/googletest.cmake)
    add_subdirectory(core/tests)
endif()

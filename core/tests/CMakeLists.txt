add_executable(peanut-core-tests version_test.cpp)

# gtest_main supplies the main() function that runs every test.
target_link_libraries(peanut-core-tests PRIVATE peanut::core GTest::gtest_main)
set_target_properties(peanut-core-tests PROPERTIES CXX_EXTENSIONS OFF)
peanut_enable_warnings(peanut-core-tests)

# Lists each TEST() separately in ctest.
gtest_discover_tests(peanut-core-tests)

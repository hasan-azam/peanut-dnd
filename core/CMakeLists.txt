# The game rules.
add_library(peanut-core src/version.cpp)
add_library(peanut::core ALIAS peanut-core)

# PUBLIC: anything that links to the core needs these too.
target_include_directories(peanut-core PUBLIC include)
target_compile_features(peanut-core PUBLIC cxx_std_17)

# Only for building the core itself.
set_target_properties(peanut-core PROPERTIES CXX_EXTENSIONS OFF)
target_compile_definitions(peanut-core PRIVATE PEANUT_VERSION="${PROJECT_VERSION}")
peanut_enable_warnings(peanut-core)

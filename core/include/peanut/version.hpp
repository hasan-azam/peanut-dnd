#pragma once

#include <string_view>

namespace peanut {

// The project version from the top-level CMakeLists.txt, such as "0.1.0".
std::string_view version() noexcept;

}  // namespace peanut

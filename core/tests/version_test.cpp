#include "peanut/version.hpp"

#include <gtest/gtest.h>

TEST(Version, IsNotEmpty) {
    EXPECT_FALSE(peanut::version().empty());
}

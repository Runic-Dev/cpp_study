#include "../include/hello.hpp"
#include <doctest/doctest.h>

TEST_CASE("return expected greeting") {
  CHECK(hello::hello() == "Hello, World!");
}

#include <doctest/doctest.h>
#include "include/hello.hpp"

TEST_CASE("hello returns expected greeting") {
  CHECK(hello::hello() == "Hello, World!");
}

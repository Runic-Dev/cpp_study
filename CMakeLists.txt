cmake_minimum_required(VERSION 3.20...3.30)  # pick an upper bound close to your installed version
cmake_policy(VERSION 3.10)                    # or: set(CMAKE_POLICY_VERSION_MINIMUM 3.5)
project(hello_world LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

option(BUILD_TESTING "Build tests" ON)

include(CTest)

# Library (so you can unit test logic separate from main)
add_library(hello_world STATIC
    src/hello.cpp
)
target_include_directories(hello_world PUBLIC include)

# Executable
add_executable(hello_world_bin src/main.cpp)
target_link_libraries(hello_world_bin PRIVATE hello_world)

# For LSP/Neovim tooling
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Tests (header-only doctest; drop tests if you want *ultra* minimal)
if(BUILD_TESTING)
    include(FetchContent)
    FetchContent_Declare(doctest
      GIT_REPOSITORY https://github.com/doctest/doctest.git
      GIT_TAG v2.4.12
    )
    FetchContent_MakeAvailable(doctest)
    list(APPEND CMAKE_MODULE_PATH ${doctest_SOURCE_DIR}/scripts/cmake)
    include(doctest)

    add_executable(hello_world_tests tests.cpp)
    target_link_libraries(hello_world_tests PRIVATE hello_world)
    target_compile_definitions(hello_world_tests PRIVATE DOCTEST_CONFIG_IMPLEMENT_WITH_MAIN)
    target_link_libraries(hello_world_tests PRIVATE doctest)
    doctest_discover_tests(hello_world_tests)
endif()

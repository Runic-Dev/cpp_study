# CMake & Make Primer

## Why CMake Exists
CMake is a generator: it reads `CMakeLists.txt` and writes native build files (Makefiles, Ninja files, Xcode projects, etc.). You change CMake input → rerun `cmake -S . -B build` → rebuild with your chosen tool.

## Minimal Project Layout
```
project_root/
  CMakeLists.txt
  src/
    main.cpp
  include/
    project.hpp
  build/            # generated (gitignore)
```
`src` holds implementation, `include` holds public headers, and `build` is an out-of-tree directory where CMake drops generated files.

## Starter CMakeLists.txt
```cmake
cmake_minimum_required(VERSION 3.20)
project(hello_world LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_library(hello_world STATIC src/hello.cpp)
target_include_directories(hello_world PUBLIC include)

add_executable(hello_world_bin src/main.cpp)
target_link_libraries(hello_world_bin PRIVATE hello_world)

option(BUILD_TESTING "Build tests" ON)
if(BUILD_TESTING)
  include(CTest)
  add_executable(hello_world_tests tests.cpp)
  target_link_libraries(hello_world_tests PRIVATE hello_world doctest)
endif()
```
Key ideas: declare the project once, set language standards, add targets (`add_library`, `add_executable`), and wire dependencies with `target_link_libraries`.

## Using FetchContent
When you need third-party libraries like doctest, `FetchContent` downloads and exposes them during the configure step:
```cmake
include(FetchContent)
FetchContent_Declare(doctest
  GIT_REPOSITORY https://github.com/doctest/doctest.git
  GIT_TAG v2.4.12
)
FetchContent_MakeAvailable(doctest)
```
After this, `doctest` behaves like any other target and can be linked.

## Configure, Build, Test Loop
1. `cmake -S . -B build` — configure/generate. Run whenever `CMakeLists.txt` or toolchain options change.
2. `cmake --build build` or `make -C build` — compile targets.
3. `ctest --test-dir build` — run CTest-managed suites.

Remember: if the configure step fails, the build system is incomplete and `make` cannot continue.

## Troubleshooting Checklist
- Did you rerun `cmake` after editing any `CMakeLists.txt`? If not, do it.
- Does every target list real source files? Missing files halt configuration.
- Target names must be unique; reuse existing definitions instead of duplicating them.
- Clear the build tree (`rm -rf build/*`) only as a last resort—usually rerunning `cmake` is enough.

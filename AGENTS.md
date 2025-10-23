# Repository Guidelines

## Project Structure & Module Organization
- `include/hello.hpp` exposes the public hello API; keep headers self-contained and free of implementation details.
- `src/hello.cpp` houses library logic, while `src/main.cpp` contains the demo executable that prints the greeting—treat it as an integration example.
- CMake expects tests in `tests.cpp`; add new test translation units alongside it and register them via `target_sources` if needed.
- `build/` stores generated files from CMake/CTest; never commit its contents.
- `CMakeLists.txt` defines a static library, the demo binary, and the doctest-based test target; adjust it when adding modules or dependencies.

## Build, Test, and Development Commands
- `cmake -S . -B build` configures the project with the required C++20 standard.
- `cmake --build build` compiles both the `hello_world` library and the `hello_world_bin` executable.
- `./build/hello_world_bin` runs the sample app; expect `Hello, World!` on stdout.
- `cmake --build build --target hello_world_tests` rebuilds only the tests target.
- `ctest --test-dir build` executes the doctest suite; add `-V` for verbose output during debugging.

## Coding Style & Naming Conventions
- Follow C++20 core guidelines; prefer standard library facilities over platform-specific calls.
- Use 2-space indentation with braces on the same line as the controlling statement (e.g., `int main() {`).
- Name headers and sources in `snake_case` with `.hpp`/`.cpp` extensions, mirroring the `hello` module pattern.
- Keep namespaces lowercase and functions verb-based (`hello::hello()`); avoid global state.
- Run `clang-format` (LLVM preset) before committing if you change formatting-sensitive files.

## Testing Guidelines
- Tests rely on doctest; include `<doctest/doctest.h>` and write `TEST_CASE("prints greeting")` blocks that exercise library calls.
- Ensure every new feature has at least one doctest check and prefer expressive `CHECK_EQ` style macros.
- Run `ctest --test-dir build` before opening a PR; aim to keep suites under a second so they remain CI-friendly.

## Commit & Pull Request Guidelines
- Use short, imperative commit subjects (e.g., `Add Spanish greeting`) with optional body paragraphs describing rationale and follow-up work.
- Squash fixup commits locally before pushing to keep history linear.
- Reference issue IDs or task tickets in the body when applicable.
- PRs should outline what changed, how it was tested (`ctest`, manual run, etc.), and call out any remaining todos or known limitations.
- Attach screenshots or logs only when visual/output changes occur, and request review once CI succeeds.

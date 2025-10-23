# CTest Primer

## What CTest Does
CTest is CMake's test driver. It discovers test executables that were registered during configuration and runs them in a consistent environment. By default it expects an out-of-source build tree (`build/` in this project) where CMake generated the test metadata.

## Quick Start Loop
1. `cmake -S . -B build` — configure; records the suite and produces `CTestTestfile.cmake`.
2. `cmake --build build --target hello_world_tests` — compile the doctest-based runner.
3. `ctest --test-dir build` — execute every registered test case.

When debugging a failure, add `-V` for verbose logging or `-R pattern` to filter by test name.

## Doctest Case Discovery
The test target uses `doctest_discover_tests(hello_world_tests)` so CTest inspects every `TEST_CASE` at configure time. Name each case following the `[UNIT]_should...` convention—for example `TEST_CASE("greeter_should_return_default_message")`—and CTest will emit the exact string. Run `ctest -N --test-dir build` after configuring to see the registered cases without executing them.

## Verifying The Harness
Early in setup we ran `ctest --test-dir build` to confirm doctest integration. With the freshly configured tree it produced output like:
```
Test project /Users/runic/code/runic_dev/embedded/hello_world/build
    Start 1: hello_world_tests
1/1 Test #1: hello_world_tests ...........   Passed    0.00 sec

100% tests passed, 0 tests failed out of 1
```
This ensures the generated executable (`hello_world_tests`) links against the library and that doctest instrumentation is active.

## Troubleshooting Checklist
- Did you rebuild the test target after changing sources? Re-run `cmake --build build --target hello_world_tests`.
- Are you invoking CTest from the build tree? Pass `--test-dir build` when running from the repo root.
- Need to reconfigure? Run `cmake -S . -B build` so new tests appear in the catalog.
- Crashes before doctest output usually mean undefined symbols; check link errors during the build step.

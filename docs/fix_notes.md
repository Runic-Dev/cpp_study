# Build Fix Notes

## What Changed
- Removed the duplicate CMake block that recreated the `hello_world`, `hello_world_bin`, and `hello_world_tests` targets with doctest pinned to `v2.4.11`. The file now defines each target once and uses doctest `v2.4.12` consistently.
- Added a missing `tests.cpp` so the `hello_world_tests` executable referenced in `CMakeLists.txt` actually exists and links doctest.
- Regenerated the build files (`cmake -S . -B build`) and confirmed `make -C build` and `ctest --test-dir build` finish without errors.

## What Went Wrong
CMake stops when the same target name is defined twice. The pasted-in second half of `CMakeLists.txt` redeclared three targets and forced CMake to abort before generating a Makefile. Because configuration never completed, `make` reported `No rule to make target 'Makefile'`.

Doctest was also declared twice with mismatched tags (`v2.4.12` vs `v2.4.11`). Even if the duplicate target issue had been ignored, that mismatch would eventually cause cache confusion about which version to fetch.

## Knowledge Gap to Close
- **Single source of truth:** CMake treats target names as unique keys. When copying snippets, ensure you are editing the existing block instead of appending a second copy below it.
- **Tests must exist:** If a target lists `tests.cpp`, that file needs to be present (even a stub) before running CMake.
- **Regeneration cycle:** Any change to `CMakeLists.txt` requires rerunning the configure step (`cmake -S . -B build`). Skipping this leaves the old build graph in place, so issues linger.

Strengthening these CMake basics will prevent similar duplication or missing-file problems on future edits.

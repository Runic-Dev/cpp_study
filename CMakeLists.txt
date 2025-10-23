cmake_minimum_required(VERSION 3.20...3.30)

set(PICO_BOARD pico2_w)
set(PICO_NO_PICOTOOL 1)

include("$ENV{PICO_SDK_PATH}/external/pico_sdk_import.cmake")
project(pico_blink LANGUAGES C CXX ASM)

pico_sdk_init()

add_executable(blink
  src/blink.cpp
)

target_link_libraries(blink PRIVATE pico_stdlib)

pico_add_extra_outputs(blink)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

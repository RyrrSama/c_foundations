# 60_cmake_new.txt

Source: `27_build_tools_as_new/60_cmake_new.txt`

```text
# CMake example (concept keywords: project, target, source, configure, generate)

# Minimum CMake version required
cmake_minimum_required(VERSION 3.16)

# Project name and language
project(HeadersDemo C)

# Create an executable target from sources
add_executable(headers_demo
    ../26_headers_as_new/58_use_headers_new.c
    ../26_headers_as_new/58_math_utils_new.c
)

# Notes:
# - project: declares project name and language
# - target: the build output (executable/library)
# - source: input .c files
# - configure: CMake step that reads CMakeLists.txt
# - generate: CMake step that creates build files

# Try it (from src folder):
# 1) cmake -S 27_build_tools_as_new -B build_cmake
# 2) cmake --build build_cmake
# 3) .\build_cmake\headers_demo.exe

```

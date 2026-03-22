# Headers

Folder: `26_headers_as_new`

## 56_headers_basics_new.c
Source: [56_headers_basics_new.c](../code/26_headers_as_new/56_headers_basics_new.c.md)

- Header file basics: - Declarations go in .h files, definitions go in .c files. - Headers are included with #include.
- Example header (math_utils.h): #ifndef MATH_UTILS_H #define MATH_UTILS_H int add(int a, int b); #endif
- Example source (math_utils.c): #include "math_utils.h" int add(int a, int b){ return a + b; }
- Example usage (main.c): #include "math_utils.h" printf("%d\n", add(2,3));
- Key takeaways: - Headers declare, sources define. - Include headers where you use the declarations. Try it: - Create math_utils.h and math_utils.c, then compile both. - Add a second function and declare it in the header.

## 57_include_guards_new.c
Source: [57_include_guards_new.c](../code/26_headers_as_new/57_include_guards_new.c.md)

- Include guards: - Prevent multiple inclusion of the same header.
- Example guard pattern: #ifndef MY_HEADER_H #define MY_HEADER_H // declarations #endif
- Key takeaways: - Always guard headers. - Use unique macro names for guards. Try it: - Define a header twice and see the compiler error without guards. - Switch to #pragma once and compare.

## 58_math_utils_new.c
Source: [58_math_utils_new.c](../code/26_headers_as_new/58_math_utils_new.c.md)

- No comments extracted.

## 58_math_utils_new.h
Source: [58_math_utils_new.h](../code/26_headers_as_new/58_math_utils_new.h.md)

- No comments extracted.

## 58_use_headers_new.c
Source: [58_use_headers_new.c](../code/26_headers_as_new/58_use_headers_new.c.md)

- Multi-file header example: - math_utils_new.h declares functions. - math_utils_new.c defines functions. - This file uses the declarations.
- Key takeaways: - Compile with both .c files. - Headers only contain declarations. Try it: - Add a subtract function and update the header. - Compile: gcc 58_use_headers_new.c 58_math_utils_new.c -o headers_demo


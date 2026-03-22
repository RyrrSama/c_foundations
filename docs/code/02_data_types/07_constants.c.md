# 07_constants.c

Source: `02_data_types/07_constants.c`

```c
#include<stdio.h>
// There are two ways to define a constant.
// #define preprocess
// const keyword

/*
Learning notes:
- `const` has type information; `#define` is a textual substitution.
- Prefer `const` for variables so the debugger can inspect them.
- Use uppercase for macros by convention.
*/

// Data defined by the #define macro definition are preprocessed,
// so that your entire code can use it.
// This can free up space and increase compilation times.
// whereas #DEFINEs are handled by the preprocessor.
// It is faster than const
// It can be changed at compile time with the -D flag.
// By using -D we can redefine it.
// It replaces text like a regex.
// It cannot do type checking.
#define AREA 3.5

// CONSTs are handled by the compiler,
// The big advantage of const over #define is type checking.
// It cannot be changed.
// You can technically change it via pointers, but the compiler will allow it.
// This is not a good practice.
const int VOLUME = 34;

int main(){
    // puts and printf can only print const char strings.
    // To print variables we need to use printf with a format string.
    printf("%d", VOLUME);
}

/*
Key takeaways:
- `const` enables type checking.
- Macros are replaced before compilation.

Try it:
- Use `const double` and print with `%f`.
- Pass `-D` to redefine `AREA` at compile time.
*/

```

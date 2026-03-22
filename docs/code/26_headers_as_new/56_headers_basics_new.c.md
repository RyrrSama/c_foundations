# 56_headers_basics_new.c

Source: `26_headers_as_new/56_headers_basics_new.c`

```c
#include<stdio.h>

/*
Header file basics:
- Declarations go in .h files, definitions go in .c files.
- Headers are included with #include.
*/

/*
Example header (math_utils.h):
#ifndef MATH_UTILS_H
#define MATH_UTILS_H
int add(int a, int b);
#endif
*/

/*
Example source (math_utils.c):
#include "math_utils.h"
int add(int a, int b){
    return a + b;
}
*/

/*
Example usage (main.c):
#include "math_utils.h"
printf("%d\n", add(2,3));
*/

int main(void){
    puts("See comments for header file example.");
    return 0;
}

/*
Key takeaways:
- Headers declare, sources define.
- Include headers where you use the declarations.

Try it:
- Create math_utils.h and math_utils.c, then compile both.
- Add a second function and declare it in the header.
*/

```

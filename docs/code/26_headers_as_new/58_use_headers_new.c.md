# 58_use_headers_new.c

Source: `26_headers_as_new/58_use_headers_new.c`

```c
#include<stdio.h>
#include "58_math_utils_new.h"

/*
Multi-file header example:
- math_utils_new.h declares functions.
- math_utils_new.c defines functions.
- This file uses the declarations.
*/

int main(void){
    printf("add(2,3)=%d\n", add(2, 3));
    printf("mul(2,3)=%d\n", mul(2, 3));
    return 0;
}

/*
Key takeaways:
- Compile with both .c files.
- Headers only contain declarations.

Try it:
- Add a subtract function and update the header.
- Compile: gcc 58_use_headers_new.c 58_math_utils_new.c -o headers_demo
*/

```

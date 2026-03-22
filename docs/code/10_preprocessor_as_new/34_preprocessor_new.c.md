# 34_preprocessor_new.c

Source: `10_preprocessor_as_new/34_preprocessor_new.c`

```c
#include<stdio.h>

/*
Preprocessor basics:
- Macros are expanded before compilation.
- Use parentheses in macro definitions.
- Conditional compilation can include/exclude code.
*/

#define SQUARE(x) ((x) * (x))
#define FEATURE_FLAG 1

int main(void){
    int value = 5;
    printf("SQUARE(%d) = %d\n", value, SQUARE(value));

#if FEATURE_FLAG
    puts("FEATURE_FLAG is ON");
#else
    puts("FEATURE_FLAG is OFF");
#endif

    return 0;
}

/*
Key takeaways:
- The preprocessor runs before the compiler.
- Use include guards in headers to avoid double inclusion.

Try it:
- Change FEATURE_FLAG to 0 and recompile.
- Define a macro like MIN(a,b) and test it.
*/

```

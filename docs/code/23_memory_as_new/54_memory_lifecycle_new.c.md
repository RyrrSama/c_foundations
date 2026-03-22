# 54_memory_lifecycle_new.c

Source: `23_memory_as_new/54_memory_lifecycle_new.c`

```c
#include<stdio.h>
#include<stdlib.h>

/*
Memory lifecycle:
- Allocate, use, then free.
- Avoid use-after-free and double free.
*/

int main(void){
    int *p = (int *)malloc(sizeof(int));
    if (!p){
        puts("malloc failed");
        return 1;
    }

    *p = 42;
    printf("value=%d\n", *p);

    free(p);
    p = NULL; // avoid dangling pointer

    return 0;
}

/*
Key takeaways:
- Always free allocations once.
- Set pointers to NULL after free.

Try it:
- Allocate an array of 5 ints and free it.
- Uncomment a second free to see what happens.

Debug tip:
- Use AddressSanitizer to catch leaks and invalid access.
- Example (GCC/Clang): gcc -fsanitize=address -g 54_memory_lifecycle_new.c -o mem_check
*/

```

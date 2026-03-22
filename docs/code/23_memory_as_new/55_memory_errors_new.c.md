# 55_memory_errors_new.c

Source: `23_memory_as_new/55_memory_errors_new.c`

```c
#include<stdio.h>
#include<stdlib.h>

/*
Common memory mistakes (example patterns):
- Leak: forgetting to free.
- Use-after-free: using memory after free.
*/

int main(void){
    int *p = (int *)malloc(3 * sizeof(int));
    if (!p){
        puts("malloc failed");
        return 1;
    }

    for (int i = 0; i < 3; i++){
        p[i] = (i + 1) * 10;
    }

    // Uncomment to see a leak (no free).
    // return 0;

    free(p);
    p = NULL;

    // Uncomment to see use-after-free risk.
    // printf("%d\n", p[0]);

    return 0;
}

/*
Key takeaways:
- Leaks happen when you lose the last pointer to an allocation.
- Use-after-free can cause crashes or corruption.

Try it:
- Add a second pointer alias to p and observe.
- Use a tool like AddressSanitizer to detect errors.

Debug tip:
- Example (GCC/Clang): gcc -fsanitize=address -g 55_memory_errors_new.c -o mem_errors
*/

```

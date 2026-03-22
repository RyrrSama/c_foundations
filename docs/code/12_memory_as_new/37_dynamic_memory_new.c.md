# 37_dynamic_memory_new.c

Source: `12_memory_as_new/37_dynamic_memory_new.c`

```c
#include<stdio.h>
#include<stdlib.h>

/*
Dynamic memory:
- malloc allocates uninitialized memory.
- calloc allocates zero-initialized memory.
- realloc resizes a block.
*/

int main(void){
    int *numbers = (int *)malloc(3 * sizeof(int));
    if (!numbers){
        puts("malloc failed");
        return 1;
    }

    numbers[0] = 10;
    numbers[1] = 20;
    numbers[2] = 30;

    int *bigger = (int *)realloc(numbers, 5 * sizeof(int));
    if (!bigger){
        free(numbers);
        puts("realloc failed");
        return 1;
    }

    bigger[3] = 40;
    bigger[4] = 50;

    for (int i = 0; i < 5; i++){
        printf("%d ", bigger[i]);
    }
    puts("");

    free(bigger);
    return 0;
}

/*
Key takeaways:
- Always free what you allocate.
- Check for NULL after allocation.

Try it:
- Replace malloc with calloc.
- Resize to a smaller array and print again.
*/

```

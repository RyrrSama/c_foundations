# 51_memory_utils_new.c

Source: `23_memory_as_new/51_memory_utils_new.c`

```c
#include<stdio.h>
#include<string.h>

/*
Memory utilities:
- memcpy copies raw bytes (no overlap).
- memmove handles overlap safely.
- memset fills memory with a byte value.
*/

int main(void){
    char src[16] = "HELLO";
    char dst[16] = {0};

    memcpy(dst, src, strlen(src) + 1);
    printf("dst=%s\n", dst);

    memmove(dst + 1, dst, strlen(dst) + 1);
    printf("overlap=%s\n", dst);

    memset(dst, '*', 3);
    dst[3] = '\0';
    printf("filled=%s\n", dst);

    return 0;
}

/*
Key takeaways:
- Use memmove when regions overlap.
- memset operates on bytes, not elements.

Try it:
- Compare memcpy and memmove with overlap.
- Use memcmp to compare two buffers.
*/

```

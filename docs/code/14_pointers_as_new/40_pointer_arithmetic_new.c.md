# 40_pointer_arithmetic_new.c

Source: `14_pointers_as_new/40_pointer_arithmetic_new.c`

```c
#include<stdio.h>

/*
Pointer arithmetic:
- Adding 1 moves by sizeof(type).
*/

int main(void){
    int values[] = {10, 20, 30, 40};
    int *p = values;

    printf("*p = %d\n", *p);
    printf("*(p+1) = %d\n", *(p + 1));
    printf("*(p+2) = %d\n", *(p + 2));

    return 0;
}

/*
Key takeaways:
- Pointer arithmetic is scaled by the pointed type.
- Arrays decay to pointers in expressions.

Try it:
- Print addresses of each element.
- Use a loop with pointer increments.
*/

```

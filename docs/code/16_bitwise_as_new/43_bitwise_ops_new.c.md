# 43_bitwise_ops_new.c

Source: `16_bitwise_as_new/43_bitwise_ops_new.c`

```c
#include<stdio.h>

/*
Bitwise operators:
- & AND, | OR, ^ XOR, ~ NOT, << shift left, >> shift right.
*/

int main(void){
    unsigned int a = 6;  // 0110
    unsigned int b = 3;  // 0011

    printf("a & b = %u\n", a & b);  // 0010
    printf("a | b = %u\n", a | b);  // 0111
    printf("a ^ b = %u\n", a ^ b);  // 0101
    printf("~a = %u\n", ~a);
    printf("a << 1 = %u\n", a << 1);
    printf("a >> 1 = %u\n", a >> 1);

    return 0;
}

/*
Key takeaways:
- Bitwise operators work on integer types.
- Shifts can be used for powers of two.

Try it:
- Mask a bit using AND with a mask.
- Toggle a bit using XOR.
*/

```

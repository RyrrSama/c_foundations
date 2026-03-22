# 42_qualifiers_new.c

Source: `15_type_system_as_new/42_qualifiers_new.c`

```c
#include<stdio.h>

/*
Type qualifiers:
- volatile tells the compiler a value can change unexpectedly.
- restrict promises no aliasing for pointers (optimization hint).
*/

static void add_arrays(int *restrict out, const int *restrict a, const int *restrict b, int n){
    for (int i = 0; i < n; i++){
        out[i] = a[i] + b[i];
    }
}

int main(void){
    volatile int flag = 0;
    int a[3] = {1,2,3};
    int b[3] = {10,20,30};
    int out[3] = {0,0,0};

    add_arrays(out, a, b, 3);
    printf("out: %d %d %d\n", out[0], out[1], out[2]);
    printf("flag=%d\n", flag);

    return 0;
}

/*
Key takeaways:
- volatile prevents some compiler optimizations.
- restrict can improve performance when used correctly.

Try it:
- Remove restrict and compare results.
- Change flag and recompile.
*/

```

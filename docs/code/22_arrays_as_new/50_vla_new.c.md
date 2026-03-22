# 50_vla_new.c

Source: `22_arrays_as_new/50_vla_new.c`

```c
#include<stdio.h>

/*
Variable Length Arrays (VLA):
- The size is determined at runtime (C99).
*/

int main(void){
    int n = 4;
    int values[n];

    for (int i = 0; i < n; i++){
        values[i] = (i + 1) * 10;
    }

    for (int i = 0; i < n; i++){
        printf("%d ", values[i]);
    }
    puts("");

    return 0;
}

/*
Key takeaways:
- VLA sizes are runtime values.
- Not all compilers enable VLA by default.

Try it:
- Read n from user input.
- Replace VLA with malloc and compare.
*/

```

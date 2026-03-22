# 45_function_pointers_new.c

Source: `18_functions_as_new/45_function_pointers_new.c`

```c
#include<stdio.h>

/*
Function pointers:
- Store addresses of functions with matching signatures.
- Useful for callbacks and tables of operations.
*/

static int add(int a, int b){ return a + b; }
static int mul(int a, int b){ return a * b; }

int main(void){
    int (*ops[2])(int,int) = { add, mul };
    printf("add: %d\n", ops[0](2,3));
    printf("mul: %d\n", ops[1](2,3));
    return 0;
}

/*
Key takeaways:
- Function pointers require exact signatures.
- Arrays of function pointers can implement dispatch tables.

Try it:
- Add a subtract function and call it.
- Pass a function pointer to a helper function.
*/

```

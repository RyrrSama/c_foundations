# 46_recursion_new.c

Source: `19_recursion_as_new/46_recursion_new.c`

```c
#include<stdio.h>

/*
Recursion:
- A function calls itself until a base case is reached.
*/

static int factorial(int n){
    if (n <= 1){
        return 1;
    }
    return n * factorial(n - 1);
}

int main(void){
    printf("factorial(5)=%d\n", factorial(5));
    return 0;
}

/*
Key takeaways:
- Always define a base case.
- Recursion can be replaced with loops for efficiency.

Try it:
- Add a recursive Fibonacci.
- Convert factorial to an iterative version.
*/

```

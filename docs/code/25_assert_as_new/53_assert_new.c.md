# 53_assert_new.c

Source: `25_assert_as_new/53_assert_new.c`

```c
#include<stdio.h>
#include<assert.h>

/*
Assertions:
- assert checks a condition in debug builds.
- If the condition is false, the program aborts.
*/

static int divide(int a, int b){
    assert(b != 0);
    return a / b;
}

int main(void){
    printf("10/2=%d\n", divide(10, 2));
    return 0;
}

/*
Key takeaways:
- assert is for programmer errors, not user errors.
- Define NDEBUG to disable asserts.

Try it:
- Call divide(10, 0) to see the assert.
- Compile with -DNDEBUG and observe behavior.
*/

```

# 28_auto_keyword.c

Source: `08_scope_storage/28_auto_keyword.c`

```c
#include<stdio.h>

/*
auto keyword:
- In C, `auto` is the default storage class for local variables.
- Writing `auto` is optional; it behaves the same as a normal local variable.
*/

int main(void){
    auto int count = 3; // Same as: int count = 3;
    printf("count = %d\n", count);
    return 0;
}

/*
Key takeaways:
- `auto` is the default storage class for locals.
- Writing it explicitly is optional in C.

Try it:
- Remove `auto` and confirm behavior is the same.
- Add a second local and print both.
*/

```

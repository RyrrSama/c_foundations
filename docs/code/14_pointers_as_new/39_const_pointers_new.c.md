# 39_const_pointers_new.c

Source: `14_pointers_as_new/39_const_pointers_new.c`

```c
#include<stdio.h>

/*
Const pointers:
- "const int *" means pointer to const int.
- "int *const" means const pointer to int.
*/

int main(void){
    int value = 10;
    int other = 20;

    const int *ptr_to_const = &value; // cannot modify *ptr_to_const
    int *const const_ptr = &value;    // cannot change const_ptr

    printf("value=%d\n", *ptr_to_const);

    ptr_to_const = &other; // ok
    *const_ptr = 15;       // ok

    printf("other=%d, value=%d\n", *ptr_to_const, *const_ptr);
    return 0;
}

/*
Key takeaways:
- const placement changes what is immutable.
- Prefer const for read-only data.

Try it:
- Add "const int *const" and test behavior.
- Attempt to change a const value and note errors.
*/

```

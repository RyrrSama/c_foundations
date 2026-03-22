# 23_pointers_of_pointers.c

Source: `07_pointers/23_pointers_of_pointers.c`

```c
#include<stdio.h>

/*
Learning notes:
- `int **` points to an `int *`.
- Double dereference (`**`) yields the original int value.
*/

int main(){
    int age =12;
    int *pointer_age = &age;
    // To define pointer to pointer we need to define it with **var_name;
    // the outermost * denotes a pointer variable and the inner * denotes the variable type.
    // which means it will hold a pointer data type address in it.
    // we can dereference the reference by using ** for a pointer to pointer.
    int **pointer_to_pointer = &pointer_age;
    printf("Value of age : %d\n",age);
    printf("Value of pointer_age : %d\n",*pointer_age);
    printf("Value of pointer_to_pointer : %d\n",**pointer_to_pointer);
}

/*
Key takeaways:
- `int **` stores the address of an `int *`.
- Use `**` to reach the original `int` value.

Try it:
- Add a third level pointer (`int ***`).
- Print addresses at each level.
*/

```

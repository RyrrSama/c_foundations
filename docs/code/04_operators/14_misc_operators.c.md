# 14_misc_operators.c

Source: `04_operators/14_misc_operators.c`

```c
#include<stdio.h>

/*
unary & operator:

This is used to return address of a variable.
mostly used to get address of the variable.

unary * operator:

This is used to declare a pointer variable.
This is also used to dereference a pointer variable to get value saved in the pointer.
Pointer variable can only store address.

ternary operator:
This is a single line if statement.
syntax:
    condition ? True_block : False_block
*/

/*
Learning notes:
- `%p` is the correct format specifier for pointers.
- The conditional operator returns one of two expressions.
*/

int main(){

    int a = 10;
    printf("Memory Address for a : %p\n",(void*)&a);

    int *b = &a;
    printf("Value for b : %d\n",*b);
    printf("Memory Address for b : %p\n",(void*)b);
    printf("Size for storing Address :%zu\n",sizeof(b));

    char *str = a>10 ? "High" : "Low";
    printf("Value allocated for str :%s\n",str);
}

/*
Key takeaways:
- `&` gets an address; `*` dereferences a pointer.
- The ternary operator is a compact `if/else`.

Try it:
- Print the address of `b` using `%p` and `(void*)`.
- Use the ternary operator to choose between two numbers.
*/

```

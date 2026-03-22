# 24_pointers_to_function.c

Source: `07_pointers/24_pointers_to_function.c`

```c
#include<stdio.h>
void change_age(unsigned int *age, unsigned int value);

/*
Learning notes:
- This example shows pointer parameters, not function pointers.
- Passing `&age` lets the function modify the caller's variable.
*/

int main(){
    unsigned int age =24;
    change_age(&age, 46);
    printf("Student age : %d\n",age);
}

void change_age(unsigned int *age, unsigned int value){
    *age = value;
}

/*
Key takeaways:
- Pointer parameters allow a function to modify caller variables.
- Use `&` when passing a variable by reference.

Try it:
- Add a function to reset age to 0.
- Add a function that swaps two unsigned ints.
*/

```

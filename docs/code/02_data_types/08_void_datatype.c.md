# 08_void_datatype.c

Source: `02_data_types/08_void_datatype.c`

```c
#include<stdio.h>

// Void data type represents the None value or empty value.
// Void function return type represents that no value will be returned from the function.

/*
Learning notes:
- `void` is used for functions that return nothing.
- `void *` can point to any object type; cast before dereferencing.
*/

// Function declaration
// void return type represents that no value will be returned by function.
// function declaration will inform a compiler about the function at compile time
// and allocate the memory for it.
// Here we used void as function return type.
void hello_world(void);

// Here we used void as function parameter type to define no parameters are accepted on call.

void hello_world(void){

    printf("Hello World"); // No newline; add one if you want a flush.
}

int main(){

    // Here we used void as a pointer data type.
    // It is used to point the address of the object.
    // This can be cast to any data type at runtime.

    void *null_pointer ; // Uninitialized until you assign an address.
    hello_world();

    return 0;
}

/*
Key takeaways:
- `void` means no return value or no parameters.
- `void *` can hold any object pointer.

Try it:
- Add a second `void` function that prints a newline.
- Cast `void *` to `int *` and read a value.
*/

```

# 22_pointers.c

Source: `07_pointers/22_pointers.c`

```c
#include<stdio.h>

/*
Learning notes:
- Uninitialized pointers are dangerous; always set a value.
- Use `%p` and cast to `(void *)` to print addresses.
- Dereferencing reads the value stored at the pointed address.
*/

int main(void){

    int age = 24; // Initialize before taking address or dereferencing.
    // Declaration of int pointer
    int *age_pointer;
    // Getting the address of age and storing
    age_pointer = &age;
    // %x or %p can be used to print the address of the variable.
    printf("Address for variable 'age' is : %p\n",(void*)&age);
    printf("Address of 'age_pointer' is : %p\n",(void*)&age_pointer);
    // Dereference the pointer variable to get value at the address using *.
    printf("Value at 'age_pointer' is : %d\n",*age_pointer);

    /* Null Pointer:
    It is always a good practice to assign a NULL value to a pointer variable
    in case you do not have an exact address to be assigned.

    This is done at the time of variable declaration.
    A pointer that is assigned NULL is called a null pointer.

    The NULL pointer is a constant with a value of zero
    defined in several standard libraries.

    In most of the operating systems, programs are not permitted to access memory at address 0
    because that memory is reserved by the operating system.

    the memory address 0 has special significance;
    It signals that the pointer is not intended to point to an accessible memory location.
    int *null_pointer = NULL;
    By convention, if a pointer contains the null (zero) value, it is assumed to point to nothing.
    */
   int *null_pointer = NULL;
   if (null_pointer){
    printf("Given pointer is not Null");
   }
   else{
    printf("Given pointer is a Null Pointer");
   }
    return 0;
}

/*
Key takeaways:
- Pointers store addresses and can be dereferenced with `*`.
- `NULL` means the pointer points to nothing.

Try it:
- Add a second integer and point to it.
- Print the difference between two pointer addresses.
*/

```

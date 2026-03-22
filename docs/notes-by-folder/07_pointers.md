# Pointers

Folder: `07_pointers`

## 22_pointers.c
Source: [22_pointers.c](../code/07_pointers/22_pointers.c.md)

- Learning notes: - Uninitialized pointers are dangerous; always set a value. - Use `%p` and cast to `(void *)` to print addresses. - Dereferencing reads the value stored at the pointed address.
- Declaration of int pointer
- Getting the address of age and storing
- %x or %p can be used to print the address of the variable.
- Dereference the pointer variable to get value at the address using *.
- Null Pointer: It is always a good practice to assign a NULL value to a pointer variable in case you do not have an exact address to be assigned. This is done at the time of variable declaration. A pointer that is assigned NULL is called a null pointer. The NULL pointer is a constant with a value of zero defined in several standard libraries. In most of the operating systems, programs are not permitted to access memory at address 0 because that memory is reserved by the operating system. the memory address 0 has special significance; It signals that the pointer is not intended to point to an accessible memory location. int *null_pointer = NULL; By convention, if a pointer contains the null (zero) value, it is assumed to point to nothing.
- Key takeaways: - Pointers store addresses and can be dereferenced with `*`. - `NULL` means the pointer points to nothing. Try it: - Add a second integer and point to it. - Print the difference between two pointer addresses.

## 23_pointers_of_pointers.c
Source: [23_pointers_of_pointers.c](../code/07_pointers/23_pointers_of_pointers.c.md)

- Learning notes: - `int **` points to an `int *`. - Double dereference (`**`) yields the original int value.
- To define pointer to pointer we need to define it with **var_name;
- the outermost * denotes a pointer variable and the inner * denotes the variable type.
- which means it will hold a pointer data type address in it.
- we can dereference the reference by using ** for a pointer to pointer.
- Key takeaways: - `int **` stores the address of an `int *`. - Use `**` to reach the original `int` value. Try it: - Add a third level pointer (`int ***`). - Print addresses at each level.

## 24_pointers_to_function.c
Source: [24_pointers_to_function.c](../code/07_pointers/24_pointers_to_function.c.md)

- Learning notes: - This example shows pointer parameters, not function pointers. - Passing `&age` lets the function modify the caller's variable.
- Key takeaways: - Pointer parameters allow a function to modify caller variables. - Use `&` when passing a variable by reference. Try it: - Add a function to reset age to 0. - Add a function that swaps two unsigned ints.


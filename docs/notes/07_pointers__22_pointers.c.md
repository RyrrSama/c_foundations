# 22_pointers.c

Source: [22_pointers.c](../code/07_pointers/22_pointers.c.md)

## Comments

```text
Learning notes:
- Uninitialized pointers are dangerous; always set a value.
- Use `%p` and cast to `(void *)` to print addresses.
- Dereferencing reads the value stored at the pointed address.
```

```text
Declaration of int pointer
```

```text
Getting the address of age and storing
```

```text
%x or %p can be used to print the address of the variable.
```

```text
Dereference the pointer variable to get value at the address using *.
```

```text
Null Pointer:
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
```

```text
Key takeaways:
- Pointers store addresses and can be dereferenced with `*`.
- `NULL` means the pointer points to nothing.

Try it:
- Add a second integer and point to it.
- Print the difference between two pointer addresses.
```


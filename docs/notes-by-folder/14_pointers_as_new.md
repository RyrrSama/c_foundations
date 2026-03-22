# Pointers

Folder: `14_pointers_as_new`

## 39_const_pointers_new.c
Source: [39_const_pointers_new.c](../code/14_pointers_as_new/39_const_pointers_new.c.md)

- Const pointers: - "const int *" means pointer to const int. - "int *const" means const pointer to int.
- Key takeaways: - const placement changes what is immutable. - Prefer const for read-only data. Try it: - Add "const int *const" and test behavior. - Attempt to change a const value and note errors.

## 40_pointer_arithmetic_new.c
Source: [40_pointer_arithmetic_new.c](../code/14_pointers_as_new/40_pointer_arithmetic_new.c.md)

- Pointer arithmetic: - Adding 1 moves by sizeof(type).
- Key takeaways: - Pointer arithmetic is scaled by the pointed type. - Arrays decay to pointers in expressions. Try it: - Print addresses of each element. - Use a loop with pointer increments.


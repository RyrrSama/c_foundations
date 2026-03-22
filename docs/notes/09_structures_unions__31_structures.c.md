# 31_structures.c

Source: [31_structures.c](../code/09_structures_unions/31_structures.c.md)

## Comments

```text
What is struct:
Structure is another user defined data type available in C
that allows to combine data items of different kinds.
Structures are used to represent a record.

Defining a Structure
To define a structure, you must use the struct statement.
The struct statement defines a new data type, with more than one member.

Syntax:
struct [structure tag] {

member definition;
member definition;
...
member definition;
} [one or more structure variables];

The structure tag is optional
At the end of the structure's definition, before the final semicolon,
You can specify one or more structure variables but it is optional.

Accessing Structure Members:
To access any member of a structure, we use the member access operator (.).
The member access operator is coded as a period between the structure variable name.

Declaration:
You would use the keyword struct to define variables of structure type.

Structures as Function Arguments:
You can pass a structure as a function argument in the same way as you pass any other variable or pointer.
Syntax:
void printBook( struct Books book );

Pointers to Structures:
You can define pointers to structures in the same way as you define pointer to any other variable
you can store the address of a structure variable in the above defined pointer variable using &
To find the address of a structure variable, place the '&'; operator before the structure's name
To access the members of a structure using a pointer to that structure, you must use the -> operator

Syntax:
struct Books *struct_pointer;
struct_pointer = &Book1;
struct_pointer->title;
```

```text
Learning notes:
- Use `.` to access fields on a struct value.
- Use `->` when you have a pointer to a struct.
- `strcpy` is for strings; use direct assignment for integers.
```

```text
Key takeaways:
- Structs group related fields into one type.
- Use `.` for values and `->` for pointers.

Try it:
- Create a second `Book` and print both.
- Write a function that prints a `Book`.
```


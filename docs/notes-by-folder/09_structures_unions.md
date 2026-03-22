# Structures Unions

Folder: `09_structures_unions`

## 31_structures.c
Source: [31_structures.c](../code/09_structures_unions/31_structures.c.md)

- What is struct: Structure is another user defined data type available in C that allows to combine data items of different kinds. Structures are used to represent a record. Defining a Structure To define a structure, you must use the struct statement. The struct statement defines a new data type, with more than one member. Syntax: struct [structure tag] { member definition; member definition; ... member definition; } [one or more structure variables]; The structure tag is optional At the end of the structure's definition, before the final semicolon, You can specify one or more structure variables but it is optional. Accessing Structure Members: To access any member of a structure, we use the member access operator (.). The member access operator is coded as a period between the structure variable name. Declaration: You would use the keyword struct to define variables of structure type. Structures as Function Arguments: You can pass a structure as a function argument in the same way as you pass any other variable or pointer. Syntax: void printBook( struct Books book ); Pointers to Structures: You can define pointers to structures in the same way as you define pointer to any other variable you can store the address of a structure variable in the above defined pointer variable using & To find the address of a structure variable, place the '&'; operator before the structure's name To access the members of a structure using a pointer to that structure, you must use the -> operator Syntax: struct Books *struct_pointer; struct_pointer = &Book1; struct_pointer->title;
- Learning notes: - Use `.` to access fields on a struct value. - Use `->` when you have a pointer to a struct. - `strcpy` is for strings; use direct assignment for integers.
- Key takeaways: - Structs group related fields into one type. - Use `.` for values and `->` for pointers. Try it: - Create a second `Book` and print both. - Write a function that prints a `Book`.

## 32_struct_bitwise.c
Source: [32_struct_bitwise.c](../code/09_structures_unions/32_struct_bitwise.c.md)

- Bit-wise: It is a concept of using memory in an optimized way. It is only used for struct and can be used for union as well, but anyway union uses larger memory of the member inside it, so it is only useful for struct. We should use bit-wise only when we know how much or limit our member in struct is going to take at max. So we can define the limit for our member in bit format like (1,2,3,4,etc.). 1 = (0,1), 2= (00,01,10,11), 3 = (000,001,010,011,100,101,110,111) so in above example 1 can store 1 or 0, 2 can store (0 to 3) 3 can store up to 7, so we can define the range in bit format. If the value lies outside of the range then the data is truncated to its max limit. The sizes are allocated in 4 byte units. It works only on int data type or supported data type by bits. syntax: struct { unsigned int age :4; -> Here age can hold up to 4 bit data for 0 to 15 member : bit_limit }
- Learning notes: - Bit-fields pack multiple values into a single storage unit. - Signedness and layout can be compiler-specific. - Use bit-fields for size optimization, not for portability.
- Key takeaways: - Bit-fields pack values into fewer bits. - Layout can vary by compiler. Try it: - Assign values to each field and print them. - Increase a field size and recheck `sizeof`.

## 33_union_type.c
Source: [33_union_type.c](../code/09_structures_unions/33_union_type.c.md)

- Union: A union is a special data type available in C that allows to store different data types in the same memory location. You can define a union with many members, but only one member can contain a value at any given time. Unions provide an efficient way of using the same memory location for multiple-purpose. The memory occupied by a union will be large enough to hold the largest member of the union. NOTE: Last edited value will occupy the memory location, hence other values can't be accessed or stored. Only one at a time.
- Learning notes: - All union members share the same memory. - Only the last written member has a meaningful value. - Useful for saving memory when only one of several types is used at a time.
- Age will be erased because name is overwritten in the memory location.
- Key takeaways: - Unions share the same memory across all fields. - Only the last written field is reliable. Try it: - Add another member and observe size. - Print the union size with `sizeof`.


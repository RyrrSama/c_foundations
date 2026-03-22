# Arrays Strings

Folder: `06_arrays_strings`

## 17_arrays.c
Source: [17_arrays.c](../code/06_arrays_strings/17_arrays.c.md)

- Learning notes: - Arrays decay to pointers when passed to functions. - Use `sizeof(array) / sizeof(array[0])` for array length in the same scope. - Pointer arithmetic is scaled by element size.
- Here function return type is an int pointer.
- C does not return a full array as function return type.
- So we can only return pointer to the array by array name.
- Note : C does not advocate returning the address of a local variable to outside of the function, so you would have to define the local variable as static variable.
- function pointer variable
- int find_average(int *array);
- int find_average(int array[size]);
- int find_average(int array[]);
- all three ways are correct
- double balance[10];
- printf("%f", reading[3]);
- print_2by2_matrix();
- int mark_list[] = {1,2,3,4,5,6};
- find_average(mark_list, 6);
- Here return is not a full array so we are creating pointer
- We should not create an array variable to store an array function return type
- int *multiper_table = get_tables(4);
- for (int index=0; index<10;index++){
- printf("%d\n", multiper_table[index]);
- }
- Assigning the array address to double pointer.
- We cannot use sizeof for array like other data types.
- The array variable returns first address of the starting element
- of the array.
- So it will return the size of the first element in the list.
- So we need to give the size of list in order to check
- The total array size.
- Formula to calculate total memory to store the array:
- sizeof(datatype) * length_of_array
- printf("Size of given array : %d",sizeof(array));
- Static variable to return memory data outside function.
- Local memory will be destroyed once it goes out of scope.
- Key takeaways: - Arrays decay to pointers when passed to functions. - Use `sizeof` only in the same scope as the array definition. Try it: - Print the average using `find_average`. - Return a static array of 5 squares.

## 18_multi_dimension_array.c
Source: [18_multi_dimension_array.c](../code/06_arrays_strings/18_multi_dimension_array.c.md)

- Learning notes: - Multidimensional arrays are stored in row-major order in C. - Each inner pair `{}` initializes a row (or sub-array).
- Key takeaways: - Multidimensional arrays are contiguous in row-major order. - Inner braces initialize sub-arrays. Try it: - Print all elements with nested loops. - Change dimensions to [3][2][2] and reinitialize.

## 19_array_pointers.c
Source: [19_array_pointers.c](../code/06_arrays_strings/19_array_pointers.c.md)

- Learning notes: - An array of pointers stores addresses, not the values themselves. - String literals are read-only; use `char *` for literals, `char[]` for mutable strings.
- This is char pointer which can hold a string in it.
- we can access each char by using index in char* pointer.
- This is char array which holds a single char in each index.
- We can access each value at each index
- %c for char and %s for string
- This is array of strings in a single list; we can access each name by index.
- And we can access each char in our string by double indexing like multi dimension array.
- Key takeaways: - Arrays of pointers hold addresses, not values. - String literals should not be modified. Try it: - Print the length of each name in `name_list`. - Change `name` to a mutable array and edit it.

## 20_strings.c
Source: [20_strings.c](../code/06_arrays_strings/20_strings.c.md)

- There is no String datatype in C.
- Char arrays are used as a string in C.
- This is a sequence of characters.
- NOTE: Strings are actually one-dimensional array of characters terminated by a null character '\0'. Thus a null-terminated string contains the characters that comprise The string followed by a null. The following declaration and initialization create a string consisting of the word "Hello". To hold the null character at the end of the array, the size of the character array containing the string is one more than the number of characters in the word "Hello." You do not place the null character at the end of a string constant. The C compiler automatically places the '\0' at the end of the string when it initializes the array.
- By using array name it uses the char* pointer to read starting value till it reaches
- Null terminator to end the string.
- Key takeaways: - Strings are `char` arrays ending with `\0`. - `printf("%s")` reads until the null terminator. Try it: - Create a string with spaces and print it. - Manually set the last char to `\0` and observe.

## 21_string_functions.c
Source: [21_string_functions.c](../code/06_arrays_strings/21_string_functions.c.md)

- string header file holds built-in string functions in it.
- Learning notes: - `strcpy` and `strcat` require null-terminated strings. - Always ensure destination buffers are large enough. - Use `strlen` to get the length excluding the '\0'.
- Copy the string src3 to src1 by value.
- Syntax : strcpy(des,src)
- destination should be big enough to hold the src values len(dest) > len(src)
- Address of given variable wont be changed; values in address will be overwritten.
- Concat both strings together src2 on the end of src1
- The src1 should be big enough to hold both values in the variable.
- Syntax : strcat(dest,src) -> destsrc
- It replaces value in src1 by appending it.
- It returns Nothing.
- strlen() is used to return the length of the given string.
- It returns the length of the string, not the declared array length.
- Key takeaways: - `strcpy` and `strcat` assume enough space in destination. - `strlen` returns length without the null terminator. Try it: - Use `strncpy` and compare results. - Append a space before `src2` and print the result.


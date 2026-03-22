# 17_arrays.c

Source: [17_arrays.c](../code/06_arrays_strings/17_arrays.c.md)

## Comments

```text
Learning notes:
- Arrays decay to pointers when passed to functions.
- Use `sizeof(array) / sizeof(array[0])` for array length in the same scope.
- Pointer arithmetic is scaled by element size.
```

```text
Here function return type is an int pointer.
```

```text
C does not return a full array as function return type.
```

```text
So we can only return pointer to the array by array name.
```

```text
Note :
C does not advocate returning the address of a local variable to outside
of the function, so you would have to define the local variable as static variable.
```

```text
function pointer variable
```

```text
int find_average(int *array);
```

```text
int find_average(int array[size]);
```

```text
int find_average(int array[]);
```

```text
all three ways are correct
```

```text
double balance[10];
```

```text
printf("%f", reading[3]);
```

```text
print_2by2_matrix();
```

```text
int mark_list[] = {1,2,3,4,5,6};
```

```text
find_average(mark_list, 6);
```

```text
Here return is not a full array so we are creating pointer
```

```text
We should not create an array variable to store an array function return type
```

```text
int *multiper_table = get_tables(4);
```

```text
for (int index=0; index<10;index++){
```

```text
printf("%d\n", multiper_table[index]);
```

```text
}
```

```text
Assigning the array address to double pointer.
```

```text
We cannot use sizeof for array like other data types.
```

```text
The array variable returns first address of the starting element
```

```text
of the array.
```

```text
So it will return the size of the first element in the list.
```

```text
So we need to give the size of list in order to check
```

```text
The total array size.
```

```text
Formula to calculate total memory to store the array:
```

```text
sizeof(datatype) * length_of_array
```

```text
printf("Size of given array : %d",sizeof(array));
```

```text
Static variable to return memory data outside function.
```

```text
Local memory will be destroyed once it goes out of scope.
```

```text
Key takeaways:
- Arrays decay to pointers when passed to functions.
- Use `sizeof` only in the same scope as the array definition.

Try it:
- Print the average using `find_average`.
- Return a static array of 5 squares.
```


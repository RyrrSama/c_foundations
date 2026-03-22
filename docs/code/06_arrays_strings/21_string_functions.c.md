# 21_string_functions.c

Source: `06_arrays_strings/21_string_functions.c`

```c
#include<stdio.h>
// string header file holds built-in string functions in it.
#include<string.h>

/*
Learning notes:
- `strcpy` and `strcat` require null-terminated strings.
- Always ensure destination buffers are large enough.
- Use `strlen` to get the length excluding the '\0'.
*/

int main(){

    char src1[15] = "HELLO"; // Adds '\0' automatically.
    char src2[] = "WORD";
    char src3[] = "welcome";
    // Copy the string src3 to src1 by value.
    // Syntax : strcpy(des,src)
    // destination should be big enough to hold the src values len(dest) > len(src)
    // Address of given variable wont be changed; values in address will be overwritten.
    printf("%p\n",(void*)src3);
    printf("%p\n",(void*)src1);
    strcpy(src3,src1);
    printf("%p\n",(void*)src3);
    printf("%p\n",(void*)src1);
    // Concat both strings together src2 on the end of src1
    // The src1 should be big enough to hold both values in the variable.
    // Syntax : strcat(dest,src) -> destsrc
    // It replaces value in src1 by appending it.
    // It returns Nothing.
    strcat(src1,src2);
    printf("%s\n",src1);
    // strlen() is used to return the length of the given string.
    // It returns the length of the string, not the declared array length.
    int length_str = strlen(src1);
    printf("%s -> %d",src1,length_str);
    return 0;

}

/*
Key takeaways:
- `strcpy` and `strcat` assume enough space in destination.
- `strlen` returns length without the null terminator.

Try it:
- Use `strncpy` and compare results.
- Append a space before `src2` and print the result.
*/

```

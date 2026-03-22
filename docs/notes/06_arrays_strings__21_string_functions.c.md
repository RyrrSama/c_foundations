# 21_string_functions.c

Source: [21_string_functions.c](../code/06_arrays_strings/21_string_functions.c.md)

## Comments

```text
string header file holds built-in string functions in it.
```

```text
Learning notes:
- `strcpy` and `strcat` require null-terminated strings.
- Always ensure destination buffers are large enough.
- Use `strlen` to get the length excluding the '\0'.
```

```text
Copy the string src3 to src1 by value.
```

```text
Syntax : strcpy(des,src)
```

```text
destination should be big enough to hold the src values len(dest) > len(src)
```

```text
Address of given variable wont be changed; values in address will be overwritten.
```

```text
Concat both strings together src2 on the end of src1
```

```text
The src1 should be big enough to hold both values in the variable.
```

```text
Syntax : strcat(dest,src) -> destsrc
```

```text
It replaces value in src1 by appending it.
```

```text
It returns Nothing.
```

```text
strlen() is used to return the length of the given string.
```

```text
It returns the length of the string, not the declared array length.
```

```text
Key takeaways:
- `strcpy` and `strcat` assume enough space in destination.
- `strlen` returns length without the null terminator.

Try it:
- Use `strncpy` and compare results.
- Append a space before `src2` and print the result.
```


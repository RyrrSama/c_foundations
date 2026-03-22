# 04_integer_datatype.c

Source: [04_integer_datatype.c](../code/02_data_types/04_integer_datatype.c.md)

## Comments

```text
Built-in library used to hold compiler range macros.
```

```text
Learning notes:
- Signed vs unsigned affects range and overflow behavior.
- Use format specifiers that match the type (e.g., %u for unsigned int).
- `sizeof` returns `size_t` (an unsigned type).
```

```text
int is an integer data type.
```

```text
int can hold positive as well negative values.
```

```text
It is called signed int which is `int`.
```

```text
INT_MIN used to tell compiler int data type min range supported.
```

```text
INT_MAX used to tell compiler int data type max range supported.
```

```text
unsigned int is used to store only positive values.
```

```text
uint is not standard so use unsigned int always.
```

```text
The minimum is zero.
```

```text
It can never underflow below 0; it wraps around.
```

```text
So adding UINT_MAX + 1 results in 0.
```

```text
char is used to store number as well single char between 0 to 255.
```

```text
signed char can store from -128 to 127.
```

```text
unsigned char can store from 0 to 255.
```

```text
char takes 1 byte to store.
```

```text
short is used for smaller values than int.
```

```text
It takes 2 bytes to store a short value.
```

```text
Values range from -32,768 to 32,767 (typical).
```

```text
long is for larger values.
```

```text
Used for calculation mostly.
```

```text
It takes 8 or 4 bytes depending on the system.
```

```text
sizeof() returns the memory a system takes to store an object.
```

```text
It returns value in bytes.
```

```text
It is useful to locate next item in array by using array type.
```

```text
And also useful to point next pointer for same datatype.
```

```text
Notes on puts() and printf().
```

```text
puts() prints only strings (const char * supported).
```

```text
printf() is used to display formatted output (pattern, values).
```

```text
puts() adds a newline automatically but printf() does not.
```

```text
Key takeaways:
- Signed vs unsigned changes range and overflow behavior.
- Use the correct `printf` format specifier for each type.

Try it:
- Print `sizeof(long)` and compare on your system.
- Add two `unsigned int` values near `UINT_MAX`.
```


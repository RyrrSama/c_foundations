# 09_ascii_code.c

Source: [09_ascii_code.c](../code/01_basics/09_ascii_code.c.md)

## Comments

```text
The <stdio.h> header provides generic file operation support and supplies functions
with narrow character input/output capabilities.
```

```text
Learning notes:
- ASCII printable characters are 32..126; 127 is DEL.
- `putchar` writes a single character; it returns the character written.
```

```text
main() where function execution
```

```text
outputs char strings to output stream without '\n' at the end by default
```

```text
puts() used to put char string in output stream with '\n' at the end of the string
```

```text
pre increment ++Variable: increment happens same line.
```

```text
post increment Variable++: increment happens from next line.
```

```text
All printable char starts from 32 to 127 ASCII code.
```

```text
putchar() is used to convert ASCII char to output stream before displaying
```

```text
Here we used ternary operator (condition) ? True block : False block
```

```text
Key takeaways:
- ASCII printable range is 32..126.
- `putchar` prints one character at a time.

Try it:
- Print only letters using a condition.
- Change the formatting to 8 columns per line.
```


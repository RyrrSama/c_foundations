# 02_io_basics.c

Source: [02_io_basics.c](../code/01_basics/02_io_basics.c.md)

## Comments

```text
Learning notes:
- `scanf` stops reading a %s token at whitespace; for full lines use `fgets`.
- Avoid `gets` (removed from C11) because it can overflow the buffer.
- Prefer checking return values of input functions in real programs.
```

```text
puts("Enter the char : ");
```

```text
int ascii_code = getchar();
```

```text
puts("Character entered was : ");
```

```text
putchar(ascii_code);
```

```text
puts("");
```

```text
gets(name);
```

```text
Key takeaways:
- `scanf("%s")` reads a word; use width to avoid overflow.
- `puts` prints a string and adds a newline.

Try it:
- Replace `scanf` with `fgets` to read full lines.
- Print the length of the input string.
```


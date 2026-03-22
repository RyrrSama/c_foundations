# 01_hello_world.c

Source: [01_hello_world.c](../code/01_basics/01_hello_world.c.md)

## Comments

```text
Built-in header that declares printf.
```

```text
stdio -> Standard Input/Output
```

```text
Preprocessing directive:
```

```text
#include is the preprocessing directive
```

```text
which runs before compilation starts.
```

```text
This will include the source code of the header file.
```

```text
Learning notes:
- Headers are pasted by the preprocessor before compilation.
- `main` is the program entry point; returning 0 means success.
- `\n` moves the cursor to a new line; useful to flush output on some consoles.
```

```text
This is the main function.
```

```text
main() is the entry point for all programs.
```

```text
Every program should have a main function declaration.
```

```text
int is the return type of main, which indicates success/failure.
```

```text
void parameter means no parameters for the function.
```

```text
printf is declared in stdio.h.
```

```text
parameter should be char * type.
```

```text
printf prints a string in the console.
```

```text
\n is the escape character used for newline.
```

```text
Return exit code of the program.
```

```text
Zero indicates success; non-zero indicates failure.
```

```text
Key takeaways:
- `#include` pulls in declarations before compilation.
- `main` returns 0 on success.

Try it:
- Change the message and add another `printf`.
- Return a non-zero code and observe the exit status.
```


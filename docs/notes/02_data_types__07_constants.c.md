# 07_constants.c

Source: [07_constants.c](../code/02_data_types/07_constants.c.md)

## Comments

```text
There are two ways to define a constant.
```

```text
#define preprocess
```

```text
const keyword
```

```text
Learning notes:
- `const` has type information; `#define` is a textual substitution.
- Prefer `const` for variables so the debugger can inspect them.
- Use uppercase for macros by convention.
```

```text
Data defined by the #define macro definition are preprocessed,
```

```text
so that your entire code can use it.
```

```text
This can free up space and increase compilation times.
```

```text
whereas #DEFINEs are handled by the preprocessor.
```

```text
It is faster than const
```

```text
It can be changed at compile time with the -D flag.
```

```text
By using -D we can redefine it.
```

```text
It replaces text like a regex.
```

```text
It cannot do type checking.
```

```text
CONSTs are handled by the compiler,
```

```text
The big advantage of const over #define is type checking.
```

```text
It cannot be changed.
```

```text
You can technically change it via pointers, but the compiler will allow it.
```

```text
This is not a good practice.
```

```text
puts and printf can only print const char strings.
```

```text
To print variables we need to use printf with a format string.
```

```text
Key takeaways:
- `const` enables type checking.
- Macros are replaced before compilation.

Try it:
- Use `const double` and print with `%f`.
- Pass `-D` to redefine `AREA` at compile time.
```


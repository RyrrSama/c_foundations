# 58_use_headers_new.c

Source: [58_use_headers_new.c](../code/26_headers_as_new/58_use_headers_new.c.md)

## Comments

```text
Multi-file header example:
- math_utils_new.h declares functions.
- math_utils_new.c defines functions.
- This file uses the declarations.
```

```text
Key takeaways:
- Compile with both .c files.
- Headers only contain declarations.

Try it:
- Add a subtract function and update the header.
- Compile: gcc 58_use_headers_new.c 58_math_utils_new.c -o headers_demo
```


# 48_build_headers_new.c

Source: [48_build_headers_new.c](../code/20_cli_build_as_new/48_build_headers_new.c.md)

## Comments

```text
Build and headers (notes):
- Use .h files for declarations, .c for definitions.
- Include guards prevent multiple inclusion.

Example guard pattern:
#ifndef MY_HEADER_H
#define MY_HEADER_H
// declarations
#endif
```

```text
Key takeaways:
- Separate compilation enables faster builds.
- Link all .o files into one executable.

Try it:
- Move add into a separate file and link both.
- Create a header with the add declaration.
```


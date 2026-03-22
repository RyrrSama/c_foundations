# 57_include_guards_new.c

Source: [57_include_guards_new.c](../code/26_headers_as_new/57_include_guards_new.c.md)

## Comments

```text
Include guards:
- Prevent multiple inclusion of the same header.
```

```text
Example guard pattern:
#ifndef MY_HEADER_H
#define MY_HEADER_H
// declarations
#endif
```

```text
Key takeaways:
- Always guard headers.
- Use unique macro names for guards.

Try it:
- Define a header twice and see the compiler error without guards.
- Switch to #pragma once and compare.
```


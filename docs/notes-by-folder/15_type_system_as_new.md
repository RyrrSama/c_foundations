# Type System

Folder: `15_type_system_as_new`

## 41_enum_bool_size_t_new.c
Source: [41_enum_bool_size_t_new.c](../code/15_type_system_as_new/41_enum_bool_size_t_new.c.md)

- Type system additions: - enum defines named integer constants. - bool comes from stdbool.h (C99). - size_t is an unsigned size type.
- Key takeaways: - enum improves readability for constant values. - size_t is used for sizes and array indices. Try it: - Add a new enum value and print it. - Replace bool with _Bool and compare.

## 42_qualifiers_new.c
Source: [42_qualifiers_new.c](../code/15_type_system_as_new/42_qualifiers_new.c.md)

- Type qualifiers: - volatile tells the compiler a value can change unexpectedly. - restrict promises no aliasing for pointers (optimization hint).
- Key takeaways: - volatile prevents some compiler optimizations. - restrict can improve performance when used correctly. Try it: - Remove restrict and compare results. - Change flag and recompile.


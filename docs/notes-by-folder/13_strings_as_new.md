# Strings

Folder: `13_strings_as_new`

## 38_safe_strings_new.c
Source: [38_safe_strings_new.c](../code/13_strings_as_new/38_safe_strings_new.c.md)

- Safer string handling: - Use snprintf to avoid overflow. - Track buffer sizes carefully.
- Key takeaways: - snprintf always null-terminates if size > 0. - Avoid strcpy/strcat without size checks. Try it: - Increase the name length and observe truncation. - Append a number using snprintf.


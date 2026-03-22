# 42_qualifiers_new.c

Source: [42_qualifiers_new.c](../code/15_type_system_as_new/42_qualifiers_new.c.md)

## Comments

```text
Type qualifiers:
- volatile tells the compiler a value can change unexpectedly.
- restrict promises no aliasing for pointers (optimization hint).
```

```text
Key takeaways:
- volatile prevents some compiler optimizations.
- restrict can improve performance when used correctly.

Try it:
- Remove restrict and compare results.
- Change flag and recompile.
```


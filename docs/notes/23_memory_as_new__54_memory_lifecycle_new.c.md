# 54_memory_lifecycle_new.c

Source: [54_memory_lifecycle_new.c](../code/23_memory_as_new/54_memory_lifecycle_new.c.md)

## Comments

```text
Memory lifecycle:
- Allocate, use, then free.
- Avoid use-after-free and double free.
```

```text
Key takeaways:
- Always free allocations once.
- Set pointers to NULL after free.

Try it:
- Allocate an array of 5 ints and free it.
- Uncomment a second free to see what happens.

Debug tip:
- Use AddressSanitizer to catch leaks and invalid access.
- Example (GCC/Clang): gcc -fsanitize=address -g 54_memory_lifecycle_new.c -o mem_check
```


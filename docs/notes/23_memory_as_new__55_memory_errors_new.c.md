# 55_memory_errors_new.c

Source: [55_memory_errors_new.c](../code/23_memory_as_new/55_memory_errors_new.c.md)

## Comments

```text
Common memory mistakes (example patterns):
- Leak: forgetting to free.
- Use-after-free: using memory after free.
```

```text
Uncomment to see a leak (no free).
```

```text
return 0;
```

```text
Uncomment to see use-after-free risk.
```

```text
printf("%d\n", p[0]);
```

```text
Key takeaways:
- Leaks happen when you lose the last pointer to an allocation.
- Use-after-free can cause crashes or corruption.

Try it:
- Add a second pointer alias to p and observe.
- Use a tool like AddressSanitizer to detect errors.

Debug tip:
- Example (GCC/Clang): gcc -fsanitize=address -g 55_memory_errors_new.c -o mem_errors
```


# 51_memory_utils_new.c

Source: [51_memory_utils_new.c](../code/23_memory_as_new/51_memory_utils_new.c.md)

## Comments

```text
Memory utilities:
- memcpy copies raw bytes (no overlap).
- memmove handles overlap safely.
- memset fills memory with a byte value.
```

```text
Key takeaways:
- Use memmove when regions overlap.
- memset operates on bytes, not elements.

Try it:
- Compare memcpy and memmove with overlap.
- Use memcmp to compare two buffers.
```


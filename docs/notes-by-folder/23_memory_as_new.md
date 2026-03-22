# Memory

Folder: `23_memory_as_new`

## 51_memory_utils_new.c
Source: [51_memory_utils_new.c](../code/23_memory_as_new/51_memory_utils_new.c.md)

- Memory utilities: - memcpy copies raw bytes (no overlap). - memmove handles overlap safely. - memset fills memory with a byte value.
- Key takeaways: - Use memmove when regions overlap. - memset operates on bytes, not elements. Try it: - Compare memcpy and memmove with overlap. - Use memcmp to compare two buffers.

## 54_memory_lifecycle_new.c
Source: [54_memory_lifecycle_new.c](../code/23_memory_as_new/54_memory_lifecycle_new.c.md)

- Memory lifecycle: - Allocate, use, then free. - Avoid use-after-free and double free.
- Key takeaways: - Always free allocations once. - Set pointers to NULL after free. Try it: - Allocate an array of 5 ints and free it. - Uncomment a second free to see what happens. Debug tip: - Use AddressSanitizer to catch leaks and invalid access. - Example (GCC/Clang): gcc -fsanitize=address -g 54_memory_lifecycle_new.c -o mem_check

## 55_memory_errors_new.c
Source: [55_memory_errors_new.c](../code/23_memory_as_new/55_memory_errors_new.c.md)

- Common memory mistakes (example patterns): - Leak: forgetting to free. - Use-after-free: using memory after free.
- Uncomment to see a leak (no free).
- return 0;
- Uncomment to see use-after-free risk.
- printf("%d\n", p[0]);
- Key takeaways: - Leaks happen when you lose the last pointer to an allocation. - Use-after-free can cause crashes or corruption. Try it: - Add a second pointer alias to p and observe. - Use a tool like AddressSanitizer to detect errors. Debug tip: - Example (GCC/Clang): gcc -fsanitize=address -g 55_memory_errors_new.c -o mem_errors


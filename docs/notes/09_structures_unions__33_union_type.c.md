# 33_union_type.c

Source: [33_union_type.c](../code/09_structures_unions/33_union_type.c.md)

## Comments

```text
Union:
A union is a special data type available in C that allows to store
different data types in the same memory location.

You can define a union with many members,
but only one member can contain a value at any given time.

Unions provide an efficient way of using the same memory location
for multiple-purpose.

The memory occupied by a union will be large
enough to hold the largest member of the union.

NOTE:
Last edited value will occupy the memory location, hence other
values can't be accessed or stored. Only one at a time.
```

```text
Learning notes:
- All union members share the same memory.
- Only the last written member has a meaningful value.
- Useful for saving memory when only one of several types is used at a time.
```

```text
Age will be erased because name is overwritten in the memory location.
```

```text
Key takeaways:
- Unions share the same memory across all fields.
- Only the last written field is reliable.

Try it:
- Add another member and observe size.
- Print the union size with `sizeof`.
```


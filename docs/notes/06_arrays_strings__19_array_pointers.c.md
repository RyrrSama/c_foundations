# 19_array_pointers.c

Source: [19_array_pointers.c](../code/06_arrays_strings/19_array_pointers.c.md)

## Comments

```text
Learning notes:
- An array of pointers stores addresses, not the values themselves.
- String literals are read-only; use `char *` for literals, `char[]` for mutable strings.
```

```text
This is char pointer which can hold a string in it.
```

```text
we can access each char by using index in char* pointer.
```

```text
This is char array which holds a single char in each index.
```

```text
We can access each value at each index
```

```text
%c for char and %s for string
```

```text
This is array of strings in a single list; we can access each name by index.
```

```text
And we can access each char in our string by double indexing like multi dimension array.
```

```text
Key takeaways:
- Arrays of pointers hold addresses, not values.
- String literals should not be modified.

Try it:
- Print the length of each name in `name_list`.
- Change `name` to a mutable array and edit it.
```


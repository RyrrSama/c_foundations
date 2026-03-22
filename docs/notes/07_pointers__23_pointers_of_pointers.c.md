# 23_pointers_of_pointers.c

Source: [23_pointers_of_pointers.c](../code/07_pointers/23_pointers_of_pointers.c.md)

## Comments

```text
Learning notes:
- `int **` points to an `int *`.
- Double dereference (`**`) yields the original int value.
```

```text
To define pointer to pointer we need to define it with **var_name;
```

```text
the outermost * denotes a pointer variable and the inner * denotes the variable type.
```

```text
which means it will hold a pointer data type address in it.
```

```text
we can dereference the reference by using ** for a pointer to pointer.
```

```text
Key takeaways:
- `int **` stores the address of an `int *`.
- Use `**` to reach the original `int` value.

Try it:
- Add a third level pointer (`int ***`).
- Print addresses at each level.
```


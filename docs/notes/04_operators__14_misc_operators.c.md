# 14_misc_operators.c

Source: [14_misc_operators.c](../code/04_operators/14_misc_operators.c.md)

## Comments

```text
unary & operator:

This is used to return address of a variable.
mostly used to get address of the variable.

unary * operator:

This is used to declare a pointer variable.
This is also used to dereference a pointer variable to get value saved in the pointer.
Pointer variable can only store address.

ternary operator:
This is a single line if statement.
syntax:
condition ? True_block : False_block
```

```text
Learning notes:
- `%p` is the correct format specifier for pointers.
- The conditional operator returns one of two expressions.
```

```text
Key takeaways:
- `&` gets an address; `*` dereferences a pointer.
- The ternary operator is a compact `if/else`.

Try it:
- Print the address of `b` using `%p` and `(void*)`.
- Use the ternary operator to choose between two numbers.
```


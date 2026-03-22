# 53_assert_new.c

Source: [53_assert_new.c](../code/25_assert_as_new/53_assert_new.c.md)

## Comments

```text
Assertions:
- assert checks a condition in debug builds.
- If the condition is false, the program aborts.
```

```text
Key takeaways:
- assert is for programmer errors, not user errors.
- Define NDEBUG to disable asserts.

Try it:
- Call divide(10, 0) to see the assert.
- Compile with -DNDEBUG and observe behavior.
```


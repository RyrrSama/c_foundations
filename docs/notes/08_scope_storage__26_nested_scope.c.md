# 26_nested_scope.c

Source: [26_nested_scope.c](../code/08_scope_storage/26_nested_scope.c.md)

## Comments

```text
Each identifier that appears in a C program is visible (that is, may be used) only in some possibly discontiguous portion of the source code called its scope.
Within a scope, an identifier may designate more than one entity only if the entities are in different namespaces.

C has four kinds of scopes:

1.block scope
2.file scope
3.function scope
4.function prototype scope
```

```text
Learning notes:
- Inner scopes can shadow (hide) outer names.
- Prefer distinct names to reduce confusion in larger programs.
```

```text
Storage about File-scope
```

```text
identifiers have external linkage and static storage duration by default.
```

```text
Storage about Block scope
```

```text
Block-scope variables have no linkage and automatic storage duration by default.
Note that storage duration for non-VLA local variables begins when the block is entered,
but until the declaration is seen, the variable is not in scope and cannot be accessed.
```

```text
Outer Block scope starts here and hides file scope.
```

```text
Block is used for all blocks like (functions, if, else, while, etc.).
```

```text
Block scope ends at block end '}'.
```

```text
Function scope:
```

```text
The scope of a name introduced in the parameter list of a function declaration
```

```text
that is not a definition ends at the end of the function declarator.
```

```text
Key takeaways:
- Inner scopes shadow outer names.
- File-scope names are visible across functions in the same file.

Try it:
- Add another inner block and shadow `userName` again.
- Move `userName` inside `main` and observe changes.
```


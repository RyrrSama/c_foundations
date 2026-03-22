# 25_scope_types.c

Source: [25_scope_types.c](../code/08_scope_storage/25_scope_types.c.md)

## Comments

```text
Global variable:
```

```text
Learning notes:
- Scope answers: where is this name visible?
- Storage duration answers: how long does it live?
- Linkage answers: can other files see it?
```

```text
Here age is formal parameter it is similar to local
local variable.
```

```text
Similarly formal parameter will take precedence inside a function
then a global variable.
```

```text
Note:

When a local variable is defined, it is not initialized by the system,
you must initialize it yourself.

Global variables are initialized automatically
by the system when you define them as follows.

int -> 0
char -> '\0'
double -> 0
float -> 0
pointer -> NULL
```

```text
local variable
```

```text
Local variable and Global variable can have same name.
local variable will take precedence than global variable inside
block or functions.
```

```text
Here formal parameter will print due to precedence
```

```text
Key takeaways:
- Local scope hides global names when they overlap.
- Globals are initialized by default; locals are not.

Try it:
- Add a local `username` inside `print_username`.
- Print the global `username` using a different name.
```


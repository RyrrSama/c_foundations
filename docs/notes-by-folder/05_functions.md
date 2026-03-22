# Functions

Folder: `05_functions`

## 15_functions.c
Source: [15_functions.c](../code/05_functions/15_functions.c.md)

- function declaration: Declaration of function used to tell compiler about function return type , parameter list, function name e.t.c Function declaration should be done at the beginning of the file in order to use the function anywhere in our programs Declaration should be at the beginning of the file.
- Learning notes: - Prototypes let the compiler type-check calls before the definition. - Returning values by `return` ends the function.
- Key takeaways: - Function prototypes enable type checking before definitions. - Return values are passed back via `return`. Try it: - Add a function that returns the minimum value. - Move function definitions above `main` and remove prototypes.

## 16_function_arguments.c
Source: [16_function_arguments.c](../code/05_functions/16_function_arguments.c.md)

- Learning notes: - Call-by-value copies arguments; call-by-reference uses pointers. - Swapping in C typically uses pointer parameters.
- Key takeaways: - Call-by-value does not modify caller variables. - Call-by-reference uses pointers to update values. Try it: - Add a swap for `double` using pointers. - Write a function that increments a counter via pointer.


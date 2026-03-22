# Data Types

Folder: `02_data_types`

## 03_variable_declaration_init.c
Source: [03_variable_declaration_init.c](../code/02_data_types/03_variable_declaration_init.c.md)

- Learning notes: - Declarations tell the compiler the type and name; definitions allocate storage. - Initialization gives variables a known starting value. - Local (automatic) variables are not auto-initialized.
- Variable declaration: Variable declaration tells the compiler where to store and how much space is needed to store the variable in memory. A variable declaration provides assurance to the compiler that there exists a variable with the given type and name so that the compiler can proceed for further compilation without requiring the complete detail about the variable. A variable declaration is useful when you are using multiple files and you define your variable in one of the files which will be available at the time of linking of the program
- Variable initializer: Variable initializer is used to assign a value to declared memory. Before initialization, the variable must be declared.
- Note :
- variables with static storage duration are implicitly initialized with NULL
- All bytes have the value 0;
- The initial value of all other variables is undefined.
- The compiler needs actual variable definition at link time.
- A variable definition has its meaning at the time of compilation only
- Key takeaways: - Declarations reserve storage; initialization gives a starting value. - Uninitialized local variables have indeterminate values. Try it: - Initialize all variables in one line and print them. - Add a `const` variable and attempt to change it.

## 04_integer_datatype.c
Source: [04_integer_datatype.c](../code/02_data_types/04_integer_datatype.c.md)

- Built-in library used to hold compiler range macros.
- Learning notes: - Signed vs unsigned affects range and overflow behavior. - Use format specifiers that match the type (e.g., %u for unsigned int). - `sizeof` returns `size_t` (an unsigned type).
- int is an integer data type.
- int can hold positive as well negative values.
- It is called signed int which is `int`.
- INT_MIN used to tell compiler int data type min range supported.
- INT_MAX used to tell compiler int data type max range supported.
- unsigned int is used to store only positive values.
- uint is not standard so use unsigned int always.
- The minimum is zero.
- It can never underflow below 0; it wraps around.
- So adding UINT_MAX + 1 results in 0.
- char is used to store number as well single char between 0 to 255.
- signed char can store from -128 to 127.
- unsigned char can store from 0 to 255.
- char takes 1 byte to store.
- short is used for smaller values than int.
- It takes 2 bytes to store a short value.
- Values range from -32,768 to 32,767 (typical).
- long is for larger values.
- Used for calculation mostly.
- It takes 8 or 4 bytes depending on the system.
- sizeof() returns the memory a system takes to store an object.
- It returns value in bytes.
- It is useful to locate next item in array by using array type.
- And also useful to point next pointer for same datatype.
- Notes on puts() and printf().
- puts() prints only strings (const char * supported).
- printf() is used to display formatted output (pattern, values).
- puts() adds a newline automatically but printf() does not.
- Key takeaways: - Signed vs unsigned changes range and overflow behavior. - Use the correct `printf` format specifier for each type. Try it: - Print `sizeof(long)` and compare on your system. - Add two `unsigned int` values near `UINT_MAX`.

## 05_floating_point_datatype.c
Source: [05_floating_point_datatype.c](../code/02_data_types/05_floating_point_datatype.c.md)

- float.h has macros defined in it for limits for float data types.
- like (FLT_Max,FLT_MIN, e.t.c)
- Learning notes: - `float` is single precision; `double` is double precision. - Use %f (float/double) and %Lf (long double) in printf. - Floating point has rounding error; avoid exact equality checks.
- Floating data do not have signed and unsigned.
- They do not work combined with signed and unsigned keyword.
- float data type used to store float decimal values.
- It takes 4 bytes to store a floating value in our computer.
- It can store about 6 decimal places.
- It takes 8 bytes to store a double value in our computer.
- It can store 15 decimal points.
- long double can store up to 19 decimals.
- It takes 10 bytes to store a long double value.
- Key takeaways: - `float` has less precision than `double`. - Floating point comparisons should allow tolerance. Try it: - Print the same value with `%f` and `%.10f`. - Compare `0.1 + 0.2` to `0.3` and observe.

## 06_type_alias_typedef_define.c
Source: [06_type_alias_typedef_define.c](../code/02_data_types/06_type_alias_typedef_define.c.md)

- typedef: The C programming language provides a keyword called typedef, which you can use to give a type a new name. By convention, uppercase letters are used for these definitions to remind the user that the type name is really a symbolic abbreviation, but you can use lowercase. You can use typedef to give a name to your user defined data types as well. #define: #define is a C directive which is also used to define aliases for various data values. typedef is limited to giving symbolic names to types only whereas #define can be used to define alias for values, you can define 1 as ONE etc. NOTE: typedef interpretation is performed by the compiler. whereas #define statements are processed by the preprocessor. typedef can be used only to set alias name for datatype. #define can be used only to set alias name for datatype value.
- Learning notes: - `typedef` creates a type alias; it does not create a new type. - `#define` is a preprocessor substitution, no type checking.
- Key takeaways: - `typedef` creates a type alias with compiler awareness. - `#define` is a text substitution with no type checking. Try it: - Add a typedef for a struct and use it. - Replace a constant macro with a `const` variable.

## 07_constants.c
Source: [07_constants.c](../code/02_data_types/07_constants.c.md)

- There are two ways to define a constant.
- #define preprocess
- const keyword
- Learning notes: - `const` has type information; `#define` is a textual substitution. - Prefer `const` for variables so the debugger can inspect them. - Use uppercase for macros by convention.
- Data defined by the #define macro definition are preprocessed,
- so that your entire code can use it.
- This can free up space and increase compilation times.
- whereas #DEFINEs are handled by the preprocessor.
- It is faster than const
- It can be changed at compile time with the -D flag.
- By using -D we can redefine it.
- It replaces text like a regex.
- It cannot do type checking.
- CONSTs are handled by the compiler,
- The big advantage of const over #define is type checking.
- It cannot be changed.
- You can technically change it via pointers, but the compiler will allow it.
- This is not a good practice.
- puts and printf can only print const char strings.
- To print variables we need to use printf with a format string.
- Key takeaways: - `const` enables type checking. - Macros are replaced before compilation. Try it: - Use `const double` and print with `%f`. - Pass `-D` to redefine `AREA` at compile time.

## 08_void_datatype.c
Source: [08_void_datatype.c](../code/02_data_types/08_void_datatype.c.md)

- Void data type represents the None value or empty value.
- Void function return type represents that no value will be returned from the function.
- Learning notes: - `void` is used for functions that return nothing. - `void *` can point to any object type; cast before dereferencing.
- Function declaration
- void return type represents that no value will be returned by function.
- function declaration will inform a compiler about the function at compile time
- and allocate the memory for it.
- Here we used void as function return type.
- Here we used void as function parameter type to define no parameters are accepted on call.
- Here we used void as a pointer data type.
- It is used to point the address of the object.
- This can be cast to any data type at runtime.
- Key takeaways: - `void` means no return value or no parameters. - `void *` can hold any object pointer. Try it: - Add a second `void` function that prints a newline. - Cast `void *` to `int *` and read a value.


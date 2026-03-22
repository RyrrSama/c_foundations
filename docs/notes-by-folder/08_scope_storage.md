# Scope Storage

Folder: `08_scope_storage`

## 25_scope_types.c
Source: [25_scope_types.c](../code/08_scope_storage/25_scope_types.c.md)

- Global variable:
- Learning notes: - Scope answers: where is this name visible? - Storage duration answers: how long does it live? - Linkage answers: can other files see it?
- Here age is formal parameter it is similar to local local variable.
- Similarly formal parameter will take precedence inside a function then a global variable.
- Note: When a local variable is defined, it is not initialized by the system, you must initialize it yourself. Global variables are initialized automatically by the system when you define them as follows. int -> 0 char -> '\0' double -> 0 float -> 0 pointer -> NULL
- local variable
- Local variable and Global variable can have same name. local variable will take precedence than global variable inside block or functions.
- Here formal parameter will print due to precedence
- Key takeaways: - Local scope hides global names when they overlap. - Globals are initialized by default; locals are not. Try it: - Add a local `username` inside `print_username`. - Print the global `username` using a different name.

## 26_nested_scope.c
Source: [26_nested_scope.c](../code/08_scope_storage/26_nested_scope.c.md)

- Each identifier that appears in a C program is visible (that is, may be used) only in some possibly discontiguous portion of the source code called its scope. Within a scope, an identifier may designate more than one entity only if the entities are in different namespaces. C has four kinds of scopes: 1.block scope 2.file scope 3.function scope 4.function prototype scope
- Learning notes: - Inner scopes can shadow (hide) outer names. - Prefer distinct names to reduce confusion in larger programs.
- Storage about File-scope
- identifiers have external linkage and static storage duration by default.
- Storage about Block scope
- Block-scope variables have no linkage and automatic storage duration by default. Note that storage duration for non-VLA local variables begins when the block is entered, but until the declaration is seen, the variable is not in scope and cannot be accessed.
- Outer Block scope starts here and hides file scope.
- Block is used for all blocks like (functions, if, else, while, etc.).
- Block scope ends at block end '}'.
- Function scope:
- The scope of a name introduced in the parameter list of a function declaration
- that is not a definition ends at the end of the function declarator.
- Key takeaways: - Inner scopes shadow outer names. - File-scope names are visible across functions in the same file. Try it: - Add another inner block and shadow `userName` again. - Move `userName` inside `main` and observe changes.

## 27_storage_class.c
Source: [27_storage_class.c](../code/08_scope_storage/27_storage_class.c.md)

- auto is a storage class for all local variables they can be defined inside a function or block auto will be default added by compiler while compiling, no need to add them while defining local variable Local variable life span ends at the end of the function and starts once function calls
- int local= 24; both local variables are same
- register storage class this is used for local variable which need to stored in register instead of RAM This means variable can have maximum size equal to register size (usually one word)(usually 4). This variable cannot have memory address for them because they are saved in register instead of RAM So this variable cannot use unary operator '&'. Note : The register should only be used for variables that require quick access such as counters. It should also be noted that defining 'register' does not mean that the variable will be stored in a register. It means that it might be stored in a register depending on hardware and implementation restrictions.
- Static Storage Class: The static storage class instructs the compiler to keep a local variable in existence during the life-time of the program instead of creating and destroying it each time it comes into and goes out of scope. Important : Therefore, making local variables static allows them to maintain their values between function calls. The static modifier may also be applied to global variables. When this is done, it causes that variable's scope to be restricted to the file in which it is declared. In C programming, when static is used on a global variable, it causes only one copy of that member to be shared by all the objects of its class.
- Extern Storage Class: The extern storage class is used to give a reference of a global variable that is visible to ALL the program files. When you use 'extern', the variable cannot be initialized; however, it points the variable name at a storage location that has been previously defined. When you have multiple files and you define a global variable or function, Which will also be used in other files, then extern will be used in another file to provide the reference of defined variable or function. Just for understanding, extern is used to declare a global variable or function in another file. Note: The extern modifier is most commonly used when there are two or more files sharing the same global variables or functions.
- Learning notes: - `auto` is the default for local variables. - `register` is a hint; the compiler may ignore it. - `static` preserves value between calls and limits file visibility for globals. - `extern` declares a symbol defined elsewhere.
- '&miles' throws error register are not stored in RAM to have memory.
- Key takeaways: - `static` keeps a local value between calls. - `extern` declares a symbol defined elsewhere. Try it: - Add another static counter and print both. - Remove `static` from `count` and observe the reset.

## 28_auto_keyword.c
Source: [28_auto_keyword.c](../code/08_scope_storage/28_auto_keyword.c.md)

- auto keyword: - In C, `auto` is the default storage class for local variables. - Writing `auto` is optional; it behaves the same as a normal local variable.
- Key takeaways: - `auto` is the default storage class for locals. - Writing it explicitly is optional in C. Try it: - Remove `auto` and confirm behavior is the same. - Add a second local and print both.

## 29_extern.c
Source: [29_extern.c](../code/08_scope_storage/29_extern.c.md)

- extern keyword is used to declare a variable or function.
- when variable is declared, the memory won't be allocated to it.
- Memory will be allocated only when the variable is defined.
- extern will extend the visibility of the function or variable throughout the program even to multiple files.
- So when we use extern keyword for a variable we should declare it to allocate space if it isn't defined anywhere else.
- A variable can be declared many times in our code but defined only once in a file function or block.
- extern modifier: It is used to re-use the variable that is declared in other files. When we use extern the variable is only declared not defined which means memory is not allocated to it. When we declare an auto variable it is declared and defined which means memory is allocated to it. The compiler will believe whatever the extern says and compiles successfully but linker will throw error if the variable isn't defined anywhere in program scope Note: extern will request compiler to look for definition elsewhere and don't allocate new memory to it. To allocate memory for extern variable we must initialize value for the variable. We can declare variable n number of times in our C but can't define a variable more than one time. When we define a variable in our extern declaration linker will assign value for it from other initialization if not allocate it to our extern defined value.
- Learning notes: - `extern` tells the compiler the symbol exists elsewhere. - Linker errors happen if no definition is found at link time. - Compile both files together to resolve `a` (e.g., `29_extern.c` + `30_extern_sub.c`).
- Key takeaways: - `extern` declares a symbol defined in another file. - Link all related files when compiling. Try it: - Change `a` to a `const int` in both files. - Add a second extern variable and define it in the sub file.

## 30_extern_sub.c
Source: [30_extern_sub.c](../code/08_scope_storage/30_extern_sub.c.md)

- Key takeaways: - A definition allocates storage for a global. - This file supplies `a` for the extern declaration. Try it: - Add another global and extern it from `29_extern.c`. - Change the value and rebuild.


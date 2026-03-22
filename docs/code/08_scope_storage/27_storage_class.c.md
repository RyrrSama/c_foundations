# 27_storage_class.c

Source: `08_scope_storage/27_storage_class.c`

```c
#include<stdio.h>
/* auto is a storage class for all local variables
    they can be defined inside a function or block
    auto will be default added by compiler while compiling, no need
    to add them while defining local variable

    Local variable life span ends at the end of the function and starts once function
    calls */

    // int local= 24; both local variables are same

    /* register storage class this is used for local variable
    which need to stored in register instead of RAM
    This means variable can have maximum size equal to register
    size (usually one word)(usually 4). This variable cannot have
    memory address for them because they are saved in register instead of RAM
    So this variable cannot use unary operator '&'.

    Note :
    The register should only be used for variables
    that require quick access such as counters.
    It should also be noted that defining 'register' does not mean that the variable
    will be stored in a register. It means that it might be stored in a
    register depending on hardware and implementation restrictions.
*/

    /* Static Storage Class:
    The static storage class instructs the compiler to keep a local variable
    in existence during the life-time of the program instead of creating and destroying
    it each time it comes into and goes out of scope.

    Important :
    Therefore, making local variables static allows them to maintain their values
    between function calls.

    The static modifier may also be applied to global variables.
    When this is done, it causes that variable's
    scope to be restricted to the file in which it is declared.

    In C programming, when static is used on a global variable,
    it causes only one copy of that member to be shared by all the objects of its class.*/

    /* Extern Storage Class:
    The extern storage class is used to give a reference of a global variable
    that is visible to ALL the program files.

    When you use 'extern', the variable cannot be initialized; however, it points
    the variable name at a storage location that has been previously defined.

    When you have multiple files and you define a global variable or function,
    Which will also be used in other files, then extern will be used in another file
    to provide the reference of defined variable or function.

    Just for understanding, extern is used to declare a global variable
    or function in another file.

    Note:
    The extern modifier is most commonly used when there are two or more files
    sharing the same global variables or functions.
    */
void counter_function(void);
static int calls = 5;

/*
Learning notes:
- `auto` is the default for local variables.
- `register` is a hint; the compiler may ignore it.
- `static` preserves value between calls and limits file visibility for globals.
- `extern` declares a symbol defined elsewhere.
*/

int main(){

    auto int local = 24; // int local = 24 both are same
    register float miles= 10; // stored in register for quick access
    printf("Size of register Variable : %zu \n",sizeof(miles)); // usually one word (4 byte)
    // '&miles' throws error  register are not stored in RAM to have memory.
    while(calls--)
    counter_function();
}

void counter_function(void){
    static int count= 0;
    count++;
    printf("local static %d and function calls %d\n", count, calls);
}

/*
Key takeaways:
- `static` keeps a local value between calls.
- `extern` declares a symbol defined elsewhere.

Try it:
- Add another static counter and print both.
- Remove `static` from `count` and observe the reset.
*/

```

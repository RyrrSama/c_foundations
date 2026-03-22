# 29_extern.c

Source: `08_scope_storage/29_extern.c`

```c
#include<stdio.h>

// extern keyword is used to declare a variable or function.
// when variable is declared, the memory won't be allocated to it.
// Memory will be allocated only when the variable is defined.
// extern will extend the visibility of the function or variable throughout the program even to multiple files.
// So when we use extern keyword for a variable we should declare it to allocate space if it isn't defined anywhere else.
// A variable can be declared many times in our code but defined only once in a file function or block.
/*
extern modifier:
    It is used to re-use the variable that is declared in other files.
When we use extern the variable is only declared not defined
    which means memory is not allocated to it.
When we declare an auto variable it is declared and defined
    which means memory is allocated to it.
The compiler will believe whatever the extern says and compiles successfully
    but linker will throw error if the variable isn't defined anywhere in program scope
Note:
    extern will request compiler to look for definition elsewhere and don't allocate new memory to it.
        To allocate memory for extern variable we must initialize value for the variable.
    We can declare variable n number of times in our C but can't define a variable more than one time.
    When we define a variable in our extern declaration linker will assign value for it from other
        initialization if not allocate it to our extern defined value.
    */

/*
Learning notes:
- `extern` tells the compiler the symbol exists elsewhere.
- Linker errors happen if no definition is found at link time.
- Compile both files together to resolve `a` (e.g., `29_extern.c` + `30_extern_sub.c`).
*/

extern int a;
int main(){
    printf("%d",a);
    return 0;
}

/*
Key takeaways:
- `extern` declares a symbol defined in another file.
- Link all related files when compiling.

Try it:
- Change `a` to a `const int` in both files.
- Add a second extern variable and define it in the sub file.
*/

```

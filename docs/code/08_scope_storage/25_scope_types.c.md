# 25_scope_types.c

Source: `08_scope_storage/25_scope_types.c`

```c
#include<stdio.h>
// Global variable:
char username[] = "HelloWorld";
/*
Learning notes:
- Scope answers: where is this name visible?
- Storage duration answers: how long does it live?
- Linkage answers: can other files see it?
*/
/*
Here age is formal parameter it is similar to local
local variable.
*/
void print_age(int age);

/*
Similarly formal parameter will take precedence inside a function
then a global variable.
*/
void print_username(char username[]);

/*
Note:

*When a local variable is defined, it is not initialized by the system,
you must initialize it yourself.

*Global variables are initialized automatically
by the system when you define them as follows.

int -> 0
char -> '\0'
double -> 0
float -> 0
pointer -> NULL
*/

int main(void){
    // local variable
    int a =10;
    /* Local variable and Global variable can have same name.
    local variable will take precedence than global variable inside
    block or functions.
    */
    char username[] = "Ramkumar";
    printf("Local variable takes precedence inside function: ");
   puts(username);
   // Here formal parameter will print due to precedence
   print_username("Ramkumar.E");
}

void print_age(int age){
    printf("Given age is : %d", age);
}

void print_username(char username[]){
    printf("The given username : ");
    puts(username);
}

/*
Key takeaways:
- Local scope hides global names when they overlap.
- Globals are initialized by default; locals are not.

Try it:
- Add a local `username` inside `print_username`.
- Print the global `username` using a different name.
*/

```

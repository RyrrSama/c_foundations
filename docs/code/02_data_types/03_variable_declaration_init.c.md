# 03_variable_declaration_init.c

Source: `02_data_types/03_variable_declaration_init.c`

```c
#include<stdio.h>

/*
Learning notes:
- Declarations tell the compiler the type and name; definitions allocate storage.
- Initialization gives variables a known starting value.
- Local (automatic) variables are not auto-initialized.
*/

int main(void){
    /* Variable declaration:
    Variable declaration tells the compiler where to store and
    how much space is needed to store the variable in memory.

    A variable declaration provides assurance to the compiler that there exists
    a variable with the given type and name
    so that the compiler can proceed for further compilation
    without requiring the complete detail about the variable.

    A variable declaration is useful when you are using multiple files and
    you define your variable in one of the files
    which will be available at the time of linking of the program


    */
    int age;        // Declaration: storage is reserved for an int.
    float height;   // Declaration: storage is reserved for a float.
    int roll_no, emp_id;
    /* Variable initializer:
        Variable initializer is used to assign a value to declared memory.
        Before initialization, the variable must be declared. */

    // Note :
    //      variables with static storage duration are implicitly initialized with NULL
    //      All bytes have the value 0;
    //      The initial value of all other variables is undefined.
    //      The compiler needs actual variable definition at link time.
    //      A variable definition has its meaning at the time of compilation only

    age= 24 ;       // Initialization after declaration.
    height = 5.5;   // Float literal defaults to double; implicit conversion happens here.
    roll_no = 114;
    emp_id = 310114106114;


}

/*
Key takeaways:
- Declarations reserve storage; initialization gives a starting value.
- Uninitialized local variables have indeterminate values.

Try it:
- Initialize all variables in one line and print them.
- Add a `const` variable and attempt to change it.
*/

```

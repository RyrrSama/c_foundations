# 15_functions.c

Source: `05_functions/15_functions.c`

```c
#include<stdio.h>
/* function declaration:

    * Declaration of function used to tell compiler about function
    return type , parameter list, function name e.t.c

    * Function declaration should be done at the beginning of the file
    in order to use the function anywhere in our programs

    * Declaration should be at the beginning of the file.
*/

/*
Learning notes:
- Prototypes let the compiler type-check calls before the definition.
- Returning values by `return` ends the function.
*/

int return_max_value(int fvalue, int svalue);
int add_two_number(int fvalue, int svalue);

int main(void){

    int imax = return_max_value(10,20);
    int iadd = add_two_number(4, 4);
    printf("The max value in 10 and 20 is : %d\n", imax);
    printf("The addition of 4+4 both value is : %d\n", iadd);
    return 0;

}

int return_max_value(int fvalue, int svalue){

    int result = 0;
    if (fvalue>svalue)
        result = fvalue;
    else
        result = svalue;
    return result;

}

int add_two_number(int fvalue, int svalue){

    return (fvalue + svalue);
}

/*
Key takeaways:
- Function prototypes enable type checking before definitions.
- Return values are passed back via `return`.

Try it:
- Add a function that returns the minimum value.
- Move function definitions above `main` and remove prototypes.
*/

```

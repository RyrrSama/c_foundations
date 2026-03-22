# 10_conditionals.c

Source: `03_control_flow/10_conditionals.c`

```c
#include<stdio.h>
// C programming language assumes any non-zero and non-null values as true,
// and if it is either zero or null, then it is assumed as false value.

/*
Learning notes:
- Use `==` for comparison, `=` for assignment.
- `if` can be chained with `else if` for multiple checks.
*/
int main(){

    int a = 10;

    if (a>10){
        puts("A is greater than 10");
    }
    else{
        puts("A is smaller than 10");
    }


    if (a%10==0){
        puts("A is divisible by 10");
    }
    else if(a%5==0){
        puts("A is divisible by 5");
    }

}

/*
Key takeaways:
- Non-zero is treated as true in C.
- `else if` chains multiple checks.

Try it:
- Add a check for divisibility by 3.
- Turn the logic into a reusable function.
*/

```

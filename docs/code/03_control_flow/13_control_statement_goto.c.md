# 13_control_statement_goto.c

Source: `03_control_flow/13_control_statement_goto.c`

```c
#include<stdio.h>

/*
Learning notes:
- `goto` is rarely used; prefer structured loops and functions.
- Labels have function scope; they can only be used within the same function.
*/
void print_module_5(int start, int end);

void print_module_5(int start, int end){
    MOD5:
        printf("Number is divisible by 5\n");

    for (int num=start; num<=end; num++ ){
        if (num%5==0){
            num++;
            goto MOD5;
        }
        printf("%d num not divisible by 5\n", num);
    }
}
int main () {

   /* local variable definition */
   int a = 10;

   /* do loop execution */
    LOOP:do {

      if( a == 15) {
         /* skip the iteration */
         a++;
         goto LOOP;
      }

            printf("Value of a: %d\n", a);
      a++;

   }while( a < 20 );

   print_module_5(5,10);

   return 0;
}

/*
Key takeaways:
- `goto` jumps to a label within the same function.
- Prefer structured loops for readability.

Try it:
- Rewrite `print_module_5` without `goto`.
- Add a label to skip a loop iteration.
*/

```

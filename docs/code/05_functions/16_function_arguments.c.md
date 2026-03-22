# 16_function_arguments.c

Source: `05_functions/16_function_arguments.c`

```c
#include<stdio.h>

/*
Learning notes:
- Call-by-value copies arguments; call-by-reference uses pointers.
- Swapping in C typically uses pointer parameters.
*/

void call_by_val_swap(int fvalue, int svalue);
void call_by_ref_swap(int *fvalue, int *svalue);

int main(){
    int fvalue = 100;
    int svalue = 200;

    printf("Before swapping value of fvalue : %d\n",fvalue);
    printf("Before swapping value of svalue : %d\n",svalue);
    call_by_val_swap(fvalue, svalue);
    printf("After swapping value of fvalue : %d\n",fvalue);
    printf("After swapping value of svalue : %d\n",svalue);

    printf("Before swapping value of fvalue : %d\n",fvalue);
    printf("Before swapping value of svalue : %d\n",svalue);
    call_by_ref_swap(&fvalue, &svalue);
    printf("After swapping value of fvalue : %d\n",fvalue);
    printf("After swapping value of svalue : %d\n",svalue);

}

void call_by_ref_swap(int *fvalue, int *svalue){
    int temp = 0;
    temp = *fvalue;
    *fvalue = *svalue;
    *svalue = temp;
}

void call_by_val_swap(int fvalue, int svalue){
    int temp = 0;
    temp = fvalue;
    fvalue = svalue;
    svalue = temp;
}

/*
Key takeaways:
- Call-by-value does not modify caller variables.
- Call-by-reference uses pointers to update values.

Try it:
- Add a swap for `double` using pointers.
- Write a function that increments a counter via pointer.
*/


```

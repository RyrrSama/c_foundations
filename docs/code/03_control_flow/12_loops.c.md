# 12_loops.c

Source: `03_control_flow/12_loops.c`

```c
#include<stdio.h>
/*
Do-while loop runs at least once in our code.

syntax:
    do{}
    while(condition);
*/

/*
Learning notes:
- `while` checks before the loop body; `do-while` checks after.
- `for` is often used when you know the iteration count.
- Use `break` to exit a loop and `continue` to skip an iteration.
*/

static int a =100;

void while_loop(void);
void do_while_loop(void);
void for_loop(void);
void infinity_loop(void);

int main(){
    while_loop();
    for_loop();
    do_while_loop();
    infinity_loop();
}

void while_loop(void){

    while(a>90){
        a--;
        printf("Value of a in while loop: %d\n", a);
    }
}

void for_loop(void){
    for(a; a>50;a--){
        printf("Value of a in for loop: %d\n", a);
    }
}

void do_while_loop(void){
    do{
        printf("Value of a in do while loop: %d\n", a);
        a--;
    }
    while(a>10);
}

void infinity_loop(void){
    for(;;){
        if (a){
            printf("Value of a in for infinite loop: %d\n", a);
            a--;
        }
        else{
            break;
        }
    }
}

/*
Key takeaways:
- `do-while` runs at least once.
- Use `break` to exit infinite loops.

Try it:
- Add a `continue` in the `for_loop`.
- Convert the `while_loop` into a `for` loop.
*/

```

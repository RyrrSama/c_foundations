# 11_switch_case.c

Source: `03_control_flow/11_switch_case.c`

```c
#include<stdio.h>
/*
Switch case:
It is used to compare a variable with a number of literals
and execute the case block if the given case literal is equal.

Break statement needs to be in every block; if not,
the flow of control will continue until a break statement terminates it.

default is optional; it will execute when no condition is matched.

The following rules apply to a switch statement −

The expression used in a switch statement must have an integral or enumerated type.

You can have any number of case statements within a switch.
Each case is followed by the value to be compared to and a colon.

The constant-expression for a case must be the same data type as the variable in the switch,
and it must be a constant or a literal.

When the variable being switched on is equal to a case,
the statements following that case will execute until a break statement is reached.

When a break statement is reached, the switch terminates, and the flow of control
jumps to the next line following the switch statement.

Not every case needs to contain a break. If no break appears, the flow of control
will fall through to subsequent cases until a break is reached.

A switch statement can have an optional default case, which must appear at the end of the switch.
The default case can be used for performing a task when none of the cases is true. No break is needed in the default case.

syntax:
switch(variable){
    case constant:
        true block;
        break;
    case constant:
        true block;
        break;
    default:
        true block;
        // no need for break in default
}
*/
int main(){
    int total = 650;
    switch(total){
        case (500):
            puts("You have got mark greater than 500");
            break;
        case (600):
            puts("You have got mark less than 600");
            break;
        default:
            puts("Value not found");
    }
}

/*
Key takeaways:
- `switch` works with integral types.
- `break` prevents fall-through.

Try it:
- Add a case for 650 and print a custom message.
- Remove a `break` and observe fall-through.
*/

```

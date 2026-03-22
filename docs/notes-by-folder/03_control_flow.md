# Control Flow

Folder: `03_control_flow`

## 10_conditionals.c
Source: [10_conditionals.c](../code/03_control_flow/10_conditionals.c.md)

- C programming language assumes any non-zero and non-null values as true,
- and if it is either zero or null, then it is assumed as false value.
- Learning notes: - Use `==` for comparison, `=` for assignment. - `if` can be chained with `else if` for multiple checks.
- Key takeaways: - Non-zero is treated as true in C. - `else if` chains multiple checks. Try it: - Add a check for divisibility by 3. - Turn the logic into a reusable function.

## 11_switch_case.c
Source: [11_switch_case.c](../code/03_control_flow/11_switch_case.c.md)

- Switch case: It is used to compare a variable with a number of literals and execute the case block if the given case literal is equal. Break statement needs to be in every block; if not, the flow of control will continue until a break statement terminates it. default is optional; it will execute when no condition is matched. The following rules apply to a switch statement − The expression used in a switch statement must have an integral or enumerated type. You can have any number of case statements within a switch. Each case is followed by the value to be compared to and a colon. The constant-expression for a case must be the same data type as the variable in the switch, and it must be a constant or a literal. When the variable being switched on is equal to a case, the statements following that case will execute until a break statement is reached. When a break statement is reached, the switch terminates, and the flow of control jumps to the next line following the switch statement. Not every case needs to contain a break. If no break appears, the flow of control will fall through to subsequent cases until a break is reached. A switch statement can have an optional default case, which must appear at the end of the switch. The default case can be used for performing a task when none of the cases is true. No break is needed in the default case. syntax: switch(variable){ case constant: true block; break; case constant: true block; break; default: true block; // no need for break in default }
- Key takeaways: - `switch` works with integral types. - `break` prevents fall-through. Try it: - Add a case for 650 and print a custom message. - Remove a `break` and observe fall-through.

## 12_loops.c
Source: [12_loops.c](../code/03_control_flow/12_loops.c.md)

- Do-while loop runs at least once in our code. syntax: do{} while(condition);
- Learning notes: - `while` checks before the loop body; `do-while` checks after. - `for` is often used when you know the iteration count. - Use `break` to exit a loop and `continue` to skip an iteration.
- Key takeaways: - `do-while` runs at least once. - Use `break` to exit infinite loops. Try it: - Add a `continue` in the `for_loop`. - Convert the `while_loop` into a `for` loop.

## 13_control_statement_goto.c
Source: [13_control_statement_goto.c](../code/03_control_flow/13_control_statement_goto.c.md)

- Learning notes: - `goto` is rarely used; prefer structured loops and functions. - Labels have function scope; they can only be used within the same function.
- local variable definition
- do loop execution
- skip the iteration
- Key takeaways: - `goto` jumps to a label within the same function. - Prefer structured loops for readability. Try it: - Rewrite `print_module_5` without `goto`. - Add a label to skip a loop iteration.


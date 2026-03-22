# 01_hello_world.c

Source: `01_basics/01_hello_world.c`

```c
// Built-in header that declares printf.
// stdio -> Standard Input/Output
// Preprocessing directive:
    // #include is the preprocessing directive
    // which runs before compilation starts.
    // This will include the source code of the header file.
#include<stdio.h>

/*
Learning notes:
- Headers are pasted by the preprocessor before compilation.
- `main` is the program entry point; returning 0 means success.
- `\n` moves the cursor to a new line; useful to flush output on some consoles.
*/

// This is the main function.
// main() is the entry point for all programs.
// Every program should have a main function declaration.
// int is the return type of main, which indicates success/failure.
// void parameter means no parameters for the function.
int main(void){

    // printf is declared in stdio.h.
    // parameter should be char * type.
    // printf prints a string in the console.
    // \n is the escape character used for newline.
    printf("Hello World\n"); // `printf` returns the number of characters printed.

    // Return exit code of the program.
    // Zero indicates success; non-zero indicates failure.
    return 0;

}

/*
Key takeaways:
- `#include` pulls in declarations before compilation.
- `main` returns 0 on success.

Try it:
- Change the message and add another `printf`.
- Return a non-zero code and observe the exit status.
*/

```

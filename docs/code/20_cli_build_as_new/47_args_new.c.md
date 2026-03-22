# 47_args_new.c

Source: `20_cli_build_as_new/47_args_new.c`

```c
#include<stdio.h>

/*
Command-line arguments:
- argc is the count, argv is the array of strings.
*/

int main(int argc, char *argv[]){
    printf("argc=%d\n", argc);
    for (int i = 0; i < argc; i++){
        printf("argv[%d]=%s\n", i, argv[i]);
    }
    return 0;
}

/*
Key takeaways:
- argv[0] is the program name.
- Validate argc before using argv values.

Try it:
- Run with extra arguments.
- Parse a number from argv[1].
*/

```

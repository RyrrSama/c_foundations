# 02_io_basics.c

Source: `01_basics/02_io_basics.c`

```c
#include<stdio.h>

/*
Learning notes:
- `scanf` stops reading a %s token at whitespace; for full lines use `fgets`.
- Avoid `gets` (removed from C11) because it can overflow the buffer.
- Prefer checking return values of input functions in real programs.
*/

int main(){

    // puts("Enter the char : ");
    //int ascii_code = getchar();
    // puts("Character entered was : ");
    // putchar(ascii_code);
    // puts("");

    char name[25]; // Buffer can hold up to 24 chars + '\0'.
    //gets(name);
    scanf("%24s", name); // Limit input to avoid overflow; `%s` adds '\0'.
    puts("The entered username is : ");
    puts(name);

}

/*
Key takeaways:
- `scanf("%s")` reads a word; use width to avoid overflow.
- `puts` prints a string and adds a newline.

Try it:
- Replace `scanf` with `fgets` to read full lines.
- Print the length of the input string.
*/

```

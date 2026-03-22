# 38_safe_strings_new.c

Source: `13_strings_as_new/38_safe_strings_new.c`

```c
#include<stdio.h>
#include<string.h>

/*
Safer string handling:
- Use snprintf to avoid overflow.
- Track buffer sizes carefully.
*/

int main(void){
    char name[16] = "Ramkumar";
    char out[32];

    snprintf(out, sizeof(out), "Hello, %s!", name);
    puts(out);

    return 0;
}

/*
Key takeaways:
- snprintf always null-terminates if size > 0.
- Avoid strcpy/strcat without size checks.

Try it:
- Increase the name length and observe truncation.
- Append a number using snprintf.
*/

```

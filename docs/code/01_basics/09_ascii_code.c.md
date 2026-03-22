# 09_ascii_code.c

Source: `01_basics/09_ascii_code.c`

```c
/* The <stdio.h> header provides generic file operation support and supplies functions
with narrow character input/output capabilities. */
#include<stdio.h>
/*
Learning notes:
- ASCII printable characters are 32..126; 127 is DEL.
- `putchar` writes a single character; it returns the character written.
*/
// main() where function execution
int main(void){
    // outputs char strings to output stream without '\n' at the end by default
    printf("hello world:");
    // puts() used to put char string in output stream with '\n' at the end of the string
    puts("Printable cChar:");
    // pre increment ++Variable: increment happens same line.
    // post increment Variable++: increment happens from next line.
    // All printable char starts from 32 to 127 ASCII code.
    for(int chr =32; chr<127; ++chr){
        // putchar() is used to convert ASCII char to output stream before displaying
        putchar(chr);
        // Here we used ternary operator (condition) ? True block : False block
        putchar(chr % 16 == 15 ? '\n' : ' ');

    }
}

/*
Key takeaways:
- ASCII printable range is 32..126.
- `putchar` prints one character at a time.

Try it:
- Print only letters using a condition.
- Change the formatting to 8 columns per line.
*/

```

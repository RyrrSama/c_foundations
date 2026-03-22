# 36_formatted_io_new.c

Source: `11_io_files_as_new/36_formatted_io_new.c`

```c
#include<stdio.h>

/*
Formatted I/O:
- Use snprintf to format into a buffer safely.
- Use sscanf to parse values from a string.
*/

int main(void){
    char buffer[64];
    int age = 24;
    snprintf(buffer, sizeof(buffer), "Age=%d", age);
    printf("Formatted: %s\n", buffer);

    int parsed = 0;
    if (sscanf(buffer, "Age=%d", &parsed) == 1){
        printf("Parsed: %d\n", parsed);
    }

    return 0;
}

/*
Key takeaways:
- snprintf prevents buffer overflows.
- sscanf reads from strings instead of stdin.

Try it:
- Add a float and parse it with sscanf.
- Change the format string and re-test.
*/

```

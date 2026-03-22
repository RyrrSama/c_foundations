# 41_enum_bool_size_t_new.c

Source: `15_type_system_as_new/41_enum_bool_size_t_new.c`

```c
#include<stdio.h>
#include<stdbool.h>
#include<stddef.h>

/*
Type system additions:
- enum defines named integer constants.
- bool comes from stdbool.h (C99).
- size_t is an unsigned size type.
*/

typedef enum {
    COLOR_RED = 1,
    COLOR_GREEN = 2,
    COLOR_BLUE = 3
} Color;

int main(void){
    Color c = COLOR_GREEN;
    bool ok = true;
    size_t size = sizeof(int);

    printf("Color=%d, ok=%d, size=%zu\n", c, ok, size);
    return 0;
}

/*
Key takeaways:
- enum improves readability for constant values.
- size_t is used for sizes and array indices.

Try it:
- Add a new enum value and print it.
- Replace bool with _Bool and compare.
*/

```

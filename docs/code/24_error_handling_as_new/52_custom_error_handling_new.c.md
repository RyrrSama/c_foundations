# 52_custom_error_handling_new.c

Source: `24_error_handling_as_new/52_custom_error_handling_new.c`

```c
#include<stdio.h>

/*
Custom error handling pattern:
- Use error codes and a single cleanup path.
- Return non-zero on failure.
*/

typedef enum {
    ERR_OK = 0,
    ERR_OPEN = 1,
    ERR_PARSE = 2
} ErrorCode;

static ErrorCode process_file(const char *path){
    FILE *fp = fopen(path, "r");
    if (!fp){
        return ERR_OPEN;
    }

    int value = 0;
    if (fscanf(fp, "%d", &value) != 1){
        fclose(fp);
        return ERR_PARSE;
    }

    fclose(fp);
    printf("Read value: %d\n", value);
    return ERR_OK;
}

int main(void){
    ErrorCode err = process_file("data.txt");
    if (err != ERR_OK){
        printf("Error code: %d\n", err);
        return 1;
    }
    return 0;
}

/*
Key takeaways:
- C uses explicit error codes, not exceptions.
- Keep cleanup in one place when possible.

Try it:
- Add a cleanup label and use goto for cleanup.
- Extend ErrorCode with a new error.
*/

```

# 49_errno_new.c

Source: `21_errors_as_new/49_errno_new.c`

```c
#include<stdio.h>
#include<errno.h>
#include<string.h>

/*
Error handling:
- errno is set by failing library calls.
- perror and strerror help describe errors.
*/

int main(void){
    FILE *fp = fopen("missing_file.txt", "r");
    if (!fp){
        perror("fopen failed");
        printf("errno=%d (%s)\n", errno, strerror(errno));
        return 1;
    }

    fclose(fp);
    return 0;
}

/*
Key takeaways:
- Check return values and handle errors.
- errno is only valid right after a failure.

Try it:
- Create the file and run again.
- Open a directory path and see the error.
*/

```

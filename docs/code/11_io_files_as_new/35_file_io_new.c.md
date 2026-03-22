# 35_file_io_new.c

Source: `11_io_files_as_new/35_file_io_new.c`

```c
#include<stdio.h>

/*
File I/O basics:
- Use fopen to open a file, and fclose to close it.
- Always check if the file pointer is NULL.
*/

int main(void){
    const char *path = "sample.txt";
    FILE *fp = fopen(path, "w");
    if (!fp){
        puts("Failed to open file for writing.");
        return 1;
    }

    fprintf(fp, "Hello file I/O!\n");
    fclose(fp);

    fp = fopen(path, "r");
    if (!fp){
        puts("Failed to open file for reading.");
        return 1;
    }

    char line[64];
    if (fgets(line, sizeof(line), fp)){
        printf("Read: %s", line);
    }
    fclose(fp);

    return 0;
}

/*
Key takeaways:
- Use "w" to write and "r" to read.
- Use fgets for safe line reading.

Try it:
- Append another line using "a" mode.
- Read multiple lines in a loop.
*/

```

# Io Files

Folder: `11_io_files_as_new`

## 35_file_io_new.c
Source: [35_file_io_new.c](../code/11_io_files_as_new/35_file_io_new.c.md)

- File I/O basics: - Use fopen to open a file, and fclose to close it. - Always check if the file pointer is NULL.
- Key takeaways: - Use "w" to write and "r" to read. - Use fgets for safe line reading. Try it: - Append another line using "a" mode. - Read multiple lines in a loop.

## 36_formatted_io_new.c
Source: [36_formatted_io_new.c](../code/11_io_files_as_new/36_formatted_io_new.c.md)

- Formatted I/O: - Use snprintf to format into a buffer safely. - Use sscanf to parse values from a string.
- Key takeaways: - snprintf prevents buffer overflows. - sscanf reads from strings instead of stdin. Try it: - Add a float and parse it with sscanf. - Change the format string and re-test.


# Cli Build

Folder: `20_cli_build_as_new`

## 47_args_new.c
Source: [47_args_new.c](../code/20_cli_build_as_new/47_args_new.c.md)

- Command-line arguments: - argc is the count, argv is the array of strings.
- Key takeaways: - argv[0] is the program name. - Validate argc before using argv values. Try it: - Run with extra arguments. - Parse a number from argv[1].

## 48_build_headers_new.c
Source: [48_build_headers_new.c](../code/20_cli_build_as_new/48_build_headers_new.c.md)

- Build and headers (notes): - Use .h files for declarations, .c for definitions. - Include guards prevent multiple inclusion. Example guard pattern: #ifndef MY_HEADER_H #define MY_HEADER_H // declarations #endif
- Key takeaways: - Separate compilation enables faster builds. - Link all .o files into one executable. Try it: - Move add into a separate file and link both. - Create a header with the add declaration.


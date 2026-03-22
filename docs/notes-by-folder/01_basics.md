# Basics

Folder: `01_basics`

## 01_hello_world.c
Source: [01_hello_world.c](../code/01_basics/01_hello_world.c.md)

- Built-in header that declares printf.
- stdio -> Standard Input/Output
- Preprocessing directive:
- #include is the preprocessing directive
- which runs before compilation starts.
- This will include the source code of the header file.
- Learning notes: - Headers are pasted by the preprocessor before compilation. - `main` is the program entry point; returning 0 means success. - `\n` moves the cursor to a new line; useful to flush output on some consoles.
- This is the main function.
- main() is the entry point for all programs.
- Every program should have a main function declaration.
- int is the return type of main, which indicates success/failure.
- void parameter means no parameters for the function.
- printf is declared in stdio.h.
- parameter should be char * type.
- printf prints a string in the console.
- \n is the escape character used for newline.
- Return exit code of the program.
- Zero indicates success; non-zero indicates failure.
- Key takeaways: - `#include` pulls in declarations before compilation. - `main` returns 0 on success. Try it: - Change the message and add another `printf`. - Return a non-zero code and observe the exit status.

## 02_io_basics.c
Source: [02_io_basics.c](../code/01_basics/02_io_basics.c.md)

- Learning notes: - `scanf` stops reading a %s token at whitespace; for full lines use `fgets`. - Avoid `gets` (removed from C11) because it can overflow the buffer. - Prefer checking return values of input functions in real programs.
- puts("Enter the char : ");
- int ascii_code = getchar();
- puts("Character entered was : ");
- putchar(ascii_code);
- puts("");
- gets(name);
- Key takeaways: - `scanf("%s")` reads a word; use width to avoid overflow. - `puts` prints a string and adds a newline. Try it: - Replace `scanf` with `fgets` to read full lines. - Print the length of the input string.

## 09_ascii_code.c
Source: [09_ascii_code.c](../code/01_basics/09_ascii_code.c.md)

- The <stdio.h> header provides generic file operation support and supplies functions with narrow character input/output capabilities.
- Learning notes: - ASCII printable characters are 32..126; 127 is DEL. - `putchar` writes a single character; it returns the character written.
- main() where function execution
- outputs char strings to output stream without '\n' at the end by default
- puts() used to put char string in output stream with '\n' at the end of the string
- pre increment ++Variable: increment happens same line.
- post increment Variable++: increment happens from next line.
- All printable char starts from 32 to 127 ASCII code.
- putchar() is used to convert ASCII char to output stream before displaying
- Here we used ternary operator (condition) ? True block : False block
- Key takeaways: - ASCII printable range is 32..126. - `putchar` prints one character at a time. Try it: - Print only letters using a condition. - Change the formatting to 8 columns per line.


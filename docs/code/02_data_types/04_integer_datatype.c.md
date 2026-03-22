# 04_integer_datatype.c

Source: `02_data_types/04_integer_datatype.c`

```c
#include<stdio.h>
// Built-in library used to hold compiler range macros.
#include<limits.h>

/*
Learning notes:
- Signed vs unsigned affects range and overflow behavior.
- Use format specifiers that match the type (e.g., %u for unsigned int).
- `sizeof` returns `size_t` (an unsigned type).
*/

int main(){
    // int is an integer data type.
    // int can hold positive as well negative values.
    // It is called signed int which is `int`.
    int number = 24 ;
    // INT_MIN used to tell compiler int data type min range supported.
    // INT_MAX used to tell compiler int data type max range supported.
    printf("Integer Minimum Value : %d\n", INT_MIN);
    printf("Integer Maximum Value : %d\n", INT_MAX);
    // unsigned int is used to store only positive values.
    // uint is not standard so use unsigned int always.
    // The minimum is zero.
    // It can never underflow below 0; it wraps around.
    // So adding UINT_MAX + 1 results in 0.
    unsigned int age = 25; // age can never be less than zero so using unsigned int
    printf("Unsigned integer Minimum Value : %u\n", 0u);
    printf("Unsigned integer Maximum Value : %u\n", UINT_MAX);
    // char is used to store number as well single char between 0 to 255.
    // signed char can store from -128 to 127.
    // unsigned char can store from 0 to 255.
    // char takes 1 byte to store.

    unsigned char car_speed = 254;
    printf("%u",car_speed); // `unsigned char` is promoted to int in printf.

    // short is used for smaller values than int.
    // It takes 2 bytes to store a short value.
    // Values range from -32,768 to 32,767 (typical).
    unsigned short km_travalled = 30000;
    printf("%u\n", km_travalled);

    // long is for larger values.
    // Used for calculation mostly.
    // It takes 8 or 4 bytes depending on the system.
    unsigned long distance_from_sun = 3450000000;

    // sizeof() returns the memory a system takes to store an object.
    // It returns value in bytes.
    // It is useful to locate next item in array by using array type.
    // And also useful to point next pointer for same datatype.
    printf("%zu", sizeof(int));// returns 4.

    // Notes on puts() and printf().
    // puts() prints only strings (const char * supported).
    // printf() is used to display formatted output (pattern, values).
    // puts() adds a newline automatically but printf() does not.


}

/*
Key takeaways:
- Signed vs unsigned changes range and overflow behavior.
- Use the correct `printf` format specifier for each type.

Try it:
- Print `sizeof(long)` and compare on your system.
- Add two `unsigned int` values near `UINT_MAX`.
*/

```

# 32_struct_bitwise.c

Source: `09_structures_unions/32_struct_bitwise.c`

```c
#include<stdio.h>
/* Bit-wise:
* It is a concept of using memory in an optimized way.
* It is only used for struct and can be used for union as well, but anyway
    union uses larger memory of the member inside it, so it is only useful
    for struct.
* We should use bit-wise only when we know how much or limit our member
    in struct is going to take at max.
* So we can define the limit for our member in bit format like (1,2,3,4,etc.).
* 1 = (0,1), 2= (00,01,10,11), 3 = (000,001,010,011,100,101,110,111)
    so in above example 1 can store 1 or 0, 2 can store (0 to 3)
    3 can store up to 7, so we can define the range in bit format.
* If the value lies outside of the range then the data is truncated to its max limit.
* The sizes are allocated in 4 byte units.
* It works only on int data type or supported data type by bits.
syntax:
struct {
    unsigned int age :4; -> Here age can hold up to 4 bit data for 0 to 15
    member : bit_limit
}
*/

/*
Learning notes:
- Bit-fields pack multiple values into a single storage unit.
- Signedness and layout can be compiler-specific.
- Use bit-fields for size optimization, not for portability.
*/
struct
{
    int book_id:4;
    int row_index:3;
    int ref_id:4;

} book_record;

int main(){
    printf("Size of book_record : %d\n", sizeof(book_record));
}

/*
Key takeaways:
- Bit-fields pack values into fewer bits.
- Layout can vary by compiler.

Try it:
- Assign values to each field and print them.
- Increase a field size and recheck `sizeof`.
*/

```

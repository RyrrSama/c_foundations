# 44_padding_alignment_new.c

Source: `17_structs_unions_as_new/44_padding_alignment_new.c`

```c
#include<stdio.h>
#include<stddef.h>

/*
Padding and alignment:
- Structs may include padding for alignment.
- Use offsetof to inspect member offsets.
*/

typedef struct {
    char a;
    int b;
    char c;
} Sample;

int main(void){
    printf("sizeof(Sample)=%zu\n", sizeof(Sample));
    printf("offset a=%zu\n", offsetof(Sample, a));
    printf("offset b=%zu\n", offsetof(Sample, b));
    printf("offset c=%zu\n", offsetof(Sample, c));
    return 0;
}

/*
Key takeaways:
- Alignment can increase struct size.
- offsetof helps with low-level layout checks.

Try it:
- Reorder fields and compare sizeof.
- Add a short and check alignment.
*/

```

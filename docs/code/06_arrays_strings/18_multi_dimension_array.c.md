# 18_multi_dimension_array.c

Source: `06_arrays_strings/18_multi_dimension_array.c`

```c
#include<stdio.h>

/*
Learning notes:
- Multidimensional arrays are stored in row-major order in C.
- Each inner pair `{}` initializes a row (or sub-array).
*/

int main() {

	int c[2][2][2] = { {{1,2}, {2,3} }, {{2,3}, {1,2}} };
	c[0][1];
	return 0;
}

/*
Key takeaways:
- Multidimensional arrays are contiguous in row-major order.
- Inner braces initialize sub-arrays.

Try it:
- Print all elements with nested loops.
- Change dimensions to [3][2][2] and reinitialize.
*/

```

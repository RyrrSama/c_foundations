# 05_floating_point_datatype.c

Source: `02_data_types/05_floating_point_datatype.c`

```c
#include<stdio.h>
// float.h has macros defined in it for limits for float data types.
// like (FLT_Max,FLT_MIN, e.t.c)
#include<float.h>

/*
Learning notes:
- `float` is single precision; `double` is double precision.
- Use %f (float/double) and %Lf (long double) in printf.
- Floating point has rounding error; avoid exact equality checks.
*/

int main(){
    // Floating data do not have signed and unsigned.
    // They do not work combined with signed and unsigned keyword.
    // float data type used to store float decimal values.
    // It takes 4 bytes to store a floating value in our computer.
    // It can store about 6 decimal places.
    float user_height = 5.5f; // `f` suffix keeps it as float literal.

    // It takes 8 bytes to store a double value in our computer.
    // It can store 15 decimal points.
    double distance_travelled_light = 572348.34234234;

    // long double can store up to 19 decimals.
    // It takes 10 bytes to store a long double value.
    long double size_of_neluba = 6234234234545.345352342342342L;
}

/*
Key takeaways:
- `float` has less precision than `double`.
- Floating point comparisons should allow tolerance.

Try it:
- Print the same value with `%f` and `%.10f`.
- Compare `0.1 + 0.2` to `0.3` and observe.
*/

```

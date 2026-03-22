# 05_floating_point_datatype.c

Source: [05_floating_point_datatype.c](../code/02_data_types/05_floating_point_datatype.c.md)

## Comments

```text
float.h has macros defined in it for limits for float data types.
```

```text
like (FLT_Max,FLT_MIN, e.t.c)
```

```text
Learning notes:
- `float` is single precision; `double` is double precision.
- Use %f (float/double) and %Lf (long double) in printf.
- Floating point has rounding error; avoid exact equality checks.
```

```text
Floating data do not have signed and unsigned.
```

```text
They do not work combined with signed and unsigned keyword.
```

```text
float data type used to store float decimal values.
```

```text
It takes 4 bytes to store a floating value in our computer.
```

```text
It can store about 6 decimal places.
```

```text
It takes 8 bytes to store a double value in our computer.
```

```text
It can store 15 decimal points.
```

```text
long double can store up to 19 decimals.
```

```text
It takes 10 bytes to store a long double value.
```

```text
Key takeaways:
- `float` has less precision than `double`.
- Floating point comparisons should allow tolerance.

Try it:
- Print the same value with `%f` and `%.10f`.
- Compare `0.1 + 0.2` to `0.3` and observe.
```


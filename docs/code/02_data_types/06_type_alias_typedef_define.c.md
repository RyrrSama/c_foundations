# 06_type_alias_typedef_define.c

Source: `02_data_types/06_type_alias_typedef_define.c`

```c
#include<stdio.h>
/*
typedef:
* The C programming language provides a keyword called typedef,
which you can use to give a type a new name.

*By convention, uppercase letters are used for these definitions to remind
the user that the type name is really a symbolic abbreviation,
but you can use lowercase.

*You can use typedef to give a name to your user defined data types as well.

#define:
* #define is a C directive which is also used to define aliases for various data values.

* typedef is limited to giving symbolic names to types only
whereas #define can be used to define alias for values,
you can define 1 as ONE etc.

NOTE:
* typedef interpretation is performed by the compiler.
* whereas #define statements are processed by the preprocessor.
* typedef can be used only to set alias name for datatype.
* #define can be used only to set alias name for datatype value.
*/

#define MAX_LIMIT 2000

typedef unsigned int POSTIVE_INT;

/*
Learning notes:
- `typedef` creates a type alias; it does not create a new type.
- `#define` is a preprocessor substitution, no type checking.
*/

int main(){

    POSTIVE_INT age = 25;
    POSTIVE_INT distance = 35;
    return 0;

}

/*
Key takeaways:
- `typedef` creates a type alias with compiler awareness.
- `#define` is a text substitution with no type checking.

Try it:
- Add a typedef for a struct and use it.
- Replace a constant macro with a `const` variable.
*/

```

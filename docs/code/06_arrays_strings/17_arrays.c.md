# 17_arrays.c

Source: `06_arrays_strings/17_arrays.c`

```c
#include<stdio.h>

/*
Learning notes:
- Arrays decay to pointers when passed to functions.
- Use `sizeof(array) / sizeof(array[0])` for array length in the same scope.
- Pointer arithmetic is scaled by element size.
*/

int get_total_memory(int array[],int size);
void print_2by2_matrix();
// Here function return type is an int pointer.
// C does not return a full array as function return type.
// So we can only return pointer to the array by array name.
/* Note :
    C does not advocate returning the address of a local variable to outside
    of the function, so you would have to define the local variable as static variable.
    */

int *get_tables(int multipler);
// function pointer variable
int* (*funtion_ptr)(int) = get_tables;
// int find_average(int *array);
// int find_average(int array[size]);
// int find_average(int array[]);
// all three ways are correct

int find_average(int array[], int size);

int main(void){

    //double balance[10];
    double reading[] = {0.0,11.2,34.4,56.0};
    //printf("%f", reading[3]);
    //print_2by2_matrix();
    //int mark_list[] = {1,2,3,4,5,6};
    // find_average(mark_list, 6);
    // Here return is not a full array so we are creating pointer
    // We should not create an array variable to store an array function return type
    //int *multiper_table = get_tables(4);
    //for (int index=0; index<10;index++){
    //    printf("%d\n", multiper_table[index]);
    //}
    double *p;
    // Assigning the array address to double pointer.
    p=reading;
    puts("Array values are listed below :");
    int length = (int)(sizeof(reading) / sizeof(reading[0]));
    for (int index=0; index < length;index++){
        printf("Address of %d element = %p and value stored in %f\n",index, (void*)(p+index), *(p+index) );
    }

}

void print_2by2_matrix(){
    int a[2][2];
    for (int row=0; row<2;row++){
        for(int column=0; column<2;column++){
            a[row][column] = row+column;
            printf("The Row of %d and column of %d is : %d\n",row, column, a[row][column]);
        }
    }
}

int get_total_memory(int array[],int size)
{
    // We cannot use sizeof for array like other data types.
    // The array variable returns first address of the starting element
    // of the array.
    // So it will return the size of the first element in the list.
    // So we need to give the size of list in order to check
    // The total array size.

    // Formula to calculate total memory to store the array:
    //
    //      sizeof(datatype) * length_of_array

    // printf("Size of given array : %d",sizeof(array));
    return sizeof(int)*size;
}

int find_average(int array[], int size){
    int sum = 0;
    for (int index=0; index<size; index++){
        sum+=array[index];
    }
    return (sum/size);
}

int *get_tables(int multipler){
    // Static variable to return memory data outside function.
    // Local memory will be destroyed once it goes out of scope.
    static int multipler_array[10];
    for(int index=0; index<10; index++){
        multipler_array[index] = index * multipler;
    }
    return multipler_array;
}

/*
Key takeaways:
- Arrays decay to pointers when passed to functions.
- Use `sizeof` only in the same scope as the array definition.

Try it:
- Print the average using `find_average`.
- Return a static array of 5 squares.
*/

```

#include "stack.h"

// create a new empty stack
struct double_stack * double_stack_new(int max_size) {
  struct double_stack * result;

  // allocate space for the stack header
  result = malloc(sizeof(struct double_stack));
  result->max_size = max_size;
  result->top = 0;
  // allocate space for the data stored in the stack
  result->items = malloc(sizeof(double)*max_size);
  // return a pointer to the newly-allocated stack
  return result;
}

// push a value onto the stack
void double_stack_push(struct double_stack * this, double value) {
  // int max_size;
  // if(top < max_size) {
  //   top++;
    this->items[this -> top] = value;
    this -> top++;
 // }
}

// pop a value from the stack
double double_stack_pop(struct double_stack * this) {
 // int popped_Value = 0;
 // int top;
  // int max_size;
  // if(top > 0) {
    this -> top--;
    return this->items[this -> top];
  // }
  // else {
  //   return -1;
  // }
  }

double double_stack_top(struct double_stack * this) {
  return this -> items[this -> top - 1];
}


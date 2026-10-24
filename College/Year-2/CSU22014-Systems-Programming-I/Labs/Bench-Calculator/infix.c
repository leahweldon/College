#include "infix.h"
#include <math.h>

int order_of_operation(char operator)
{
  int order = 0;
  if (operator == '^')
      order = 5;
  else if (operator == 'X' || operator == '/')
      order = 4;
  else if (operator == '+' || operator == '-')
      order = 3;

  return order;
}

//evaluate expression stored as an array of string tokens
double evaluate_infix_expression(char ** args, int nargs) {
  // we will use key values for the operators and brackets
  // the stop value on the stack will be 0
  // + will be 1
  // - will be 2
  // X will be 3
  // / will be 4
  // ^ will be 5
  // ( will be 6
  // ) will be 7
struct double_stack * myStack = double_stack_new(nargs);
double_stack_push(myStack, 0);
int counter;
int result_index = 0;
char ** result = malloc(sizeof(char*) * nargs);


for (counter = 0; counter < nargs; counter++){
if(!(*args[counter] == '+' || *args[counter] == '-' || *args[counter] == 'X' || *args[counter] == '/' || *args[counter] == '^'
|| *args[counter] == '(' || *args[counter] == ')') || (*args[counter] == '-' && strlen(args[counter]) >= 2)){
  result[result_index] = args[counter];
  result_index++;
}
else if(*args[counter] == '(' ){
 double_stack_push(myStack, 6);
}
else if(*args[counter] == '+' || *args[counter] == '-' || *args[counter] == 'X' || *args[counter] == '/' || *args[counter] == '^'){
  int key = (int) double_stack_top(myStack);
  char *sign;
  if (key == 1)
     sign = "+";
  else if (key == 2)
     sign = "-";
  else if (key == 3)
     sign = "X";
  else if (key == 4)
     sign = "/";
  else if (key == 5)
     sign = "^";
  else if (key == 6)
     sign = "(";
  else if (key == 7)
     sign = ")";
     
  while((0 < key && key < 6) && order_of_operation(*sign) >= order_of_operation(*args[counter]) ){
   if (key == 1)
      result[result_index] = "+";
   else if (key == 2)
      result[result_index] = "-";
   else if (key == 3)
      result[result_index] = "X";
   else if (key == 4)
      result[result_index] = "/";
   else if (key == 5)
      result[result_index] = "^";
   result_index++;
   double_stack_pop(myStack);
   key = (int) double_stack_top(myStack);
  }
  if (*args[counter] == '+')
     double_stack_push(myStack, 1);
  else if (*args[counter] == '-')
     double_stack_push(myStack, 2);
  else if (*args[counter] == 'X')
     double_stack_push(myStack, 3);
  else if (*args[counter] == '/')
     double_stack_push(myStack, 4);
  else if (*args[counter] == '^')
     double_stack_push(myStack, 5);
}
else if(*args[counter] == ')' ){
  int key = (int) double_stack_top(myStack);
   while(key != 6){
   if (key == 1)
      result[result_index] = "+";
   else if (key == 2)
      result[result_index] = "-";
   else if (key == 3)
      result[result_index] = "X";
   else if (key == 4)
      result[result_index] = "/";
   else if (key == 5)
      result[result_index] = "^";
   result_index++;
      double_stack_pop(myStack);
   key = (int) double_stack_top(myStack);
  }
  double_stack_pop(myStack);
}
}
int final_key = (int) double_stack_top(myStack);
while(final_key != 0){
   if (final_key == 1)
      result[result_index] = "+";
   else if (final_key == 2)
      result[result_index] = "-";
   else if (final_key == 3)
      result[result_index] = "X";
   else if (final_key == 4)
      result[result_index] = "/";
   else if (final_key == 5)
      result[result_index] = "^";
   result_index++;
   double_stack_pop(myStack);
   final_key = (int) double_stack_top(myStack);
  }
  double_stack_pop(myStack);
  double final_result = evaluate_postfix_expression(result, result_index);
  return final_result;
}


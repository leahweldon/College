#include "postfix.h"
//#include <math.h>

// evaluate expression stored as an array of string tokens
double evaluate_postfix_expression(char ** args, int nargs) {
  // Write your code here
struct double_stack * myStack = double_stack_new(nargs);
  double pop_one;
  double pop_two;
  int counter;
  double result;

  for (counter = 0; counter < nargs; counter++) {
    if (*args[counter] == '+' || *args[counter] == '-' || *args[counter] == 'X' || *args[counter] == '/' || *args[counter] == '^') {
      if (*args[counter] == '-' && strlen(args[counter]) >= 2)
         double_stack_push(myStack, atof(args[counter]));
      else {
      pop_one = double_stack_pop(myStack);
      //printf("%d", pop_one);
      pop_two = double_stack_pop(myStack);
      //printf("%f", pop_two);
      switch(*args[counter])
      {
        case'+':
        result = pop_two + pop_one;
        double_stack_push(myStack, result);
        break;
        case'-':
        result = pop_two - pop_one;
        double_stack_push(myStack, result);
        break;
        case'X':
        result = pop_two * pop_one;
        double_stack_push(myStack, result);
        break;
        case'/':
        result = pop_two / pop_one;
        double_stack_push(myStack, result);
        break;
        case'^':
        result = pow(pop_two, pop_one);
        double_stack_push(myStack, result);
        break;
        default:
        break;
      }
      }
    }else{
        double_stack_push(myStack, atof(args[counter]));
      }
  }
      return (double_stack_pop(myStack));
      //double_stack_push(myStack, atof(args[counter]));
}
  //   else {
  //     //  if (strlen(args[counter]) > 1 && *args[counter] == '-') {
  //     //      double_stack_push(myStack, atof(args[counter]));
  //     //  }
  //     pop_one = double_stack_pop(myStack);
  //     printf("%f", pop_one);
  //     pop_two = double_stack_pop(myStack);
  //     printf("%f", pop_two);
  //     //result = 0.0;

  //     // switch(atoi(args[counter]))
  //     // {
  //     //   case'+':
  //     //   result = pop_two + pop_one;
  //     //   break;
  //     //   case'-':
  //     //   result = pop_two - pop_one;
  //     //   break;
  //     //   case'X':
  //     //   result = pop_two * pop_one;
  //     //   break;
  //     //   case'/':
  //     //   result = pop_two / pop_one;
  //     //   break;
  //     //   case'^':
  //     //   result = pow(pop_two, pop_one);
  //     //   break;
  //     //   default:
  //     //   break;
  //     // }

  //     double_stack_push(myStack, result);
  //   }
  //   return (double_stack_pop(myStack));
  // }
//}

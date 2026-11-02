%{
#include <stdio.h>
// Write a flex program even.l which takes a sequence of integers as its input and outputs
// a count of the number of even integers a \n and no other characters. Note put return 0; at 
// end of the main function as codemark regards non zero exit status as an error. 


#include <stdlib.h>
int evens = 0; // Counter for even numbers
%}

%%
[0-9]+ { // Matches a sequence of digits
    int num = atoi(yytext); // Converts matched text to an integer
    if (num % 2 == 0) {
        ++evens; // Increment the counter if the number is even
    }
}
\n { // Matches a newline character
    /* We do nothing here, we don't want to count new lines */
}
. { // Matches any other character
    /* We ignore all other characters */
}
%%

int main() {
    yylex(); // Call the lexer
    printf("%d\n", evens); // Print the count of even numbers followed by a new line
    return 0; // Return 0 to indicate success
}

int yywrap() {
    return 1; // A simple yywrap implementation
}


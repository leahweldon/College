#include <stdio.h>

// Global variables
int function_calls = 0;
int register_overflow = 0;
int register_underflow = 0;
int current_registers = 2;               // We start with 2 registers in use

// Function to check and handle the case of register underflow,
// which occurs if we try to decrement the register count below 2
void checkUnderflow(){
    if (current_registers > 2)          // If we have more than 2 registers in use we decrement
        current_registers--;
    else
        register_underflow++;           //  Record an underflow
}

// Function to check and handle the case of register overflow,
// which occurs if we try to increment the register count above 8.
void checkOverflow(){
    // If we have fewer than 8 registers in use, we can safely increment.
    if (current_registers < 8)        // If we have fewer than 8 registers in use we increment
        current_registers++;
    else
        register_overflow++;          // Record an overflow
}

// Recursive implementation of 3-way Ackermann function
int ack3way(int m, int n, int p)
{
    function_calls++;                 // Increment count of function calls every time ack3way is called

    // Base cases for the Ackermann function
    if (p == 0)
        return m+n;
    if (n == 0 && p == 1)
        return 0;
    if (n == 0 && p == 2)
        return 1;
    if (n == 0)
        return m;
    else {
        checkOverflow();                             // Before recursive call check possible register overflow
        int result = ack3way(m, n-1, p);             // 1st recursive call to ack3way
        checkUnderflow();                            // Check possible register underflow
        checkOverflow();                             // Check for overflow before 2nd recursive call
        int returnValue = ack3way(m, result, p-1);   // 2nd recursive call to ack3way
        checkUnderflow();                            // Check for underflow after 2nd recursive call
        return returnValue;                          // Return  result of 2nd recursive call
    }
}

// Main function to run the ack3way function and print the results and stat
int main() {
    // Input values for Ackermann function
    int m = 1, n = 8, p = 8;

    // Before starting the computation, check for possible overflow
    checkOverflow();
    // Execute the Ackermann function with the given inputs
    int result = ack3way(m, n, p);
    // After computation, check for possible underflow
    checkUnderflow();
    // Print the result of the Ackermann function
    printf("Result: %d\n", result);
    // Print the statistics of function calls, overflows, and underflows
    printf("Function calls: %d\n", function_calls);
    printf("Register overflow occurrences: %d\n", register_overflow);
    printf("Register underflow occurrences: %d\n", register_underflow);

    return 0;
}

#define WOKWI             // Uncomment if running on Wokwi RP2040 emulator.

#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include "pico/stdlib.h"
#include "pico/float.h"     // Required for using single-precision variables.
#include "pico/double.h"    // Required for using double-precision variables.

/**
 * @brief Calculates the value of Pi in single-precision format
 * 
 * This function calculates the value of Pi using the Wallis product formula.
 * The number of iterations is specified by the `count` parameter and is set to 100000.
 * 
 * @param count - The number of iterations to perform
 * @return float - The calculated value of Pi in single-precision format
 */
float wallis_product_algorithm1(int count)
{
    float pi1 = 1.0f; // Initialize the value of Pi to 1.0 in single-precision format
    // Loop through the specified number of iterations
    for (int i = 1; i<= count; i++)
    {
        float number = 4.0 * i * i; // Calculate the value of the number in the formula
        pi1 *= (float)(number)/(number - 1); // Update the value of Pi using the Wallis product formula
    }
    pi1 *= 2.0f; // Multiply Pi by 2.0
    return pi1; // Return the calculated value of pi
}

/**
 * @brief Calculates the value of Pi in double-precision format
 * 
 * This function calculates the value of Pi using the Wallis product formula.
 * The number of iterations is specified by the `count` parameter and is set to 100000.
 * 
 * @param count - The number of iterations to perform
 * @return double - The calculated value of Pi in double-precision format
 */

double wallis_product_algorithm2(int count) 
{
    double pi2= 1.0; // Initialize the value of Pi to 1.0 in double-precision format
    // Loop through the specified number of iterations
    for (int i = 1; i<= count; i++)
    {
        double number = 4.0 * i * i; // Calculate the value of the number in the formula
        pi2 *= (double)(number)/(number - 1); // Update the value of Pi using the Wallis product formula
    }
    pi2 *= 2.0; // Multiply Pi by 2.0
    return pi2; // Return the calculated value of Pi
}

/**
 * @brief Main function
 * 
 * This function initialises the IO and then prints a "Hello World!" message to the console.
 * The calculated values of Pi are then printed to the console along with their approximation error.
 * 
 * @return int Application return code (zero for success)
 */

int main() {

#ifndef WOKWI
    // Initialise the IO as we will be using the UART
    // Only required for hardware and not needed for Wokwi
    stdio_init_all();
#endif

    // Print a console message to inform user what's going on.
    printf("Hello World!\n");

    // Returning zero indicates everything went okay.
    return 0;

int count = 100000; //initalising number of iterations
float pi1 = wallis_product_algorithm1(count); // Calculating the value of Pi in single-precision 
printf("Calculated value of pi(single-precision): %.10f\n",pi1); //Printing single-precision value of pi
//Printing the approximation error of single-precision pi
printf("Approximation error of pi(single-precision):%.10f\n",fabsf(pi1 - 3.14159265359));  

double pi2 = wallis_product_algorithm2(count); // Calculating the value of Pi in double-precision
printf("Calculated value of pi(double-precision): %.10lf\n",pi2); //Printing double-precision value of pi
//Printing the approximation error of double-precision pi
printf("Approximation error of pi(double-precision):%.10lf\n",fabs(pi2 - 3.14159265359));
}

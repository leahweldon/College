#define WOKWI             // Uncomment if running on Wokwi RP2040 emulator.

#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include "pico/stdlib.h"
#include "pico/float.h"                      // Required for using single-precision variables.
#include "pico/double.h"                     // Required for using double-precision variables.
#include "pico/multicore.h"                  // Required for using multiple cores on the RP2040
#include "pico/time.h"                       // Required for time thingies 
#include "hardware/structs/xip_ctrl.h"       // Required for accessing addresses



/**
 * @brief This function acts as the main entry-point for core #1.
 *        A function pointer is passed in via the FIFO with one
 *        incoming int32_t used as a parameter. The function will
 *        provide an int32_t return value by pushing it back on 
 *        the FIFO, which also indicates that the result is ready.
 */
void core1_entry() {
    while (1) {
        // 
        int32_t (*func)() = (int32_t(*)()) multicore_fifo_pop_blocking();
        int32_t p = multicore_fifo_pop_blocking();
        int32_t result = (*func)(p);
        multicore_fifo_push_blocking(result);
    }
}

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

// Function to get the enable status of the XIP cache
bool get_xip_cache_en()
{
    return xip_ctrl_hw->ctrl; // Return pointer to XIP cache
}
// Function to set the enable status of the XIP cache
bool set_xip_cache_en(bool cache_en)
{
    xip_ctrl_hw->ctrl = cache_en; // Set pointer to value passed into function (either true or false)
    return cache_en; // Indicate whether it has been enabled or disabled
}


// Main code entry point for core0.
int main() {
    set_xip_cache_en(1); //enable cache
    absolute_time_t startTime = get_absolute_time();                             // Get the start time of the program
    const int ITER_MAX = 100000;                                                 // Define maximum number of iterations
    stdio_init_all();                                                            // Initialize standard input/output
    multicore_launch_core1(core1_entry);                                         // Launch function core1_entry() on the second core

    // Code for sequential
    absolute_time_t floatStartTime = get_absolute_time();                        // Get absolute start time of the single-precision approximation function
    wallis_product_algorithm1(ITER_MAX);                                         // Calculate the value of pi using the Wallis product algorithm with single-precision
    absolute_time_t floatEndTime = get_absolute_time();                          // Get absolute end time of the single-precision approximation function
    absolute_time_t doubleStartTime = get_absolute_time();                       // Get absolute start time of the double-precision approximation function
    wallis_product_algorithm2(ITER_MAX);                                         // Calculate the value of pi using the Wallis product algorithm with double-precision
    absolute_time_t doubleEndTime1 = get_absolute_time();                        // Get absolute end time of the double-precision approximation function
    
   
    int64_t floatRuntime = absolute_time_diff_us(floatStartTime, floatEndTime); // Calculate the runtime of the single-precision approximation function
    printf("The individual runtime for the single-precision approximation function is: %lld \n", floatRuntime);

    int64_t doubleRuntime = absolute_time_diff_us(doubleStartTime, doubleEndTime1); // Calculate the runtime of the double-precision approximation function
    printf("The individual runtime for the dual-precision approximation function is: %lld \n", doubleRuntime);

    absolute_time_t totalEndTime = get_absolute_time();                         // Get absolute end time of the program
    int64_t runtimeTotal = absolute_time_diff_us(startTime, totalEndTime);      // Calculate the total runtime of the program
    printf("The total runtime for the application when running on a single CPU core is: %lld \n", runtimeTotal);



    // Code for parallel  
    absolute_time_t totalStartingTime = get_absolute_time();                      // Get absolute start time of the program using two cores
    multicore_fifo_push_blocking((uintptr_t) &wallis_product_algorithm1);         // Push the function pointer of single-precision approximation function to the multicore FIFO
    multicore_fifo_push_blocking(ITER_MAX);                                       // Push the maximum number of iterations to the multicore FIFO
    absolute_time_t doubleStartTime2 = get_absolute_time();                       // Get absolute start time of the double-precision approximation function
    wallis_product_algorithm2(ITER_MAX);                                          // Calculate the value of pi using the Wallis product algorithm with double-precision
    absolute_time_t doubleEndTime2 = get_absolute_time(); 
    multicore_fifo_pop_blocking();                                                // Push the maximum number of iterations to perform for the algorithm
    absolute_time_t totalEndTime2 = get_absolute_time();                          // Get absolute end time of the single-precision approximation function

 
    int64_t doubleRuntime2 = absolute_time_diff_us(doubleStartTime2,doubleEndTime2); // Calculate the runtime of the single-precision approximation function
    printf("The individual runtime for the single-precision approximation function on a multicore is: %lld \n", doubleRuntime2);

    int64_t floatTime = absolute_time_diff_us(doubleEndTime2, totalEndTime2);    // Calculate the runtime of the double-precision approximation function
    printf("The individual runtime for the dual-precision approximation function on a multicore is: %lld \n", floatTime);

    int64_t runtimeTotal2 = absolute_time_diff_us(totalStartingTime, totalEndTime2); // Calculate the total runtime of the program
    printf("The total runtime for the application when running using two CPU cores is: %lld \n", runtimeTotal2);


    // Disable Cache
    set_xip_cache_en(0); //disable cache (DC)
    // Code for sequential

    absolute_time_t floatStartTimeDC = get_absolute_time();                        // Get absolute start time of the single-precision approximation function
    wallis_product_algorithm1(ITER_MAX);                                           // Calculate the value of pi using the Wallis product algorithm with single-precision
    absolute_time_t floatEndTimeDC = get_absolute_time();                          // Get absolute end time of the single-precision approximation function
    absolute_time_t doubleStartTimeDC = get_absolute_time();                       // Get absolute start time of the double-precision approximation function
    wallis_product_algorithm2(ITER_MAX);                                           // Calculate the value of pi using the Wallis product algorithm with double-precision
    absolute_time_t doubleEndTime1DC = get_absolute_time();                        // Get absolute end time of the double-precision approximation function
    
   
    int64_t floatRuntimeDC = absolute_time_diff_us(floatStartTimeDC, floatEndTimeDC); // Calculate the runtime of the single-precision approximation function
    printf("The individual runtime for the single-precision approximation function is: %lld \n", floatRuntimeDC);

    int64_t doubleRuntimeDC = absolute_time_diff_us(doubleStartTimeDC, doubleEndTime1DC); // Calculate the runtime of the double-precision approximation function
    printf("The individual runtime for the dual-precision approximation function is: %lld \n", doubleRuntimeDC);

    absolute_time_t totalEndTimeDC = get_absolute_time();                           // Get absolute end time of the program
    int64_t runtimeTotalDC = absolute_time_diff_us(startTime, totalEndTimeDC);      // Calculate the total runtime of the program
    printf("The total runtime for the application when running on a single CPU core is: %lld \n", runtimeTotalDC);



    // Code for parallel  
    absolute_time_t totalStartingTimeDC = get_absolute_time();                      // Get absolute start time of the program using two cores
    multicore_fifo_push_blocking((uintptr_t) &wallis_product_algorithm1);           // Push the function pointer of single-precision approximation function to the multicore FIFO
    multicore_fifo_push_blocking(ITER_MAX);                                         // Push the maximum number of iterations to the multicore FIFO
    absolute_time_t doubleStartTime2DC = get_absolute_time();                       // Get absolute start time of the double-precision approximation function
    wallis_product_algorithm2(ITER_MAX);                                            // Calculate the value of pi using the Wallis product algorithm with double-precision
    absolute_time_t doubleEndTime2DC = get_absolute_time(); 
    multicore_fifo_pop_blocking();                                                  // Push the maximum number of iterations to perform for the algorithm
    absolute_time_t totalEndTime2DC = get_absolute_time();                          // Get absolute end time of the single-precision approximation function

 
    int64_t doubleRuntime2DC = absolute_time_diff_us(doubleStartTime2DC,doubleEndTime2DC); // Calculate the runtime of the single-precision approximation function
    printf("The individual runtime for the single-precision approximation function on a multicore is: %lld \n", doubleRuntime2);

    int64_t floatTimeDC = absolute_time_diff_us(doubleEndTime2DC, totalEndTime2DC);         // Calculate the runtime of the double-precision approximation function
    printf("The individual runtime for the dual-precision approximation function on a multicore is: %lld \n", floatTimeDC);

    int64_t runtimeTotal2DC = absolute_time_diff_us(totalStartingTimeDC, totalEndTime2DC); // Calculate the total runtime of the program
    printf("The total runtime for the application when running using two CPU cores is: %lld \n", runtimeTotal2DC);

    get_xip_cache_en();

    return 0;
}

#include "pico/stdlib.h"
/**
 * @brief Toggles the current state of the LED and then sleeps for the specified time
 *
 * @param LED_PIN   The number of the LED pin to toggle
 * @param LED_DELAY The delay time in milliseconds to wait after toggling the LED
 */

void toggle_led(uint LED_PIN, uint LED_DELAY) {
    // Toggle the LED on and then sleep for delay period
    gpio_put(LED_PIN, 1);
    sleep_ms(LED_DELAY);

    // Toggle the LED off and then sleep for delay period
    gpio_put(LED_PIN, 0);
    sleep_ms(LED_DELAY);
}
/**
 * @brief Main function that initializes the built-in LED on
 *        the Raspberry Pi Pico and enters an infinite loop to toggle it
 *
 * @return int Application return code (zero for success).
 */

int main() {

    // Specify the PIN number and sleep delay
    const uint LED_PIN   =  25;
    const uint LED_DELAY = 500;

    // Setup the LED pin as an output
    gpio_init(LED_PIN);
    gpio_set_dir(LED_PIN, GPIO_OUT);

    // Enter an infinite loop to toggle the LED
    while (true) {
        toggle_led(LED_PIN, LED_DELAY);
    }

    // Should never get here due to infinite while-loop.
    return 0;

}

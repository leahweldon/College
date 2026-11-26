<sub>[← CSU23021 · Microprocessor Systems](../../README.md) · [Year 2](../../../README.md)</sub>

# Lab 03 · Mixing C and ARM assembly

**CSU23021 · Microprocessor Systems · Trinity College Dublin · Year 2 · 2022–23**  
**C · ARM Thumb assembly · Pico SDK**

The main loop is written in ARM assembly. It reads a button on GPIO 21 and, while the button isn't pressed, toggles the LED on GPIO 25 every 500 ms. The assembly calls the Pico SDK's GPIO functions through small C wrapper functions.

## Files

- [`CMakeLists.txt`](CMakeLists.txt)
- [`lab03.c`](lab03.c)
- [`lab03.S`](lab03.S)
- [`diagram.json`](diagram.json)

## Running it in Wokwi

1. Start a new Raspberry Pi Pico project in the [Wokwi simulator](https://wokwi.com/).
2. Rename `sketch.ino` to `lab03.c` and paste in this folder's `lab03.c`. Add a new file called `lab03.S` (with a capital S) and paste in the assembly.
3. Replace the project's `diagram.json` with the one in this folder.
4. If the code doesn't run, set the `wokwi-pi-pico` part's `env` option to `arduino-community` in `diagram.json`.

---

<sub>[← Back to Microprocessor Systems](../../README.md) · [Year 2](../../../README.md)</sub>

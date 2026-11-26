<sub>[← CSU23021 · Microprocessor Systems](../../README.md) · [Year 2](../../../README.md)</sub>

# Lab 02 · Calculating π in single and double precision

**CSU23021 · Microprocessor Systems · Trinity College Dublin · Year 2 · 2022–23**  
**C · Pico SDK**

Two versions of the Wallis product for π, one in `float` and one in `double`, each run for 100,000 iterations. The program prints both results over serial, along with how far each is from the real value, to compare the two precisions.

## Files

- [`CMakeLists.txt`](CMakeLists.txt)
- [`lab02.c`](lab02.c)
- [`diagram.json`](diagram.json)

## Running it in Wokwi

1. Start a new Raspberry Pi Pico project in the [Wokwi simulator](https://wokwi.com/).
2. Rename `sketch.ino` to `lab02.c` and paste in this folder's `lab02.c`. In the simulator, comment out the `pico/stdlib` include and the `stdio_uart_init()` call.
3. Replace the project's `diagram.json` with the one in this folder.
4. If the code doesn't run, set the `wokwi-pi-pico` part's `env` option to `arduino-community` in `diagram.json`.

---

<sub>[← Back to Microprocessor Systems](../../README.md) · [Year 2](../../../README.md)</sub>

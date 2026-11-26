<sub>[← CSU23021 · Microprocessor Systems](../../README.md) · [Year 2](../../../README.md)</sub>

# Lab 01 · Blinking an LED in C

**CSU23021 · Microprocessor Systems · Trinity College Dublin · Year 2 · 2022–23**  
**C · Pico SDK**

My first Raspberry Pi Pico program: it sets up the Pico's built-in LED and toggles it on and off in a loop, using a `toggle_led` helper that takes the pin and the delay.

## Files

- [`CMakeLists.txt`](CMakeLists.txt)
- [`lab01.c`](lab01.c)
- [`diagram.json`](diagram.json)

## Running it in Wokwi

1. Start a new Raspberry Pi Pico project in the [Wokwi simulator](https://wokwi.com/).
2. Rename `sketch.ino` to `lab01.c` and paste in this folder's `lab01.c`.
3. Replace the project's `diagram.json` with the one in this folder.
4. If the code doesn't run, set the `wokwi-pi-pico` part's `env` option to `arduino-community` in `diagram.json`.

---

<sub>[← Back to Microprocessor Systems](../../README.md) · [Year 2](../../../README.md)</sub>

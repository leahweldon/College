<sub>[← CSU23021 · Microprocessor Systems](../../README.md) · [Year 2](../../../README.md)</sub>

# Lab 09 · ADC, timer interrupts and PIO

**CSU23021 · Microprocessor Systems · Trinity College Dublin · Year 2 · 2022–23**  
**C · ARM Thumb assembly · PIO**

Reading the RP2040's on-chip temperature sensor through the ADC, on a timer alarm interrupt set up in assembly, and changing the colour of an RGB LED with the temperature, driven by a Programmable I/O (PIO) program. The `put_pixel` helper comes from the Pico SDK's `ws2812` example.

## Files

- [`CMakeLists.txt`](CMakeLists.txt)
- [`lab09.c`](lab09.c)
- [`lab09.S`](lab09.S)
- [`lab09.pio`](lab09.pio)

---

<sub>[← Back to Microprocessor Systems](../../README.md) · [Year 2](../../../README.md)</sub>

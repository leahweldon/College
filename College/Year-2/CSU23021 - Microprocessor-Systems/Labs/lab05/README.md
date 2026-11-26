<sub>[← CSU23021 · Microprocessor Systems](../../README.md) · [Year 2](../../../README.md)</sub>

# Lab 05 · Supervisor calls in ARM assembly

**CSU23021 · Microprocessor Systems · Trinity College Dublin · Year 2 · 2022–23**  
**C · ARM Thumb assembly · Pico SDK**

An LED controlled through the processor's supervisor call (SVC) mechanism. The assembly installs an SVC interrupt handler in the vector table, and the main loop calls `svc` with different numbers; a jump table in the handler turns the LED on or off.

## Files

- [`CMakeLists.txt`](CMakeLists.txt)
- [`lab05.c`](lab05.c)
- [`lab05.S`](lab05.S)

---

<sub>[← Back to Microprocessor Systems](../../README.md) · [Year 2](../../../README.md)</sub>


# LAB03 NOTES

## Repository Files

- [`CMakeLists.txt`](CMakeLists.txt)
- [`lab03.c`](lab03.c)
- [`lab03.S`](lab03.S)
- [`diagram.json`](diagram.json)

## Lab Notes

Example code for this lab has been tested on both the Raspberry Pi Pico hardware platform as well as the Wokwi online simulator for the Raspberry Pi Pico. There are some differences between using the Wokwi online simulator and the real Raspberry Pi Pico hardware however.

The `wokwi-pi-pico` component environment option in the `diagram.json` file may also need to be set to use `arduino-community` for the code to work correctly (probably a quirk of the simulator).

To run the demo on the simulator, rename the default `sketch.ino` file to be called `lab03.c` and overwrite the default content with the content of the `lab03.c` file in this repository. Create a new file and call it `lab03.S` (capital S in the extension is important) for the assembly code. Finally, make sure to update the `diagram.json` if required (but do not change the name).

> The original lab instructions were distributed through Trinity College Dublin Blackboard and are not included in this public archive.

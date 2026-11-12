# Lab 01 - OpenGL fundamentals and transformations

**CSU44052 · Computer Graphics · C++ / OpenGL / GLFW / GLSL**

An early graphics lab progressing from window creation and shader-based rendering to a **3D cube scene with geometric transformations**. The retained cube implementation includes model positioning, scaling and time-driven rotation, and draws additional cubes in a circular arrangement.

![Retained rotating-cube exercise](media/preview.jpg)

[Watch the archived screen recording](media/screen-recording.mp4) · [Return to the module](../../README.md)

## Source

| File | Role |
|---|---|
| [`lab1/lab1_window.cpp`](lab1/lab1_window.cpp) | GLFW window and graphics-context setup |
| [`lab1/lab1_triangle.cpp`](lab1/lab1_triangle.cpp) | First shader-based rendering exercise |
| [`lab1/lab1_cube.cpp`](lab1/lab1_cube.cpp) | Cube geometry, transformations, multiple instances and animation |
| [`lab1/lab1_cube.h`](lab1/lab1_cube.h) | Original exercise declarations |
| [`lab1/lab1_triangle.vert`](lab1/lab1_triangle.vert) / [`.frag`](lab1/lab1_triangle.frag) | Vertex and fragment shaders |
| [`lab1/render/`](lab1/render/) | Course-provided rendering helper retained with the exercise |

## Reproducing the coursework

[`CMakeLists.original.txt`](CMakeLists.original.txt) preserves the original CMake configuration for reference. It expects a locally available `external/` directory containing **GLFW, GLM and GLAD**. That dependency tree and compiled output are deliberately not bundled here.

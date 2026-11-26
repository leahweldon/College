<sub>[← CSU44052 · Computer Graphics](../../README.md) · [Year 4](../../../README.md)</sub>

# Lab 01 · OpenGL fundamentals and transformations

**CSU44052 · Computer Graphics · Trinity College Dublin · Year 4 · 2024–25**
**C++ · OpenGL · GLFW · GLSL**

The first lab, going from opening a window and drawing with shaders to a **3D cube scene with transformations**: the cube is positioned, scaled and rotated over time, with more cubes arranged in a circle around it.

![The rotating-cube scene](media/preview.jpg)

[Watch the screen recording](media/screen-recording.mp4)

## Source

| File | Role |
|---|---|
| [`lab1/lab1_window.cpp`](lab1/lab1_window.cpp) | GLFW window and OpenGL context set-up |
| [`lab1/lab1_triangle.cpp`](lab1/lab1_triangle.cpp) | First shader-based drawing |
| [`lab1/lab1_cube.cpp`](lab1/lab1_cube.cpp) | Cube geometry, transformations, multiple cubes and animation |
| [`lab1/lab1_cube.h`](lab1/lab1_cube.h) | Declarations |
| [`lab1/lab1_triangle.vert`](lab1/lab1_triangle.vert) / [`.frag`](lab1/lab1_triangle.frag) | Vertex and fragment shaders |
| [`lab1/render/`](lab1/render/) | The course's rendering helper |

## Building

[`CMakeLists.original.txt`](CMakeLists.original.txt) is the lab's CMake configuration. It expects **GLFW, GLM and GLAD** in a local `external/` folder, which isn't included.

---

<sub>[← Back to Computer Graphics](../../README.md) · [Year 4](../../../README.md)</sub>

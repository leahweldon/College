# Lab 02 - Texture mapping and scene construction

**CSU44052 · Computer Graphics · C++ / OpenGL / GLSL**

This lab examines **texture mapping on 3D geometry**, using a repeated-building scene and a separate skybox-oriented exercise. The building implementation loads image textures, configures wrapping/filtering and applies surfaces to generated geometry.

![Retained buildings demonstration](media/preview.jpg)

[Watch the archived screen recording](media/screen-recording.mp4) · [Return to the module](../../README.md)

## Source

| File | Role |
|---|---|
| [`lab2/lab2_building.cpp`](lab2/lab2_building.cpp) | Textured building geometry, rendering and camera interaction |
| [`lab2/lab2_skybox.cpp`](lab2/lab2_skybox.cpp) | Separate skybox experiment |
| [`lab2/box.vert`](lab2/box.vert) and [`lab2/box.frag`](lab2/box.frag) | Original GLSL shader programs |
| [`lab2/render/`](lab2/render/) | Retained course rendering helper |

## Reproduction and asset scope

The source references course/example image resources such as `facade0.jpg` through `facade5.jpg` and `sky.png`. Their public redistribution rights were not established, so the texture images are not included in this portfolio copy.

[`CMakeLists.original.txt`](CMakeLists.original.txt) records the original build layout, which additionally expects course-supplied external **GLFW, GLM and GLAD** dependencies. The source is preserved for inspection; the reduced archive is not claimed as a tested standalone build.

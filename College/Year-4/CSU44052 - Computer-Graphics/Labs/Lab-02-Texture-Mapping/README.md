<sub>[← CSU44052 · Computer Graphics](../../README.md) · [Year 4](../../../README.md)</sub>

# Lab 02 · Texture mapping and scene construction

**CSU44052 · Computer Graphics · Trinity College Dublin · Year 4 · 2024–25**
**C++ · OpenGL · GLSL**

**Texture mapping on 3D geometry**: a street of textured buildings, plus a separate skybox exercise. The building code loads image textures, sets up wrapping and filtering, and maps them onto generated geometry.

![The textured buildings scene](media/preview.jpg)

[Watch the screen recording](media/screen-recording.mp4)

## Source

| File | Role |
|---|---|
| [`lab2/lab2_building.cpp`](lab2/lab2_building.cpp) | Textured building geometry, rendering and camera controls |
| [`lab2/lab2_skybox.cpp`](lab2/lab2_skybox.cpp) | Skybox exercise |
| [`lab2/box.vert`](lab2/box.vert) and [`lab2/box.frag`](lab2/box.frag) | GLSL shaders |
| [`lab2/render/`](lab2/render/) | The course's rendering helper |

## Building

The code loads the course's example textures (`facade0.jpg` to `facade5.jpg` and `sky.png`), which aren't included because their licence couldn't be confirmed. [`CMakeLists.original.txt`](CMakeLists.original.txt) is the lab's CMake configuration, which expects **GLFW, GLM and GLAD** in a local `external/` folder.

---

<sub>[← Back to Computer Graphics](../../README.md) · [Year 4](../../../README.md)</sub>

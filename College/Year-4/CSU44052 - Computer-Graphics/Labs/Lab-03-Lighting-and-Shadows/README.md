<sub>[← CSU44052 · Computer Graphics](../../README.md) · [Year 4](../../../README.md)</sub>

# Lab 03 · Lighting, shading and the Cornell box

**CSU44052 · Computer Graphics · Trinity College Dublin · Year 4 · 2024–25**
**C++ · OpenGL · GLSL**

A Cornell box scene for **lighting, shading and shadow mapping**. The code sets up the light, renders a depth map into a framebuffer for shadows, and handles the camera and view transformations.

![The Cornell box render](media/preview.jpg)

[Watch the screen recording](media/screen-recording.mp4)

## Source

| File | Role |
|---|---|
| [`lab3/lab3_cornellbox.cpp`](lab3/lab3_cornellbox.cpp) | Cornell box geometry, lighting and the shadow pass |
| [`lab3/box.vert`](lab3/box.vert) / [`lab3/box.frag`](lab3/box.frag) | Main shaders |
| [`lab3/render/`](lab3/render/) | The course's shader-compilation helper |

## Building

[`CMakeLists.original.txt`](CMakeLists.original.txt) is the lab's CMake configuration, which expects **GLFW, GLM and GLAD** in a local `external/` folder.

---

<sub>[← Back to Computer Graphics](../../README.md) · [Year 4](../../../README.md)</sub>

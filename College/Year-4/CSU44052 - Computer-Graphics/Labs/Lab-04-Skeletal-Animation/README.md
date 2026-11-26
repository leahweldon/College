<sub>[← CSU44052 · Computer Graphics](../../README.md) · [Year 4](../../../README.md)</sub>

# Lab 04 · Skeletal animation with glTF

**CSU44052 · Computer Graphics · Trinity College Dublin · Year 4 · 2024–25**
**C++ · OpenGL · GLSL · glTF**

**Hierarchical transforms and skeletal animation** on a glTF character: first a skeleton exercise, then a full animated character. The code works with the model's nodes, transforms and animation data.

![The skeletal animation exercise](media/preview.jpg)

[Watch the screen recording](media/screen-recording.mp4)

## Source

| File | Role |
|---|---|
| [`lab4/lab4_skeleton.cpp`](lab4/lab4_skeleton.cpp) | Skeleton and hierarchical transforms |
| [`lab4/lab4_character.cpp`](lab4/lab4_character.cpp) | Character skinning and animation |
| [`lab4/shader/bot.vert`](lab4/shader/bot.vert) / [`bot.frag`](lab4/shader/bot.frag) | glTF rendering shaders |
| [`lab4/render/`](lab4/render/) | The course's rendering helper |

## Building

The code loads the course's sample model, `model/bot/bot.gltf`, and its binary data, which aren't included because the model's licence couldn't be confirmed. [`CMakeLists.original.txt`](CMakeLists.original.txt) is the lab's CMake configuration, which expects **GLFW, GLM, GLAD and tinygltf** in a local `external/` folder.

---

<sub>[← Back to Computer Graphics](../../README.md) · [Year 4](../../../README.md)</sub>

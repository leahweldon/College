# Lab 04 — Skeletal animation and glTF character modelling

**CSU44052 · Computer Graphics · C++ / OpenGL / GLSL / glTF**

This lab explores **hierarchical transforms and skeletal animation**, using a glTF character as the basis for a skeleton-oriented exercise and a more complete animated-character program. The source works with model nodes, transforms and animation data.

![Archived skeletal-animation exercise](media/preview.jpg)

[Watch the archived screen recording](media/screen-recording.mp4) · [Return to the module](../../README.md)

## Source

| File | Role |
|---|---|
| [`lab4/lab4_skeleton.cpp`](lab4/lab4_skeleton.cpp) | Skeleton and hierarchical-transformation exercise |
| [`lab4/lab4_character.cpp`](lab4/lab4_character.cpp) | Character modelling, skinning/animation exploration |
| [`lab4/shader/bot.vert`](lab4/shader/bot.vert) / [`bot.frag`](lab4/shader/bot.frag) | Retained glTF rendering shaders |
| [`lab4/render/`](lab4/render/) | Retained course rendering helper |

## Reproduction and attribution

The original code reads `model/bot/bot.gltf` and its binary payload. The model's redistribution licence was not established, so the course/sample model is excluded from this publication copy. The original [CMake configuration](CMakeLists.original.txt) additionally expects locally provided **GLFW, GLM, GLAD and tinygltf**.

This is a source-and-evidence archive. The retained code and recording demonstrate the scope of the exercise, but the curated directory is not independently buildable without the original assets and dependencies.

# Lab 03 — Lighting, shading and the Cornell box

**CSU44052 · Computer Graphics · C++ / OpenGL / GLSL**

A Cornell-box-style scene for investigating **lighting, shading and shadow-related techniques**. The retained C++ source includes light configuration, frame-buffer/depth-map handling and camera/view transformations.

![Archived Cornell-box render](media/preview.jpg)

[Watch the archived screen recording](media/screen-recording.mp4) · [Return to the module](../../README.md)

## Source

| File | Role |
|---|---|
| [`lab3/lab3_cornellbox.cpp`](lab3/lab3_cornellbox.cpp) | Cornell-box geometry, lighting and shadow-related rendering path |
| [`lab3/box.vert`](lab3/box.vert) / [`lab3/box.frag`](lab3/box.frag) | Retained main render shaders |
| [`lab3/render/`](lab3/render/) | Course-supplied shader compilation helper |

## Reproduction limits

The [original CMake configuration](CMakeLists.original.txt) depends on excluded third-party/course library folders. The archived recording is included as evidence of the historical visual output.

# Final project — Toward a Futuristic Emerald Isle

**CSU44052 · Computer Graphics · Trinity College Dublin · 2024–2025**  
**C++ · OpenGL · terrain rendering · image-based texturing · camera interaction · particle animation**

A real-time graphics scene built around **the recognisable outline of Ireland**, rendered from a heightmap with terrain textures, an enclosing skybox and a water plane. The project adds a freely navigable camera, a moving luminous orb and a simple rain-particle effect.

![Ireland terrain, archived final render](assets/06-final-scene.jpg)

**[Explore the source repository](https://github.com/leahweldon/CSU44052-Computer-Graphics-Final-Project)** · **[Read the four-page academic project report](Final-Project-Report.pdf)** · [Return to Computer Graphics](../README.md)

## Implemented features

| Subsystem | Evidence in the source repository | Design approach |
|---|---|---|
| Heightmap terrain | `src/terrain.cpp` | Elevation sampling from grayscale heightmap and quad-based mesh construction |
| Texture mapping | `src/terrain.cpp`, `images/` | Ireland base texture, additional detail texture and image loading through SOIL |
| Sky and water | `src/terrain.cpp` | Six sky faces and repeated wave texture on a scrolling/translated water plane |
| Camera controls | `src/camera.cpp`, `src/interactionManager.cpp` | Free-view camera, movement and mouse-controlled pitch/heading |
| Moving light | `src/main.cpp` | Circular animation of an emissive orb coupled to the `GL_LIGHT0` position |
| Simple shadow | `src/main.cpp` | A translucent circular ground marker follows the orb; **not** geometrically calculated shadow mapping |
| Rain effect | `src/raindrop.cpp` | 500 line-based particles updated by velocity and periodically recycled |

The rain source uses a **positive vertical velocity** and recycles particles after crossing an upper threshold; it is a stylised effect, not a gravity-based falling-rain simulation. The academic report describes the wider design intent, while the table above describes what is directly established by the retained code.

## Development progression

The report documents an iterative development path: initial skybox, adding a water plane, resolving terrain placement and scale, integrating terrain and texturing, and incorporating animated lighting.

| Early skybox | Heightmap and island alignment | Final integrated scene |
|:---:|:---:|:---:|
| ![Early skybox scene](assets/01-skybox.jpg) | ![Island seen from above](assets/05-island-overview.jpg) | ![Later integrated view](assets/07-final-scene-alternative.jpg) |

Additional archived screenshots are retained in [`assets/`](assets/). They are historical development captures.

## Implementation and build notes

The [standalone repository](https://github.com/leahweldon/CSU44052-Computer-Graphics-Final-Project) contains the C++ sources, CMake configuration and application textures. Its code uses classic fixed-function OpenGL drawing with compatibility-oriented APIs, GLM for transformations and SOIL for textures. The build was originally configured for a macOS environment with OpenGL/GLUT, GLEW and an externally installed SOIL library.

## Academic artefacts and scope

- [Original project report, publication copy](Final-Project-Report.pdf) — four pages, student identifier removed from the title line; other pages preserved.
- [Project source repository](https://github.com/leahweldon/CSU44052-Computer-Graphics-Final-Project) — canonical implementation and source assets, kept separate to avoid duplicating the application in the College module.
- [`assets/`](assets/) — original screenshots demonstrating development stages.

This is an **academic graphics project** and portfolio case study, not a maintained rendering engine or a claim of physically realistic simulation. See [module provenance](../PROVENANCE.md) for source provenance, attribution and archive boundaries.

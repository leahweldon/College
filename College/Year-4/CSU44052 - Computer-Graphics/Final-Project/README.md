<sub>[← CSU44052 · Computer Graphics](../README.md) · [Year 4](../../README.md)</sub>

# Final project · Toward a Futuristic Emerald Isle

**CSU44052 · Computer Graphics · Trinity College Dublin · Year 4 · 2024–25**  
**C++ · OpenGL · terrain rendering · image-based texturing · camera interaction · particle animation**

A real-time graphics scene built around **the recognisable outline of Ireland**, rendered from a heightmap with terrain textures, an enclosing skybox and a water plane. The project adds a freely navigable camera, a moving luminous orb and a simple rain-particle effect.

![The final rendered scene of Ireland](assets/06-final-scene.jpg)

**[Read the four-page academic project report](Final-Project-Report.pdf)** · **[See the 2026 rebuild](https://github.com/leahweldon/emerald-isle)** · [Return to Computer Graphics](../README.md)

## Implemented features

| Subsystem | Source file in the original project | Design approach |
|---|---|---|
| Heightmap terrain | `src/terrain.cpp` | Elevation sampling from grayscale heightmap and quad-based mesh construction |
| Texture mapping | `src/terrain.cpp`, `images/` | Ireland base texture, additional detail texture and image loading through SOIL |
| Sky and water | `src/terrain.cpp` | Six sky faces and repeated wave texture on a scrolling/translated water plane |
| Camera controls | `src/camera.cpp`, `src/interactionManager.cpp` | Free-view camera, movement and mouse-controlled pitch/heading |
| Moving light | `src/main.cpp` | Circular animation of an emissive orb coupled to the `GL_LIGHT0` position |
| Simple shadow | `src/main.cpp` | A translucent circular ground marker follows the orb; **not** geometrically calculated shadow mapping |
| Rain effect | `src/raindrop.cpp` | 500 line-based particles updated by velocity and periodically recycled |

The rain source uses a **positive vertical velocity** and recycles particles after crossing an upper threshold; it is a stylised effect, not a gravity-based falling-rain simulation. The report describes the wider design intent; the table above describes what the code does.

## Development progression

The report documents an iterative development path: initial skybox, adding a water plane, resolving terrain placement and scale, integrating terrain and texturing, and incorporating animated lighting.

| Early skybox | Heightmap and island alignment | Final integrated scene |
|:---:|:---:|:---:|
| ![Early skybox scene](assets/01-skybox.jpg) | ![Island seen from above](assets/05-island-overview.jpg) | ![Later integrated view](assets/07-final-scene-alternative.jpg) |

More development screenshots are in [`assets/`](assets/).

## Implementation and build notes

The original source code is not published. The build was originally configured for a macOS environment with OpenGL/GLUT, GLEW and an externally installed SOIL library.

## Report and links

- [Project report](Final-Project-Report.pdf): four pages, with my student number removed from the title line.
- [emerald-isle](https://github.com/leahweldon/emerald-isle): a ground-up rebuild of this project, started in 2026.
- [`assets/`](assets/): screenshots from each stage of development.

See the [module provenance notes](../PROVENANCE.md) for sources and attribution.

---

<sub>[← Back to Computer Graphics](../README.md) · [Year 4](../../README.md)</sub>

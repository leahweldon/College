<sub>[← Year 4](../README.md) · [All years](../../../README.md)</sub>

# CSU44052 · Computer Graphics

**Trinity College Dublin · Year 4 · 2024–25**  

**C++ · OpenGL · GLSL · 3D Rendering · Texture Mapping · Lighting · Animation**

A collection of graphics programming projects exploring the techniques behind real-time 3D environments, from geometric transformations and shader programming to lighting, texture mapping and skeletal animation.

The module culminates in **Toward a Futuristic Emerald Isle**, an interactive 3D landscape inspired by Ireland, combining terrain generation, environmental effects and camera navigation into a single OpenGL application.

---

## Featured project: Toward a Futuristic Emerald Isle

[![Toward a Futuristic Emerald Isle — OpenGL terrain visualisation](Final-Project/assets/06-final-scene.jpg)](Final-Project/README.md)

### Bringing an Irish landscape to life through computer graphics

*Toward a Futuristic Emerald Isle* is a real-time terrain-visualisation project built in C++ and OpenGL. The application uses a heightmap to reconstruct the recognisable geographical outline of Ireland and combines textured terrain with atmospheric and animated elements.

The project brings together techniques explored throughout the module, with particular emphasis on integrating multiple rendering and interaction systems.

| Feature | Implementation |
|---|---|
| **Heightmap terrain** | Grayscale elevation data converted into 3D geometry, with an Ireland-inspired texture |
| **Multi-texturing** | Base terrain imagery combined with additional surface detail |
| **Skybox** | Textured faces enclosing the scene to create a continuous visual environment |
| **Animated water** | Textured water surface with time-dependent movement |
| **Interactive camera** | Free-view navigation using keyboard controls and mouse-based orientation |
| **Dynamic lighting** | A moving, emissive orb controlling the position of an OpenGL light |
| **Particle animation** | A system of 500 stylised rain particles with position and velocity updates |
| **Shadow effect** | A translucent ground marker following the moving light source |

The project uses a lightweight, fixed-function OpenGL rendering approach. Its shadow is a visual approximation rather than calculated shadow mapping, while its rain effect uses simple particle motion rather than a physically accurate weather simulation.

**[Explore the Final Project](Final-Project/README.md)** · **[Read the Project Report](Final-Project/Final-Project-Report.pdf)** · **[See the 2026 rebuild](https://github.com/leahweldon/emerald-isle)**

### Development and visual progression

The project evolved through successive rendering and integration stages, including the skybox, terrain generation, heightmap alignment, texture refinement and dynamic lighting.

| Initial Environment | Terrain Development | Integrated Scene |
|:---:|:---:|:---:|
| ![Initial skybox implementation](Final-Project/assets/01-skybox.jpg) | ![Terrain development and island alignment](Final-Project/assets/05-island-overview.jpg) | ![Integrated terrain and environmental effects](Final-Project/assets/07-final-scene-alternative.jpg) |

These screenshots show the project's progression from isolated graphics components to an integrated 3D scene.

[Explore the complete project case study and development process](Final-Project/README.md)

---

## Laboratory projects

The four laboratory assignments build progressively on the foundations of the graphics pipeline, exploring geometry, transformations, textures, illumination and character animation.

Each laboratory includes its C++ source code, available GLSL shaders, a visual preview and a recorded demonstration.

### Coursework overview

| Lab | Focus | Key Techniques | Project |
|---|---|---|---|
| **01 — OpenGL & Transformations** | Geometry and fundamental rendering | GLFW, shaders, model transformations, animation | [Explore Lab 01](Labs/Lab-01-OpenGL-and-Transformations/README.md) |
| **02 — Texture Mapping** | Textured 3D environments | Texture coordinates, filtering, building geometry, skybox exploration | [Explore Lab 02](Labs/Lab-02-Texture-Mapping/README.md) |
| **03 — Lighting & Shadows** | Illumination and depth rendering | Cornell-box geometry, lighting, framebuffers, depth textures | [Explore Lab 03](Labs/Lab-03-Lighting-and-Shadows/README.md) |
| **04 — Skeletal Animation** | Hierarchical character modelling | glTF, skeletal structures, transformations, animation data | [Explore Lab 04](Labs/Lab-04-Skeletal-Animation/README.md) |

### Laboratory demonstrations

| Geometry & Transformations | Texture Mapping |
|:---:|:---:|
| [![OpenGL cube and transformation exercise](Labs/Lab-01-OpenGL-and-Transformations/media/preview.jpg)](Labs/Lab-01-OpenGL-and-Transformations/README.md) | [![Textured building environment](Labs/Lab-02-Texture-Mapping/media/preview.jpg)](Labs/Lab-02-Texture-Mapping/README.md) |
| [**Lab 01 — View Implementation**](Labs/Lab-01-OpenGL-and-Transformations/README.md) | [**Lab 02 — View Implementation**](Labs/Lab-02-Texture-Mapping/README.md) |

| Lighting & Shadows | Skeletal Animation |
|:---:|:---:|
| [![Cornell-box lighting exercise](Labs/Lab-03-Lighting-and-Shadows/media/preview.jpg)](Labs/Lab-03-Lighting-and-Shadows/README.md) | [![Skeletal animation exercise](Labs/Lab-04-Skeletal-Animation/media/preview.jpg)](Labs/Lab-04-Skeletal-Animation/README.md) |
| [**Lab 03 — View Implementation**](Labs/Lab-03-Lighting-and-Shadows/README.md) | [**Lab 04 — View Implementation**](Labs/Lab-04-Skeletal-Animation/README.md) |

Each laboratory page links to its implementation files and demonstration video.

---

## Technical skills and concepts

The coursework covers several core areas of real-time computer graphics.

| Area | Concepts and Experience |
|---|---|
| **Graphics Programming** | C++, OpenGL, GLSL, graphics-context setup and rendering pipelines |
| **3D Mathematics** | Vectors, matrices, coordinate systems, geometric transformations and camera projections |
| **Geometry & Rendering** | Vertex data, shader programs, 3D primitives and scene construction |
| **Texture Mapping** | Image loading, UV coordinates, texture filtering, wrapping and multi-texturing |
| **Lighting & Shading** | Light sources, material properties, illumination and depth-related rendering |
| **Animation** | Time-dependent transformations, hierarchical models and skeletal animation |
| **Environmental Rendering** | Heightmaps, terrain meshes, skyboxes and animated surfaces |
| **Interaction** | Keyboard input, mouse navigation, camera positioning and view transformations |
| **Project Development** | Modular C++ components, CMake configuration, iterative implementation and debugging |

Together, the laboratory exercises and final project demonstrate the application of graphics theory to practical implementations, progressing from individual rendering techniques to a more complex interactive environment.

---

## Repository structure

```text
CSU44052 - Computer-Graphics/
│
├── README.md
├── PROVENANCE.md
│
├── Final-Project/
│   ├── README.md
│   ├── Final-Project-Report.pdf
│   └── assets/
│       ├── 01-skybox.jpg
│       ├── 02-early-terrain.jpg
│       ├── 03-terrain-alignment.jpg
│       ├── 04-terrain-scaling.jpg
│       ├── 05-island-overview.jpg
│       ├── 06-final-scene.jpg
│       └── 07-final-scene-alternative.jpg
│
└── Labs/
    ├── Lab-01-OpenGL-and-Transformations/
    ├── Lab-02-Texture-Mapping/
    ├── Lab-03-Lighting-and-Shadows/
    └── Lab-04-Skeletal-Animation/
```

Each laboratory folder contains its own README, the C++ and shader source files, the original build configuration and a `media/` folder with a preview and demonstration video.

The final project's original source code is not published; the report and screenshots here document it. I'm rebuilding the project from the ground up in a separate public repository, [emerald-isle](https://github.com/leahweldon/emerald-isle).

---

## Development environment

The laboratory exercises were developed using university-provided graphics tooling and supporting libraries, primarily:

- **Languages:** C++, GLSL
- **Graphics APIs:** OpenGL, GLFW
- **Graphics utilities:** GLAD, GLM
- **Model and asset handling:** glTF and associated loading utilities
- **Build tooling:** CMake

The final terrain project uses OpenGL with GLUT, GLEW, GLM and SOIL for texture loading.

Some laboratory examples need course-provided dependencies or assets that aren't included here.

For the rebuilt version of the final project, see [emerald-isle](https://github.com/leahweldon/emerald-isle).

---

## Academic context and attribution

**Module:** CSU44052 · Computer Graphics  
**Institution:** Trinity College Dublin  
**Programme:** Computer Science  
**Academic Year:** 2024–2025  
**Level:** Year 4

The labs build on course-provided starter code, and the final project builds on OpenglIsland as described above. Full attribution is in the provenance notes.

**[Read Provenance & Attribution](PROVENANCE.md)**

---

<sub>[← Back to Year 4](../README.md) · [All years](../../../README.md)</sub>

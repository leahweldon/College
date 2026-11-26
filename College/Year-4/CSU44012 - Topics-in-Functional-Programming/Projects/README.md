<sub>[← CSU44012 · Topics in Functional Programming](../README.md) · [Year 4](../../README.md)</sub>

# Projects

**CSU44012 · Topics in Functional Programming · Trinity College Dublin · Year 4 · 2024–25**  
**Haskell · JuicyPixels · Scotty · Threepenny**

Two Haskell applications formed the major practical work for **CSU44012 - Topics in Functional Programming**. Each has its own repository with the full code; the reports and screenshots are here.

## Project 1 · Haskell Image Server

[**Source repository**](https://github.com/leahweldon/Haskell-Image-Server) · [Report (PDF)](Reports/Image-Server-Report.pdf)

A declarative drawing language for shapes and geometric transformations. The project separates pure drawing descriptions from PNG rendering with JuicyPixels and presentation through a Scotty web server.

| Circle | Polygon | Sheared rectangle |
|:---:|:---:|:---:|
| ![Circle](Previews/image-server-circle.png) | ![Polygon](Previews/image-server-polygon.png) | ![Sheared rectangle](Previews/image-server-shearedRectangle.png) |

The standalone repository documents scene composition, coordinate transformations, alpha blending, application routes, local build instructions and geometry/rendering tests.

## Project 2 · Minesweeper-o-Matic

[**Source repository**](https://github.com/leahweldon/Minesweeper-o-Matic) · [Report (PDF)](Reports/Minesweeper-o-Matic-Report.pdf)

A browser-based Minesweeper application with a functional board representation, a Threepenny GUI, move inference from numbered-cell constraints and fallback guesses.

| Welcome | Gameplay |
|:---:|:---:|
| ![Welcome screen](Previews/minesweeper-welcome-screen.png) | ![Game board](Previews/minesweeper-game-board.png) |

The standalone repository contains the Haskell game engine, interface code, solver tests and gameplay instructions.

---

<sub>[← Back to Topics in Functional Programming](../README.md) · [Year 4](../../README.md)</sub>

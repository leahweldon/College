<sub>[← Year 1](../README.md) · [All years](../../../README.md)</sub>

# CSU11013 · Programming Project: Group Project

**Trinity College Dublin · Year 1 · 2021–22**  
**Processing · data visualisation · interactive UI · teamwork**

## Overview

This group project developed an interactive, space-themed data-visualisation application in **Processing**. Using a spacecraft dataset, the application combines navigation screens, information displays and charts to explore data by country, region and year.

The project brought together interface programming, object-oriented design, data handling, graphics and collaboration on a larger codebase. This folder contains the Group 33 application, with the source files and assets the sketch needs.

## Topics covered

- Interactive graphical applications in Processing
- Classes and reusable interface components
- Screen management and event-driven navigation
- Mouse and keyboard interactions
- Animated graphics
- Data loading and processing
- Collections and data queries
- Information boards and bar-chart visualisations
- Integration of independently developed group components

## Technology

- **Language:** Processing (Java-based `.pde` sketches)
- **Environment:** Processing IDE
- **Data:** Tab-separated spacecraft dataset (`gcat1k.tsv`)

## Repository contents

### Application source

The [`MainProgram`](MainProgram/) directory contains the group application's Processing sketch.

| Component | Focus |
|---|---|
| [`MainProgram.pde`](MainProgram/MainProgram.pde) | Application setup, rendering and coordination between screens and components |
| [`Screen.pde`](MainProgram/Screen.pde) | Reusable screens for displaying different views |
| [`Widget.pde`](MainProgram/Widget.pde) | Interactive buttons for moving between screens |
| [`Star.pde`](MainProgram/Star.pde) | Animated starfield used on the home screen |
| [`InfoBoard.pde`](MainProgram/InfoBoard.pde) | Regional summary information |
| [`Queries.pde`](MainProgram/Queries.pde) | Data queries supporting visualisations |
| [`BarGraph.pde`](MainProgram/BarGraph.pde) and [`CountryBarGraph.pde`](MainProgram/CountryBarGraph.pde) | Bar-chart views of spacecraft data |
| [`YearBarGraph.pde`](MainProgram/YearBarGraph.pde) | Year-based data visualisation |
| [`data/`](MainProgram/data/) | Original dataset and graphical assets |

Additional `.pde` files include supporting interface, data-handling and experimental components.

## My contributions

My responsibilities in Group 33 focused on the application's **interface and navigation**:

- Developed a reusable `Widget` class for interactive buttons, including navigation back to the home screen.
- Created the `Screen` class to organise and display different application views.
- Added keyboard navigation alongside mouse-driven controls.
- Implemented the animated starfield on the home screen, adapting an external tutorial technique.
- Experimented with a text-based search interface and a 3D scatter-plot view.

Other group members developed or contributed to the data-processing, queries, information displays, charts and overall integration. The complete source is included here as a **group project**, not work authored solely by me.

## Academic context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU11013 · Programming Project  
**Academic Year:** 2021–2022  
**Year:** 1  
**Project:** Group 33

`RotateView.pde` is an experimental rotating view.

---

<sub>[← Back to Year 1](../README.md) · [All years](../../../README.md)</sub>

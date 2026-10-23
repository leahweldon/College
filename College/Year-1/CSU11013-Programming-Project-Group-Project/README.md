# CSU11013 – Programming Project: Group Project

Group coursework completed for **CSU11013 – Programming Project** during Year 1 of Computer Science at **Trinity College Dublin**.

## Overview

This group project developed an interactive, space-themed data-visualisation application in **Processing**. Using a spacecraft dataset, the application combines navigation screens, information displays and charts to explore data by country, region and year.

The project brought together interface programming, object-oriented design, data handling, graphics and collaboration on a larger codebase. This directory preserves the Group 33 application, including the source files and assets required by the sketch.

## Topics Covered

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

## Repository Contents

### Application Source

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

## My Contributions

My responsibilities in Group 33 focused on the application's **interface and navigation**:

- Developed a reusable `Widget` class for interactive buttons, including navigation back to the home screen.
- Created the `Screen` class to organise and display different application views.
- Added keyboard navigation alongside mouse-driven controls.
- Implemented the animated starfield on the home screen, adapting an external tutorial technique.
- Experimented with a text-based search interface and a 3D scatter-plot view.

Other group members developed or contributed to the data-processing, queries, information displays, charts and overall integration. The complete source is retained here as a **group project**, not as work authored solely by me.

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU11013 – Programming Project  
**Academic Year:** 2021–2022  
**Year:** 1  
**Project:** Group 33

## Archive Note

Redundant development metadata and an effectively empty file were excluded during organisation.

`RotateView.pde` is retained as a record of unfinished experimentation.

---

> This repository is maintained as a personal academic archive. The group project reflects the team's work and my own documented contribution at the time.

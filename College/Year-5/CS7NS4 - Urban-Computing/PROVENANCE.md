
# Provenance & Attribution

**CS7NS4 - Urban Computing**  
Trinity College Dublin | 2025–2026

## Overview

This repository documents coursework undertaken for CS7NS4 - Urban Computing as part of the Integrated Master's in Computer Science at Trinity College Dublin.

It contains a collaborative smart-city research assignment and three successive implementations of a mobile sensing and urban analytics application.

The original coursework has been organised for technical inspection, with appropriate attribution, preservation of historical source material and safeguards for sensitive data.

## Authorship

### Assignment 01 - Copenhagen Smart-City Case Study

Assignment 1 was completed collaboratively as **Group 9** by:

- Ellen Clarke
- Sinead King
- Lea Maier
- Petra Marcokova
- Martha Ryan
- Leah Weldon

The submitted report investigates Copenhagen's smart-city initiatives, associated infrastructure and potential applications of urban data.

The report and presentation are identified as jointly authored academic work.

The original written report preserves its academic declarations, references and contributor credits.

### Assignments 02–04 - Urban Data Logger

Assignments 2, 3 and 4 originate from Leah Weldon's individual programming coursework.

The three implementations document the progression of Urban Data Logger through:

1. Browser-based location and motion sensing.
2. Firebase data persistence and external weather integration.
3. Geospatial analysis and interactive mobility visualisation.

Each assignment preserves a separate implementation snapshot to document the development of the application over the semester.

The source uses established libraries, APIs and development frameworks, which remain attributable to their respective maintainers.

## Source Preservation

The implementation files are preserved from their original submission versions, except for the Firebase initialization files in Assignments 3 and 4.

Those two files were adapted to read configuration from local environment variables rather than embedding the original Firebase project values.

This change supports safer publication.

### Assignment 1 Report

The included **12-page Copenhagen Smart-City Case Study** is preserved from the original Group 9 submission, including its substantive content, references, authorship information and academic declarations.

### Assignment 1 Presentation

The accompanying **nine-slide presentation** is a compressed public-display version of the original group deck.

### Visual Evidence

The retained architecture diagrams and selected application screenshots originate from the coursework materials.

The final dashboard preview was cropped to focus on the interface and analytical metrics without displaying the underlying personal GPS route.

No new application outputs, benchmarking results or experimental findings are represented as historical submission evidence.

## Third-Party Technologies and Materials

The application uses established open-source libraries and external services, including:

- Vue and Vite
- TypeScript
- Firebase Realtime Database
- Leaflet
- Chart.js
- Open-Meteo

Their inclusion does not imply independent authorship of those technologies.

## Data Privacy and Publication Decisions

The original coursework involved collection and analysis of location and motion data.

Such datasets may contain precise coordinates, timestamps, device identifiers, session identifiers and movement patterns capable of identifying individuals or revealing personal routines.

To protect that information, the public repository excludes:

- Original GPS traces and sensor-data CSV exports.
- Device- and participant-identifying datasets.
- Screenshots containing identifiable movement routes.
- Original Firebase project connection values.
- Full demonstrations containing private location data.
- Assignment reports containing unredacted participant or backend information.
- Generated build artefacts, duplicate archives and unnecessary development files.

Selected architecture diagrams and privacy-reviewed screenshots are retained to demonstrate the implementation without reproducing the original journey data.

## Technical Scope and Verification

The application was developed as academic coursework and is presented in that context.

The retained code establishes implementations of sensor acquisition, cloud integration, session analysis and visualisation. It does not establish a currently maintained production application or an independently verified deployment.

In particular:

- Assignment 2 implements local sensor collection and CSV export.
- Assignment 3 extends the application with Firebase persistence and weather observations.
- Assignment 4 performs analytical calculations in the browser and stores results in Firebase.
- Risk scores and driving-style indicators are heuristic outputs rather than validated transport-safety measures.

## Publication Scope

This repository is maintained as an academic record of applied programming, data integration and urban computing.

Its purpose is to make the technical work understandable and accessible while preserving the distinction between original implementations, collaborative research and third-party dependencies.

The accompanying documentation provides context for the coursework without introducing unsupported claims about deployment, performance or functionality.

Further information on data handling and technical safeguards is provided in [SECURITY.md](SECURITY.md).

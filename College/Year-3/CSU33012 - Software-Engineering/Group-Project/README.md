# Melody Masters — Group 30 Software Engineering Project

**Module:** CSU33012 — Software Engineering  
**Institution:** Trinity College Dublin  
**Academic year:** 2023–2024  
**Team:** Group 30  
**Project type:** Collaborative music-guessing-game prototype

## Overview

Melody Masters was a Group 30 prototype exploring a browser-based music guessing game. The archived frontend was developed with React and Create React App, with a separate Spring Boot starter project retained for backend exploration. The materials demonstrate early user-interface development, navigation between screens, work on an audio-guessing interaction and a leaderboard mock-up.

This is a **historical academic archive**, not a claim of a finished, production-ready game or a fully integrated full-stack application.

## Archive contents

| Folder | Description |
|---|---|
| [`Original-Submission/frontend/`](Original-Submission/frontend/README.md) | Earlier React frontend snapshot preserved under the original `Group Project Submission` directory. It includes the home screen and name-entry screen. |
| [`Development-Snapshot/frontend/`](Development-Snapshot/frontend/README.md) | More extensive React frontend snapshot with home, name-entry, audio-player and leaderboard components. |
| [`Backend-Prototype/`](Backend-Prototype/README.md) | Spring Boot 3.1.5/Java 17 initial project structure, Maven configuration and a generated application test. |
| [`Evidence/Melody-Masters-Interface.png`](Evidence/Melody-Masters-Interface.png) | Screenshot recovered from the original project archive. It depicts the Melody Masters interface but should not be treated as evidence that every advertised feature was implemented. |

The `testing/` folder contained third-party examples/experiments and is intentionally excluded to avoid presenting external work as original group coursework.

## Technology

- **Frontend:** React 18, JavaScript, JSX, CSS, Create React App / React Scripts
- **Backend exploration:** Java 17, Spring Boot 3.1.5, Maven
- **Testing:** Default scaffolded React/Spring test infrastructure; no verified comprehensive test suite for the game

## Features visible in the recovered code

- A styled game landing page with navigation buttons.
- A player name-entry form with basic client-side validation.
- An audio-player screen and an initial user-answer/scoring routine in the expanded frontend.
- A leaderboard screen displaying hard-coded example scores.

## Known limitations

- The audio player relies on a local `test.mp3` fixture, omitted here because redistribution rights for the recording could not be verified. The gameplay audio is therefore unavailable in this curated copy.

## Reproducing the snapshots

Each frontend folder contains its original `package.json`, `package-lock.json`, `public/` and `src/` files. The normal Create React App development command is `npm start` after installing dependencies. The backend contains the original Maven build configuration.

## Provenance and academic integrity

The files were extracted from the retained 2023 group-project archive and it is collaborative Group 30 coursework. All original application source files included here are preserved **byte-for-byte**. Third-party example applications, dependency folders (`node_modules`), local Git metadata and build outputs are excluded. The editorial project and component READMEs and `.gitignore` were created retrospectively for archival clarity; the generic generated Create React App READMEs and Spring Initializr `HELP.md` were replaced with project-specific documentation. All included application source files and configuration are unchanged.

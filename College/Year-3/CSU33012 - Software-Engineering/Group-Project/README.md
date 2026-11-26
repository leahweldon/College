<sub>[← CSU33012 · Software Engineering](../README.md) · [Year 3](../../README.md)</sub>

# Melody Masters · Group 30 project

**CSU33012 · Software Engineering · Trinity College Dublin · Year 3 · 2023–24**
**React 18 · JavaScript · CSS · Java 17 · Spring Boot 3.1.5 · Maven**

Melody Masters was Group 30's prototype for a browser-based music-guessing game. The frontend was built in React with Create React App, alongside a Spring Boot project for the backend. The code shows the game's screens and navigation, an audio-guessing interaction with a first scoring routine, and a leaderboard mock-up.

It was a prototype rather than a finished game, and the frontend and backend were not fully connected. In 2026 I rebuilt it from scratch as a complete, playable game: **[Melody-Masters](https://github.com/leahweldon/Melody-Masters)**.

## What's in this folder

| Folder | Description |
|---|---|
| [`Original-Submission/frontend/`](Original-Submission/frontend/README.md) | The earlier React frontend, from the group's submission folder: the home and name-entry screens. |
| [`Development-Snapshot/frontend/`](Development-Snapshot/frontend/README.md) | A later, fuller React frontend with home, name-entry, audio-player and leaderboard components. |
| [`Backend-Prototype/`](Backend-Prototype/README.md) | The Spring Boot 3.1.5 / Java 17 project structure, Maven configuration and a generated application test. |
| [`Evidence/Melody-Masters-Interface.png`](Evidence/Melody-Masters-Interface.png) | A screenshot of the interface from the original project. |

The group's `testing/` folder held third-party examples and experiments, so it isn't included.

## Features in the code

- A styled landing page with navigation buttons.
- A player name-entry form with basic client-side validation.
- An audio-player screen with a first answer-checking and scoring routine (in the later frontend).
- A leaderboard screen showing example scores.

## Technology

- **Frontend:** React 18, JavaScript, JSX, CSS, Create React App
- **Backend:** Java 17, Spring Boot 3.1.5, Maven
- **Testing:** the default React and Spring test scaffolding

## Running the frontends

Each frontend folder contains its original `package.json`, `package-lock.json`, `public/` and `src/` files. Install the dependencies and run `npm start`. The audio player expects a local `test.mp3` file, which isn't included because the recording's licence couldn't be confirmed, so gameplay audio won't play without adding your own file. The backend builds with its original Maven configuration.

## Authorship

Melody Masters was collaborative Group 30 coursework. The application source files are unchanged from the group's project; dependency folders (`node_modules`), local Git metadata and build output are not included. The READMEs in this folder were written afterwards to explain the project, replacing the generic Create React App and Spring Initializr placeholders.

---

<sub>[← Back to Software Engineering](../README.md) · [Year 3](../../README.md)</sub>

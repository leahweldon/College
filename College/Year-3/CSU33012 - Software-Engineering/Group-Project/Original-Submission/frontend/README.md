# Melody Masters — Original Submission Frontend

**Trinity College Dublin · CSU33012 Software Engineering · Group 30 · 2023–2024**

This directory preserves the **React frontend snapshot** found in the group's original submission folder and it is part of a historical team project.

## What is implemented

- A music-game home screen with **Start Game** and **Leaderboard** buttons.
- Navigation from the home screen to a player-name entry screen.
- A text input and basic validation for an empty name.
- CSS styling for the initial screens.


## Project structure

| Path | Role |
|---|---|
| [`src/App.js`](src/App.js) | Screen state and home/name-entry navigation |
| [`src/Components/HomeScreen.js`](src/Components/HomeScreen.js) | Landing screen |
| [`src/Components/EnterNameScreen.js`](src/Components/EnterNameScreen.js) | Player-name form |
| [`src/App.css`](src/App.css) | App-level styles |
| [`package.json`](package.json) | Original React Scripts dependencies and commands |

## Running the historical snapshot

From this directory, with a compatible Node.js/npm environment:

```bash
npm ci
npm start
```

The original scripts also define `npm run build` and `npm test`. **These instructions describe the archived toolchain.** 

## Archive provenance

The **application source remains unchanged**. This README replaces the generic *Create React App* starter README, which contained unrelated, occasionally outdated framework documentation links. The README is retrospective editorial documentation; the app itself remains the archived group submission snapshot.

[Back to Melody Masters project overview](../../README.md).

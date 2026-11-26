<sub>[← CSU33012 · Software Engineering](../../../README.md) · [Year 3](../../../../README.md)</sub>

# Melody Masters · First frontend

**CSU33012 · Software Engineering · Group 30 · 2023–24**
**React 18 · JavaScript · CSS**

The React frontend from the group's submission folder: the game's home screen and player name entry. A later, fuller version is in [`Development-Snapshot/`](../../Development-Snapshot/frontend/README.md).

## Features

- A home screen with **Start Game** and **Leaderboard** buttons
- Navigation from the home screen to a name-entry screen
- A name input that rejects empty names
- CSS styling for both screens

## Project structure

| Path | Role |
|---|---|
| [`src/App.js`](src/App.js) | Screen state and navigation between home and name entry |
| [`src/Components/HomeScreen.js`](src/Components/HomeScreen.js) | Home screen |
| [`src/Components/EnterNameScreen.js`](src/Components/EnterNameScreen.js) | Name-entry form |
| [`src/App.css`](src/App.css) | Styles |
| [`package.json`](package.json) | Dependencies and scripts |

## Running it

```bash
npm ci
npm start
```

`npm run build` and `npm test` are also available.

The application code is unchanged from the group's project; this README replaces the default Create React App one.

---

<sub>[← Back to Software Engineering](../../../README.md) · [Year 3](../../../../README.md)</sub>

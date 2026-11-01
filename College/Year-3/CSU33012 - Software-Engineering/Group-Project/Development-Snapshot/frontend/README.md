# Melody Masters — Development Frontend Snapshot

**Trinity College Dublin · CSU33012 Software Engineering · Group 30 · 2023–2024**

This directory contains a **later, more extensive React snapshot** from the group's files.

## Components present

| Component | Purpose | State in archive |
|---|---|---|
| [`HomeScreen.js`](src/Components/HomeScreen.js) | Game landing page | Buttons for Play, Listen and Scores |
| [`EnterNameScreen.js`](src/Components/EnterNameScreen.js) | Player-name entry | Input and nonempty validation |
| [`AudioPlayer.js`](src/Components/AudioPlayer.js) | Audio replay and answer entry | Prototype |
| [`Leaderboard.js`](src/Components/Leaderboard.js) | Leaderboard view | Displays two hard-coded sample scores, not persistent results |
| [`App.js`](src/App.js) | Screen selection | Basic state-based navigation |

## Known limitations

- The gameplay audio references `./test.mp3`. The recording was excluded from the curated archive because its redistribution rights were not established.
- The existing `App.test.js` is the unchanged *Create React App* starter test for a “learn react” link, not an application-specific test.

## Running the historical snapshot

The original [`package.json`](package.json) defines the typical *Create React App* commands:

```bash
npm ci
npm start
```

## Archive provenance

The **original JavaScript, CSS, dependencies manifest and assets remain unchanged**. This README is retrospective documentation replacing the default *Create React App* README, whose generic documentation and external links were unrelated to the historical team project.

[Back to Melody Masters project overview](../../README.md).

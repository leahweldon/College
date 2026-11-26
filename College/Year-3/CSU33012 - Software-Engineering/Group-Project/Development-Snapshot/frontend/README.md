<sub>[← CSU33012 · Software Engineering](../../../README.md) · [Year 3](../../../../README.md)</sub>

# Melody Masters · Later frontend

**CSU33012 · Software Engineering · Group 30 · 2023–24**
**React 18 · JavaScript · CSS**

A later, fuller version of the React frontend from the group's files, adding the audio player and leaderboard to the [first frontend](../../Original-Submission/frontend/README.md).

## Components

| Component | Purpose | Status |
|---|---|---|
| [`HomeScreen.js`](src/Components/HomeScreen.js) | Home screen | Play, Listen and Scores buttons |
| [`EnterNameScreen.js`](src/Components/EnterNameScreen.js) | Name entry | Input that rejects empty names |
| [`AudioPlayer.js`](src/Components/AudioPlayer.js) | Plays a clip and checks the player's answer | Prototype |
| [`Leaderboard.js`](src/Components/Leaderboard.js) | Leaderboard | Shows two example scores; not yet saved anywhere |
| [`App.js`](src/App.js) | Screen selection | State-based navigation |

## Notes

- The audio player loads `./test.mp3`, which isn't included because the recording's licence couldn't be confirmed. Add your own file to hear the gameplay audio.
- `App.test.js` is Create React App's default test, not a test of the game.

## Running it

```bash
npm ci
npm start
```

The JavaScript, CSS and assets are unchanged from the group's project; this README replaces the default Create React App one.

---

<sub>[← Back to Software Engineering](../../../README.md) · [Year 3](../../../../README.md)</sub>

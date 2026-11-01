// HomeScreen.js

import React from 'react';
import './HomeScreen.css';

const HomeScreen = ({ onStartGame }) => { // Changed from onStartClick to onStartGame
  return (
    <div className="home">
      <h1>Music Guessing Game</h1>
      <p>Are you a fan of music?</p>
      <p>Test your music knowledge right now!</p>
      <div className="buttons">
        <button onClick={onStartGame} className="start-game-btn">Start Game</button> {/* Changed onClick handler */}
        <button className="leaderboard-btn">Leaderboard</button>
      </div>
      <footer>
        Made with by Group 30
      </footer>
    </div>
  );
};

export default HomeScreen;

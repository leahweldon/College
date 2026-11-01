import React from 'react';
import { FaHeadphonesAlt, FaMusic, FaPlay, FaTrophy } from 'react-icons/fa'; // Icon imports
import './HomeScreen.css';

const HomeScreen = ({ onStartGame, onStartAudio, onLeaderboard }) => {
  return (
    <div className="home">
      <header className="header-banner">
        <h1 className="title">Melody Masters <FaHeadphonesAlt className="title-icon" /></h1>
        <p>Where every note counts!</p>
      </header>
      <div className="buttons">
        <button onClick={onStartGame} className="btn"><FaPlay /> Play</button>
        <button onClick={onStartAudio} className="btn"><FaMusic /> Listen</button>
        <button onClick={onLeaderboard} className="btn"><FaTrophy /> Scores</button>
      </div>
      <div className="features">
        <p>Discover new music, challenge your friends, and climb the leaderboards!</p>
        <p>Join the melody adventure now.</p>
      </div>
      <footer>
        Made with ❤️ by Group 30
      </footer>
    </div>
  );
};

export default HomeScreen;

import React from 'react';
import './Leaderboard.css';

function Leaderboard({ onBack }) {
  const scores = [
    { name: 'Player 1', score: 100 },
    { name: 'Player 2', score: 90 },
    // ...additional scores
  ];

  return (
    <div className="leaderboard">
      <h1>Leaderboard</h1>
      <div className="score-list">
        {scores.map((entry, index) => (
          <div key={index} className="score-entry">
            <span>{entry.name}</span>
            <span>{entry.score}</span>
          </div>
        ))}
      </div>
      <button onClick={onBack} className="back-btn">Back to Home</button>
    </div>
  );
}

export default Leaderboard;

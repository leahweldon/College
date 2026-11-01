import React, { useState } from 'react';
import './EnterNameScreen.css';

const EnterNameScreen = ({ onNameSubmit }) => {
  const [name, setName] = useState('');

  const handleSubmit = (e) => {
    e.preventDefault();
    // Check if the name is not empty
    if (name.trim()) {
      onNameSubmit(name);
      setName(''); // Clear the input field after submitting
    } else {
      // Optionally handle the error state here?? 
      alert('Please enter a name!!'); //
    }
  };

  return (
    <div className="enter-name">
      <h1>Music Guessing Game</h1>
      <p>Please Enter Your Name:</p>
      <form onSubmit={handleSubmit}>
        <input
          type="text"
          value={name}
          onChange={(e) => setName(e.target.value)}
          placeholder="name"
          className="name-input"
        />
        <button type="submit" className="enter-btn">Enter</button>
      </form>
      <footer>
        Made by Group 30
      </footer>
    </div>
  );
};

export default EnterNameScreen;

import React, { useState } from 'react';
import { FaUserAlt } from 'react-icons/fa'; // Icon for the input field
import './EnterNameScreen.css';

const EnterNameScreen = ({ onNameSubmit }) => {
  const [name, setName] = useState('');

  const handleSubmit = (e) => {
    e.preventDefault();
    if (name.trim()) {
      onNameSubmit(name);
      setName(''); // Clear the input field after submitting
    } else {
      alert('Please enter a name to proceed!');
    }
  };

  return (
    <div className="enter-name">
      <div className="note">&#9833;</div>
      <div className="note">&#9834;</div>
      <div className="note">&#9835;</div>
      <div className="note">&#9836;</div>
      <h1>Welcome to Melody Masters!</h1>
      <p>Let's get started - enter your name:</p>
      <form onSubmit={handleSubmit} className="name-form">
        <div className="input-group">
          <FaUserAlt className="input-icon"/>
          <input
            type="text"
            value={name}
            onChange={(e) => setName(e.target.value)}
            placeholder="Your name here"
            className="name-input"
          />
        </div>
        <button type="submit" className="enter-btn">Enter the Game</button>
      </form>
    </div>
  );
};

export default EnterNameScreen;

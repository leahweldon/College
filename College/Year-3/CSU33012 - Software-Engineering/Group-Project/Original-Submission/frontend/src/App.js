// App.js

import React, { useState } from 'react';
import './App.css';
import EnterNameScreen from './Components/EnterNameScreen';
import HomeScreen from './Components/HomeScreen';

function App() {
  const [currentScreen, setCurrentScreen] = useState('home');

  const handleStartGame = () => {
    setCurrentScreen('enterName');
  };

  const handleEnterName = (name) => {
    // Handle the name submission, possibly setting up the game state
    console.log(name); // For now, just log it to the console
    // setCurrentScreen('game');
  };

  return (
    <div className="App">
      {currentScreen === 'home' && <HomeScreen onStartGame={handleStartGame} />}
      {currentScreen === 'enterName' && <EnterNameScreen onEnterName={handleEnterName} />}
      {/* Add other screens as needed here*/}
    </div>
  );
}

export default App;

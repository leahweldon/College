import React, { useState } from 'react';
import './App.css';
import AudioPlayer from './Components/AudioPlayer';
import EnterNameScreen from './Components/EnterNameScreen';
import HomeScreen from './Components/HomeScreen';
import Leaderboard from './Components/Leaderboard';

function App() {
  const [currentScreen, setCurrentScreen] = useState('home');

  const handleStartGame = () => {
    setCurrentScreen('enterName');
  };

  const handleEnterName = (name) => {
    console.log(name); // Log the entered name
    // Additional logic for handling name submission
  };

  const playAudio = () => {
    setCurrentScreen('audioPlayer');
  };

  const handleLeaderboard = () => {
    setCurrentScreen('leaderboard');
  };

  const goToHomeScreen = () => {
    setCurrentScreen('home');
  };

  return (
    <div className="App">
      {currentScreen === 'home' && <HomeScreen onStartGame={handleStartGame} onStartAudio={playAudio} onLeaderboard={handleLeaderboard} />}
      {currentScreen === 'enterName' && <EnterNameScreen onEnterName={handleEnterName} />}
      {currentScreen === 'audioPlayer' && <AudioPlayer />}
      {currentScreen === 'leaderboard' && <Leaderboard onBack={goToHomeScreen} />}
    </div>
  );
}

export default App;

import React, { useRef, useState } from 'react';
import { FaCheck, FaRedo } from 'react-icons/fa'; // Icons for buttons
import './AudioPlayer.css';

function AudioPlayer({ tracklist }) {

  const [replays, setReplays] = useState(0);
  const [userAnswer, setUserAnswer] = useState('');
  const audioReference = useRef();
  const answer = "Still Beating";

  const calculateScore = () => {
    console.log(userAnswer);
    if(userAnswer === answer){
      let score = 100 * (1/replays);
      console.log(`Correct answer! score:${score}`);
    } else {
      console.log("Wrong");
    }
  }

  return (
    <div className='audio-player'>
      <div className="note">&#9833;</div>
      <div className="note">&#9834;</div>
      <div className="note">&#9835;</div>
      <div className="note">&#9836;</div>
      <h1>Replays: {replays}</h1>
      <audio src='./test.mp3' ref={audioReference}></audio>
      <div className="button-group">
        <button className="audio-btn" onClick={() => {
          setReplays(replays + 1);
          audioReference.current.pause();
          audioReference.current.currentTime = 0;
          audioReference.current.play();
        }}><FaRedo /> Replay</button>
        <input type='text' className='audio-player-input' onChange={(e) => setUserAnswer(e.target.value)}></input>
        <button className="audio-btn" onClick={calculateScore}><FaCheck /> Try Guess</button>
      </div>
    </div>
  )
}

export default AudioPlayer;

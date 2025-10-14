import { useState } from 'react';

function useRandomNumber() {
  const [randomNumber, setRandomNumber] = useState(0);

  const generateRandomNumber = () => {
    setRandomNumber(Math.floor(Math.random() * 100) + 1);
  };

  return [randomNumber, generateRandomNumber];
}

export default useRandomNumber;
import React from 'react';

const RandomComponent = ({ name, count = 0, onIncrement }) => {
  return (
    <div>
      <h1>Hello, {name}!</h1>
      <p>Count: {count}</p>
      <button onClick={onIncrement}>Increment</button>
    </div>
  );
};

export default RandomComponent;
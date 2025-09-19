import React, { useState } from 'react';

const Counter = ({ initialCount = 0 }) => {
  const [count, setCount] = useState(initialCount);

  const increment = () => {
    setCount(count + 1);
  };

  const decrement = () => {
    setCount(count - 1);
  };

  const reset = () => {
    setCount(0);
  };

  return (
    &lt;div data-testid="counter-component"&gt;
      &lt;h2&gt;Count: {count}&lt;/h2&gt;
      &lt;button data-testid="increment-button" onClick={increment}&gt;
        Increment
      &lt;/button&gt;
      &lt;button data-testid="decrement-button" onClick={decrement}&gt;
        Decrement
      &lt;/button&gt;
      &lt;button data-testid="reset-button" onClick={reset}&gt;
        Reset
      &lt;/button&gt;
    &lt;/div&gt;
  );
};

export default Counter;
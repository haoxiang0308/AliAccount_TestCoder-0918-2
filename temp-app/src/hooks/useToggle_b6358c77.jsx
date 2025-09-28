import { useState } from 'react';

// A custom hook that manages a toggleable state (true/false)
function useToggle(initialValue = false) {
  const [value, setValue] = useState(initialValue);

  const toggleValue = () => {
    setValue(currentValue => !currentValue);
  };

  return [value, toggleValue];
}

export default useToggle;
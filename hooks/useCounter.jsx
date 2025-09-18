import { useState } from 'react';

// 自定义Hook：用于管理简单的计数器状态
const useCounter = (initialValue = 0) => {
  const [count, setCount] = useState(initialValue);

  const increment = () => {
    setCount(count + 1);
  };

  const decrement = () => {
    setCount(count - 1);
  };

  const reset = () => {
    setCount(initialValue);
  };

  // 返回状态和操作函数
  return {
    count,
    increment,
    decrement,
    reset,
  };
};

export default useCounter;
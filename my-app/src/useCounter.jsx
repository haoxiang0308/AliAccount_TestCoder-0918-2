import { useState } from 'react';

// 自定义Hook：useCounter
// 接收一个初始值，默认为0
export const useCounter = (initialValue = 0) => {
  // 使用useState来管理计数器的值
  const [count, setCount] = useState(initialValue);

  // 定义增加计数的方法
  const increment = () => {
    setCount(prevCount => prevCount + 1);
  };

  // 定义减少计数的方法
  const decrement = () => {
    setCount(prevCount => prevCount - 1);
  };

  // 定义重置计数的方法
  const reset = () => {
    setCount(initialValue);
  };

  // 返回状态和操作方法
  return { count, increment, decrement, reset };
};
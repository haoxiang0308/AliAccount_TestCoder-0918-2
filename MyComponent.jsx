import React from 'react';

const MyComponent = ({ name, children }) => {
  return (
    <div className="my-component">
      <h1>Hello, {name}!</h1>
      {children && <div className="children">{children}</div>}
    </div>
  );
};

export default MyComponent;
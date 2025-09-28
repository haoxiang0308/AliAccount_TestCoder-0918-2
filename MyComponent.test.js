import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the name prop', () => {
    render(<MyComponent name="Alice" />);
    const headingElement = screen.getByText(/Hello, Alice!/i);
    expect(headingElement).toBeInTheDocument();
  });

  test('renders a list of items', () => {
    const testItems = ['Apple', 'Banana', 'Cherry'];
    render(<MyComponent name="Bob" items={testItems} />);
    
    testItems.forEach(item => {
      const itemElement = screen.getByText(item);
      expect(itemElement).toBeInTheDocument();
    });
  });

  test('renders no list items if items prop is empty', () => {
    render(<MyComponent name="Charlie" items={[]} />);
    const listItemElements = screen.queryAllByRole('listitem');
    expect(listItemElements).toHaveLength(0);
  });
});
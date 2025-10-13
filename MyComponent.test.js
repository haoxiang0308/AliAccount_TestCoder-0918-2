// This is a generated test file for MyComponent.jsx.
// It uses React Testing Library for rendering and querying.

import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom'; // For extended DOM matchers
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the name prop', () => {
    render(<MyComponent name="Alice" />);
    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
  });

  test('renders a list of items', () => {
    const items = ['Apple', 'Banana', 'Cherry'];
    render(<MyComponent name="Bob" items={items} />);
    
    // Check if all items are present
    items.forEach(item => {
      expect(screen.getByText(item)).toBeInTheDocument();
    });
  });

  test('renders correctly with an empty items list', () => {
    render(<MyComponent name="Charlie" items={[]} />);
    
    // The name should be present, but no list items should be.
    expect(screen.getByText(/Hello, Charlie!/i)).toBeInTheDocument();
    expect(screen.queryByRole('listitem')).not.toBeInTheDocument(); // Check for absence of list items
  });
});
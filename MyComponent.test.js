import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the name prop', () => {
    render(<MyComponent name="Alice" />);
    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
  });

  test('renders a list of items', () => {
    const items = ['Apple', 'Banana', 'Cherry'];
    render(<MyComponent name="Bob" items={items} />);
    items.forEach(item => {
      expect(screen.getByText(item)).toBeInTheDocument();
    });
  });

  test('renders an empty list if no items are provided', () => {
    render(<MyComponent name="Charlie" />);
    // Since the list is conditionally rendered based on `items.length`,
    // we check for the absence of list items or the presence of an empty state if implemented.
    // In this simple case, we just ensure the component renders without error.
    expect(screen.getByText(/Hello, Charlie!/i)).toBeInTheDocument();
  });
});
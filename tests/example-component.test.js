import React from 'react';
import { render, screen } from '@testing-library/react';
import ExampleComponent from './ExampleComponent';

describe('ExampleComponent', () => {
  test('renders the name prop', () => {
    render(<ExampleComponent name="Alice" />);
    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
  });

  test('renders a list of items', () => {
    const items = ['Apple', 'Banana', 'Cherry'];
    render(<ExampleComponent name="Bob" items={items} />);
    items.forEach(item => {
      expect(screen.getByText(item)).toBeInTheDocument();
    });
  });

  test('renders no list items if the items prop is empty', () => {
    render(<ExampleComponent name="Charlie" items={[]} />);
    expect(screen.queryByRole('listitem')).not.toBeInTheDocument();
  });
});
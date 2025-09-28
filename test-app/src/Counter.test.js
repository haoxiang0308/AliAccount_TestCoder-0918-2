import { render, screen, fireEvent } from '@testing-library/react';
import Counter from './Counter';

describe('Counter', () => {
  test('renders initial count and increments correctly', () => {
    render(<Counter />);

    // Check initial count
    expect(screen.getByText(/Count: 0/i)).toBeInTheDocument();

    // Click the increment button
    fireEvent.click(screen.getByRole('button', { name: /increment/i }));

    // Check updated count
    expect(screen.getByText(/Count: 1/i)).toBeInTheDocument();
  });
});
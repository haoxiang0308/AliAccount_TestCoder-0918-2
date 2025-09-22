import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import Counter from './Counter';

describe('Counter Component', () => {
  test('renders with initial count of 0', () => {
    render(<Counter />);
    expect(screen.getByText('Counter: 0')).toBeInTheDocument();
  });

  test('renders with provided initial count', () => {
    render(<Counter initialCount={5} />);
    expect(screen.getByText('Counter: 5')).toBeInTheDocument();
  });

  test('increments count when + button is clicked', async () => {
    render(<Counter />);
    const incrementButton = screen.getByText('+');
    const counterDisplay = screen.getByText('Counter: 0');
    
    fireEvent.click(incrementButton);
    expect(screen.getByText('Counter: 1')).toBeInTheDocument();
  });

  test('decrements count when - button is clicked', () => {
    render(<Counter />);
    const decrementButton = screen.getByText('-');
    const counterDisplay = screen.getByText('Counter: 0');
    
    fireEvent.click(decrementButton);
    expect(screen.getByText('Counter: -1')).toBeInTheDocument();
  });

  test('resets count when Reset button is clicked', () => {
    render(<Counter initialCount={5} />);
    const resetButton = screen.getByText('Reset');
    const incrementButton = screen.getByText('+');
    
    // First increment to change from initial value
    fireEvent.click(incrementButton);
    expect(screen.getByText('Counter: 6')).toBeInTheDocument();
    
    // Then reset
    fireEvent.click(resetButton);
    expect(screen.getByText('Counter: 0')).toBeInTheDocument();
  });
});
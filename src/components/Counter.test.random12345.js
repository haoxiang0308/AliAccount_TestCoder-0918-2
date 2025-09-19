import React from 'react';
import { render, fireEvent, screen } from '@testing-library/react';
import Counter from './Counter';

describe('Counter Component', () => {
  test('renders with initial count', () => {
    render(&lt;Counter initialCount={5} /&gt;);
    expect(screen.getByText('Count: 5')).toBeInTheDocument();
  });

  test('increments count when increment button is clicked', () => {
    render(&lt;Counter /&gt;);
    const incrementButton = screen.getByTestId('increment-button');
    const countDisplay = screen.getByText('Count: 0');
    
    fireEvent.click(incrementButton);
    expect(countDisplay).toHaveTextContent('Count: 1');
    
    fireEvent.click(incrementButton);
    expect(countDisplay).toHaveTextContent('Count: 2');
  });

  test('decrements count when decrement button is clicked', () => {
    render(&lt;Counter /&gt;);
    const decrementButton = screen.getByTestId('decrement-button');
    const countDisplay = screen.getByText('Count: 0');
    
    fireEvent.click(decrementButton);
    expect(countDisplay).toHaveTextContent('Count: -1');
  });

  test('resets count when reset button is clicked', () => {
    render(&lt;Counter initialCount={5} /&gt;);
    const incrementButton = screen.getByTestId('increment-button');
    const resetButton = screen.getByTestId('reset-button');
    const countDisplay = screen.getByText('Count: 5');
    
    // Increment first
    fireEvent.click(incrementButton);
    expect(countDisplay).toHaveTextContent('Count: 6');
    
    // Then reset
    fireEvent.click(resetButton);
    expect(countDisplay).toHaveTextContent('Count: 0');
  });

  test('has correct button labels', () => {
    render(&lt;Counter /&gt;);
    expect(screen.getByText('Increment')).toBeInTheDocument();
    expect(screen.getByText('Decrement')).toBeInTheDocument();
    expect(screen.getByText('Reset')).toBeInTheDocument();
  });
});
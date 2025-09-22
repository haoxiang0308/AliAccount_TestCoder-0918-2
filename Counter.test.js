import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import Counter from './Counter';

// Mock the useState hook to control state in tests
jest.mock('react', () => ({
  ...jest.requireActual('react'),
  useState: jest.fn(),
}));

describe('Counter Component', () => {
  let setCountMock;

  beforeEach(() => {
    setCountMock = jest.fn();
    // Mock useState to return a specific value and our setter mock
    React.useState.mockImplementation((initialValue) => [initialValue, setCountMock]);
  });

  afterEach(() => {
    jest.clearAllMocks();
  });

  test('renders with initial count', () => {
    render(<Counter initialCount={5} />);
    expect(screen.getByText('Counter: 5')).toBeInTheDocument();
  });

  test('increments count when + button is clicked', () => {
    render(<Counter initialCount={0} />);
    const incrementButton = screen.getByText('+');
    fireEvent.click(incrementButton);
    expect(setCountMock).toHaveBeenCalledWith(1);
  });

  test('decrements count when - button is clicked', () => {
    render(<Counter initialCount={0} />);
    const decrementButton = screen.getByText('-');
    fireEvent.click(decrementButton);
    expect(setCountMock).toHaveBeenCalledWith(-1);
  });

  test('resets count when Reset button is clicked', () => {
    render(<Counter initialCount={0} />);
    const resetButton = screen.getByText('Reset');
    fireEvent.click(resetButton);
    expect(setCountMock).toHaveBeenCalledWith(0);
  });
});
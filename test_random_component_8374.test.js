import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';
import RandomComponent from './RandomComponent';

describe('RandomComponent', () => {
  test('renders the component with initial props', () => {
    render(<RandomComponent name="TestUser" count={5} />);
    
    expect(screen.getByText(/Hello, TestUser!/i)).toBeInTheDocument();
    expect(screen.getByText(/Count: 5/i)).toBeInTheDocument();
  });

  test('calls onIncrement when button is clicked', () => {
    const mockIncrement = jest.fn();
    render(<RandomComponent name="TestUser" count={0} onIncrement={mockIncrement} />);
    
    const button = screen.getByText(/Increment/i);
    fireEvent.click(button);
    
    expect(mockIncrement).toHaveBeenCalledTimes(1);
  });

  test('displays default count when count prop is not provided', () => {
    render(<RandomComponent name="TestUser" />);
    
    expect(screen.getByText(/Count: 0/i)).toBeInTheDocument();
  });
});
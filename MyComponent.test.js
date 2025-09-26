import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyComponent from './MyComponent'; // Adjust the import path as needed

describe('MyComponent', () => {
  test('renders a welcome message', () => {
    render(<MyComponent />);
    const welcomeElement = screen.getByText(/welcome to my component/i);
    expect(welcomeElement).toBeInTheDocument();
  });

  test('has a specific class name', () => {
    render(<MyComponent />);
    const componentElement = screen.getByTestId('my-component');
    expect(componentElement).toHaveClass('my-component-class');
  });
});
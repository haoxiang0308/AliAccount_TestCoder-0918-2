import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

// Mock the React component for testing
jest.mock('./MyComponent', () => () => <div data-testid="mocked-component">Mocked MyComponent</div>);

describe('MyComponent', () => {
  it('renders without crashing', () => {
    render(<MyComponent />);
    const componentElement = screen.getByTestId('mocked-component');
    expect(componentElement).toBeInTheDocument();
  });

  it('displays the name prop', () => {
    const testName = 'John Doe';
    render(<MyComponent name={testName} />);
    const nameElement = screen.getByText(`Hello, ${testName}!`);
    expect(nameElement).toBeInTheDocument();
  });

  it('displays a list of items', () => {
    const testItems = ['Apple', 'Banana', 'Cherry'];
    render(<MyComponent name="User" items={testItems} />);
    
    testItems.forEach(item => {
      const itemElement = screen.getByText(item);
      expect(itemElement).toBeInTheDocument();
    });
  });
});
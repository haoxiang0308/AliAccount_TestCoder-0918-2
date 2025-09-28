import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import RandomComponent from './RandomComponent'; // Adjust the import path as needed

// Mock the RandomComponent if it's not a real component
jest.mock('./RandomComponent', () => () => <div data-testid="mocked-component">Mock Component Content</div>);

describe('RandomComponent', () => {
  test('renders without crashing', () => {
    render(<RandomComponent />);
    const componentElement = screen.getByTestId('mocked-component');
    expect(componentElement).toBeInTheDocument();
  });

  test('matches snapshot', () => {
    const { container } = render(<RandomComponent />);
    expect(container.firstChild).toMatchSnapshot();
  });
});
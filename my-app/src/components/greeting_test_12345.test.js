import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import Greeting from './Greeting';

describe('Greeting Component', () => {
  test('renders default greeting', () => {
    render(<Greeting />);
    const headingElement = screen.getByText(/hello, world!/i);
    expect(headingElement).toBeInTheDocument();
  });

  test('renders greeting with custom name', () => {
    render(<Greeting name="Alice" />);
    const headingElement = screen.getByText(/hello, alice!/i);
    expect(headingElement).toBeInTheDocument();
  });
});
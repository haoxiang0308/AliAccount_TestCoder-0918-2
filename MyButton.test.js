import { render, screen } from '@testing-library/react';
import userEvent from '@testing-library/user-event';
import MyButton from './MyButton'; // Adjust the import path as needed

describe('MyButton Component', () => {
  test('renders correctly with default props', () => {
    render(<MyButton />);
    const buttonElement = screen.getByRole('button');
    expect(buttonElement).toBeInTheDocument();
    expect(buttonElement).toHaveTextContent('Click me');
  });

  test('renders with custom text when label prop is provided', () => {
    render(<MyButton label="Submit" />);
    const buttonElement = screen.getByRole('button');
    expect(buttonElement).toHaveTextContent('Submit');
  });

  test('calls onClick handler when clicked', async () => {
    const user = userEvent.setup();
    const mockOnClick = jest.fn();
    render(<MyButton onClick={mockOnClick} />);
    const buttonElement = screen.getByRole('button');
    await user.click(buttonElement);
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });
});
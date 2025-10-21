import React from 'react';
import { render, screen } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders title correctly', () => {
    const title = 'Test Title';
    render(<SampleComponent title={title}>Child Content</SampleComponent>);
    
    expect(screen.getByText(title)).toBeInTheDocument();
  });

  test('renders children correctly', () => {
    const title = 'Another Title';
    const children = 'Child Content';
    render(<SampleComponent title={title}>{children}</SampleComponent>);
    
    expect(screen.getByText(children)).toBeInTheDocument();
  });

  test('has correct CSS class', () => {
    const title = 'Class Test';
    render(<SampleComponent title={title}>Content</SampleComponent>);
    
    const component = screen.getByText(title).parentElement;
    expect(component).toHaveClass('sample-component');
  });
});
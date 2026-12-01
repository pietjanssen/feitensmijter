import { render, screen } from '@testing-library/react';
import { expect, test } from 'vitest';
import App from './App';

test('renders the fact button', () => {
  render(<App/>);
  expect(screen.getByRole('button', { name: 'Smijt-een-feit!' })).toBeInTheDocument();
});

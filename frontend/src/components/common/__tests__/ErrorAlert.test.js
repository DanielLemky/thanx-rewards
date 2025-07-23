import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import ErrorAlert from '../ErrorAlert';

const mockOnDismiss = jest.fn();
const mockOnRetry = jest.fn();

describe('ErrorAlert', () => {
  beforeEach(() => {
    jest.clearAllMocks();
  });

  it('renders nothing when no error is provided', () => {
    const { container } = render(
      <ErrorAlert 
        error={null}
        onDismiss={mockOnDismiss}
      />
    );

    expect(container.firstChild).toBeNull();
  });

  it('renders error message when error is provided', () => {
    render(
      <ErrorAlert 
        error="Something went wrong"
        onDismiss={mockOnDismiss}
      />
    );

    expect(screen.getByText('Error:')).toBeInTheDocument();
    expect(screen.getByText('Something went wrong')).toBeInTheDocument();
  });

  it('calls onDismiss when dismiss button is clicked', () => {
    render(
      <ErrorAlert 
        error="Something went wrong"
        onDismiss={mockOnDismiss}
      />
    );

    const dismissButton = screen.getByText('×');
    fireEvent.click(dismissButton);

    expect(mockOnDismiss).toHaveBeenCalledTimes(1);
  });

  it('shows retry button when showRetry is true', () => {
    render(
      <ErrorAlert 
        error="Something went wrong"
        onDismiss={mockOnDismiss}
        showRetry={true}
        onRetry={mockOnRetry}
      />
    );

    const retryButton = screen.getByText('Retry');
    expect(retryButton).toBeInTheDocument();
  });

  it('calls onRetry when retry button is clicked', () => {
    render(
      <ErrorAlert 
        error="Something went wrong"
        onDismiss={mockOnDismiss}
        showRetry={true}
        onRetry={mockOnRetry}
      />
    );

    const retryButton = screen.getByText('Retry');
    fireEvent.click(retryButton);

    expect(mockOnRetry).toHaveBeenCalledTimes(1);
  });

  it('does not show retry button when showRetry is false', () => {
    render(
      <ErrorAlert 
        error="Something went wrong"
        onDismiss={mockOnDismiss}
        showRetry={false}
        onRetry={mockOnRetry}
      />
    );

    expect(screen.queryByText('Retry')).not.toBeInTheDocument();
  });
});
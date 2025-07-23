import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import RedemptionConfirmation from '../RedemptionConfirmation';

const mockReward = {
  id: 1,
  name: 'Coffee Gift Card',
  description: 'A $10 gift card for your favorite coffee shop',
  points_cost: 100
};

const mockUser = {
  id: 1,
  first_name: 'John',
  points_balance: 500
};

const mockOnConfirm = jest.fn();
const mockOnCancel = jest.fn();

describe('RedemptionConfirmation', () => {
  beforeEach(() => {
    jest.clearAllMocks();
  });

  it('renders nothing when no reward is provided', () => {
    const { container } = render(
      <RedemptionConfirmation 
        reward={null}
        user={mockUser}
        onConfirm={mockOnConfirm}
        onCancel={mockOnCancel}
      />
    );

    expect(container.firstChild).toBeNull();
  });

  it('renders confirmation modal when reward is provided', () => {
    render(
      <RedemptionConfirmation 
        reward={mockReward}
        user={mockUser}
        onConfirm={mockOnConfirm}
        onCancel={mockOnCancel}
      />
    );

    expect(screen.getByRole('heading', { name: 'Confirm Redemption' })).toBeInTheDocument();
    expect(screen.getByText('Coffee Gift Card')).toBeInTheDocument();
    expect(screen.getByText('A $10 gift card for your favorite coffee shop')).toBeInTheDocument();
  });

  it('displays correct points information', () => {
    render(
      <RedemptionConfirmation 
        reward={mockReward}
        user={mockUser}
        onConfirm={mockOnConfirm}
        onCancel={mockOnCancel}
      />
    );

    expect(screen.getByText('Points to redeem:')).toBeInTheDocument();
    expect(screen.getByText('100')).toBeInTheDocument();
    expect(screen.getByText('Current balance:')).toBeInTheDocument();
    expect(screen.getByText('500')).toBeInTheDocument();
    expect(screen.getByText('Balance after redemption:')).toBeInTheDocument();
    expect(screen.getByText('400')).toBeInTheDocument();
  });

  it('calls onConfirm when confirm button is clicked', () => {
    render(
      <RedemptionConfirmation 
        reward={mockReward}
        user={mockUser}
        onConfirm={mockOnConfirm}
        onCancel={mockOnCancel}
      />
    );

    const confirmButton = screen.getByRole('button', { name: 'Confirm Redemption' });
    fireEvent.click(confirmButton);

    expect(mockOnConfirm).toHaveBeenCalledTimes(1);
  });

  it('calls onCancel when cancel button is clicked', () => {
    render(
      <RedemptionConfirmation 
        reward={mockReward}
        user={mockUser}
        onConfirm={mockOnConfirm}
        onCancel={mockOnCancel}
      />
    );

    const cancelButton = screen.getByText('Cancel');
    fireEvent.click(cancelButton);

    expect(mockOnCancel).toHaveBeenCalledTimes(1);
  });
});
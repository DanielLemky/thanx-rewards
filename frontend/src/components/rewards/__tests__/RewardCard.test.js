import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import RewardCard from '../RewardCard';

const mockReward = {
  id: 1,
  name: 'Coffee Gift Card',
  description: 'A $10 gift card for your favorite coffee shop',
  points_cost: 100,
  sufficient_balance: true
};

const mockOnRedeem = jest.fn();

describe('RewardCard', () => {
  beforeEach(() => {
    jest.clearAllMocks();
  });

  it('renders reward information correctly', () => {
    render(
      <RewardCard 
        reward={mockReward} 
        onRedeem={mockOnRedeem}
        isLoading={false}
        isDisabled={false}
      />
    );

    expect(screen.getByText('Coffee Gift Card')).toBeInTheDocument();
    expect(screen.getByText('A $10 gift card for your favorite coffee shop')).toBeInTheDocument();
    expect(screen.getByText('100 points')).toBeInTheDocument();
  });

  it('shows redeem button when user has sufficient balance', () => {
    render(
      <RewardCard 
        reward={mockReward} 
        onRedeem={mockOnRedeem}
        isLoading={false}
        isDisabled={false}
      />
    );

    const redeemButton = screen.getByText('Redeem');
    expect(redeemButton).toBeInTheDocument();
    expect(redeemButton).toBeEnabled();
  });

  it('shows insufficient points button when user lacks balance', () => {
    const insufficientReward = { ...mockReward, sufficient_balance: false };
    
    render(
      <RewardCard 
        reward={insufficientReward} 
        onRedeem={mockOnRedeem}
        isLoading={false}
        isDisabled={false}
      />
    );

    const button = screen.getByText('Insufficient Points');
    expect(button).toBeInTheDocument();
    expect(button).toBeDisabled();
  });

  it('shows redeeming state when loading', () => {
    render(
      <RewardCard 
        reward={mockReward} 
        onRedeem={mockOnRedeem}
        isLoading={true}
        isDisabled={false}
      />
    );

    expect(screen.getByText('Redeeming...')).toBeInTheDocument();
  });

  it('calls onRedeem when redeem button is clicked', () => {
    render(
      <RewardCard 
        reward={mockReward} 
        onRedeem={mockOnRedeem}
        isLoading={false}
        isDisabled={false}
      />
    );

    const redeemButton = screen.getByText('Redeem');
    fireEvent.click(redeemButton);

    expect(mockOnRedeem).toHaveBeenCalledWith(mockReward);
    expect(mockOnRedeem).toHaveBeenCalledTimes(1);
  });

  it('disables button when disabled prop is true', () => {
    render(
      <RewardCard 
        reward={mockReward} 
        onRedeem={mockOnRedeem}
        isLoading={false}
        isDisabled={true}
      />
    );

    const redeemButton = screen.getByText('Redeem');
    expect(redeemButton).toBeDisabled();
  });
});
import React from 'react';
import RewardCard from './RewardCard';
import './RewardsList.css';

const RewardsList = ({ rewards, onRedeemClick, isLoading }) => {
  if (!rewards || rewards.length === 0) {
    return (
      <div className="rewards-list__empty">
        <h3>No rewards available</h3>
        <p>Check back later for new rewards!</p>
      </div>
    );
  }

  return (
    <div>
      <h2 className="rewards-list__title">Available Rewards</h2>
      <div className="rewards-list__grid">
        {rewards.map((reward) => (
          <RewardCard
            key={reward.id}
            reward={reward}
            onRedeem={onRedeemClick}
            isLoading={isLoading}
            isDisabled={isLoading}
          />
        ))}
      </div>
    </div>
  );
};

export default RewardsList;
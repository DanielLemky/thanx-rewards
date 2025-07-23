import React from 'react';
import RewardCard from './RewardCard';

const RewardsList = ({ rewards, onRedeemClick, isLoading }) => {
  if (!rewards || rewards.length === 0) {
    return (
      <div style={{ textAlign: 'center', padding: '40px', color: '#666' }}>
        <h3>No rewards available</h3>
        <p>Check back later for new rewards!</p>
      </div>
    );
  }

  return (
    <div>
      <h2 style={{ marginBottom: '20px', color: '#333' }}>Available Rewards</h2>
      <div style={{ 
        display: 'grid', 
        gap: '20px',
        gridTemplateColumns: 'repeat(auto-fill, minmax(300px, 1fr))'
      }}>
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
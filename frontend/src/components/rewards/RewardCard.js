import React from 'react';
import './RewardCard.css';

const RewardCard = ({ reward, onRedeem, isLoading, isDisabled }) => {
  const canRedeem = reward.sufficient_balance && !isLoading && !isDisabled;
  
  return (
    <div className="reward-card">
      <h3 className="reward-card__title">
        {reward.name}
      </h3>
      <p className="reward-card__description">
        {reward.description}
      </p>
      <div className="reward-card__footer">
        <span className="reward-card__cost">
          {reward.points_cost} points
        </span>
        <button
          onClick={() => onRedeem(reward)}
          disabled={!canRedeem}
          className={`reward-card__button ${
            canRedeem ? 'reward-card__button--enabled' : 'reward-card__button--disabled'
          }`}
        >
          {isLoading ? 'Redeeming...' : 
           reward.sufficient_balance ? 'Redeem' : 'Insufficient Points'}
        </button>
      </div>
    </div>
  );
};

export default RewardCard;
import React from 'react';
import './RedemptionHistoryItem.css';

const RedemptionHistoryItem = ({ redemption, formatDate }) => {
  return (
    <div className="redemption-history-item">
      <div className="redemption-history-item__content">
        <div className="redemption-history-item__info">
          <h4>{redemption.reward.name}</h4>
          <p className="redemption-history-item__description">
            {redemption.reward.description}
          </p>
        </div>
        <div className="redemption-history-item__details">
          <div className="redemption-history-item__points">
            -{redemption.points_spent} points
          </div>
          <div className="redemption-history-item__date">
            {formatDate(redemption.redeemed_at)}
          </div>
        </div>
      </div>
    </div>
  );
};

export default RedemptionHistoryItem;
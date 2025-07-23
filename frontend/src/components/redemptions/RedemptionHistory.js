import React from 'react';
import RedemptionHistoryItem from './RedemptionHistoryItem';
import './RedemptionHistory.css';

const RedemptionHistory = ({ redemptions }) => {
  const formatDate = (dateString) => {
    return new Date(dateString).toLocaleDateString('en-US', {
      year: 'numeric',
      month: 'short',
      day: 'numeric',
      hour: '2-digit',
      minute: '2-digit'
    });
  };

  return (
    <div>
      <h2 className="redemption-history__title">Redemption History</h2>
      {redemptions.length === 0 ? (
        <div className="redemption-history__empty">
          <h3>No redemptions yet</h3>
          <p>Start redeeming rewards to see your history here!</p>
        </div>
      ) : (
        <div className="redemption-history__grid">
          {redemptions.map((redemption) => (
            <RedemptionHistoryItem
              key={redemption.id}
              redemption={redemption}
              formatDate={formatDate}
            />
          ))}
        </div>
      )}
    </div>
  );
};

export default RedemptionHistory;
import React from 'react';
import RedemptionHistoryItem from './RedemptionHistoryItem';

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
      <h2 style={{ marginBottom: '20px', color: '#333' }}>Redemption History</h2>
      {redemptions.length === 0 ? (
        <div style={{ 
          textAlign: 'center', 
          padding: '40px', 
          color: '#666',
          backgroundColor: '#f8f9fa',
          borderRadius: '8px'
        }}>
          <h3 style={{ margin: '0 0 10px 0' }}>No redemptions yet</h3>
          <p style={{ margin: 0 }}>Start redeeming rewards to see your history here!</p>
        </div>
      ) : (
        <div style={{ display: 'grid', gap: '15px' }}>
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
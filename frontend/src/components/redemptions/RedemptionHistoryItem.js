import React from 'react';

const RedemptionHistoryItem = ({ redemption, formatDate }) => {
  return (
    <div style={{ 
      border: '1px solid #e9ecef', 
      padding: '15px', 
      borderRadius: '8px',
      backgroundColor: '#f8f9fa'
    }}>
      <div style={{ 
        display: 'flex', 
        justifyContent: 'space-between', 
        alignItems: 'center' 
      }}>
        <div>
          <h4 style={{ margin: '0 0 5px 0', color: '#333' }}>
            {redemption.reward.name}
          </h4>
          <p style={{ 
            margin: '5px 0', 
            color: '#666', 
            fontSize: '14px',
            lineHeight: '1.4'
          }}>
            {redemption.reward.description}
          </p>
        </div>
        <div style={{ textAlign: 'right', minWidth: '120px' }}>
          <div style={{ 
            fontWeight: 'bold', 
            color: '#dc3545',
            fontSize: '16px'
          }}>
            -{redemption.points_spent} points
          </div>
          <div style={{ 
            fontSize: '12px', 
            color: '#6c757d',
            marginTop: '4px'
          }}>
            {formatDate(redemption.redeemed_at)}
          </div>
        </div>
      </div>
    </div>
  );
};

export default RedemptionHistoryItem;
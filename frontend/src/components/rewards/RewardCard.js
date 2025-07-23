import React from 'react';

const RewardCard = ({ reward, onRedeem, isLoading, isDisabled }) => {
  const canRedeem = reward.sufficient_balance && !isLoading && !isDisabled;
  
  return (
    <div style={{ 
      border: '1px solid #ddd', 
      padding: '20px', 
      borderRadius: '8px',
      backgroundColor: '#fff',
      boxShadow: '0 2px 4px rgba(0,0,0,0.1)'
    }}>
      <h3 style={{ margin: '0 0 10px 0', color: '#333' }}>
        {reward.name}
      </h3>
      <p style={{ margin: '0 0 15px 0', color: '#666', lineHeight: '1.4' }}>
        {reward.description}
      </p>
      <div style={{ 
        display: 'flex', 
        justifyContent: 'space-between', 
        alignItems: 'center', 
        marginTop: '15px' 
      }}>
        <span style={{ 
          fontSize: '16px', 
          fontWeight: 'bold',
          color: '#007bff'
        }}>
          {reward.points_cost} points
        </span>
        <button
          onClick={() => onRedeem(reward)}
          disabled={!canRedeem}
          style={{
            padding: '8px 16px',
            backgroundColor: canRedeem ? '#28a745' : '#6c757d',
            color: 'white',
            border: 'none',
            cursor: canRedeem ? 'pointer' : 'not-allowed',
            borderRadius: '4px',
            fontSize: '14px',
            fontWeight: '500'
          }}
        >
          {isLoading ? 'Redeeming...' : 
           reward.sufficient_balance ? 'Redeem' : 'Insufficient Points'}
        </button>
      </div>
    </div>
  );
};

export default RewardCard;
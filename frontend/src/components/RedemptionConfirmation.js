import React from 'react';

const RedemptionConfirmation = ({ reward, user, onConfirm, onCancel }) => {
  if (!reward) return null;

  return (
    <div style={{
      position: 'fixed',
      top: 0,
      left: 0,
      right: 0,
      bottom: 0,
      backgroundColor: 'rgba(0, 0, 0, 0.5)',
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      zIndex: 1000
    }}>
      <div style={{
        backgroundColor: 'white',
        padding: '30px',
        borderRadius: '8px',
        maxWidth: '500px',
        width: '90%',
        boxShadow: '0 4px 6px rgba(0, 0, 0, 0.1)'
      }}>
        <h2 style={{ marginTop: 0, marginBottom: '20px', color: '#333' }}>
          Confirm Redemption
        </h2>
        
        <div style={{ marginBottom: '25px' }}>
          <h3 style={{ margin: '0 0 10px 0', color: '#007bff' }}>
            {reward.name}
          </h3>
          <p style={{ margin: '0 0 15px 0', color: '#666' }}>
            {reward.description}
          </p>
          
          <div style={{ 
            backgroundColor: '#f8f9fa', 
            padding: '15px', 
            borderRadius: '4px',
            border: '1px solid #e9ecef'
          }}>
            <div style={{ marginBottom: '10px' }}>
              <strong>Points to redeem:</strong> {reward.points_cost}
            </div>
            <div style={{ marginBottom: '10px' }}>
              <strong>Current balance:</strong> {user.points_balance}
            </div>
            <div>
              <strong>Balance after redemption:</strong> {user.points_balance - reward.points_cost}
            </div>
          </div>
        </div>

        <div style={{ display: 'flex', gap: '10px', justifyContent: 'flex-end' }}>
          <button
            onClick={onCancel}
            style={{
              padding: '10px 20px',
              border: '1px solid #6c757d',
              backgroundColor: 'white',
              color: '#6c757d',
              cursor: 'pointer',
              borderRadius: '4px'
            }}
          >
            Cancel
          </button>
          <button
            onClick={onConfirm}
            style={{
              padding: '10px 20px',
              backgroundColor: '#28a745',
              color: 'white',
              border: 'none',
              cursor: 'pointer',
              borderRadius: '4px'
            }}
          >
            Confirm Redemption
          </button>
        </div>
      </div>
    </div>
  );
};

export default RedemptionConfirmation;
import React from 'react';

const UserHeader = ({ user, onLogout }) => {
  return (
    <div style={{ 
      display: 'flex', 
      justifyContent: 'space-between', 
      alignItems: 'center', 
      marginBottom: '30px',
      padding: '20px',
      backgroundColor: '#f8f9fa',
      borderRadius: '8px',
      border: '1px solid #e9ecef'
    }}>
      <div>
        <h1 style={{ margin: '0 0 10px 0', color: '#333' }}>
          Welcome, {user.first_name}!
        </h1>
        <div style={{ 
          fontSize: '18px', 
          color: '#007bff',
          backgroundColor: '#fff',
          padding: '8px 12px',
          borderRadius: '6px',
          border: '1px solid #007bff',
          display: 'inline-block'
        }}>
          <strong>Points Balance: {user.points_balance}</strong>
        </div>
      </div>
      <button 
        onClick={onLogout}
        style={{ 
          padding: '10px 20px', 
          backgroundColor: '#dc3545', 
          color: 'white', 
          border: 'none', 
          cursor: 'pointer',
          borderRadius: '4px',
          fontSize: '14px',
          fontWeight: '500'
        }}
      >
        Logout
      </button>
    </div>
  );
};

export default UserHeader;
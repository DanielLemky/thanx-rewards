import React from 'react';
import './UserHeader.css';

const UserHeader = ({ user, onLogout }) => {
  return (
    <div className="user-header">
      <div className="user-header__info">
        <h1>Welcome, {user.first_name}!</h1>
        <div className="user-header__points-balance">
          <strong>Points Balance: {user.points_balance}</strong>
        </div>
      </div>
      <button
        onClick={onLogout}
        className="user-header__logout-btn"
      >
        Logout
      </button>
    </div>
  );
};

export default UserHeader;

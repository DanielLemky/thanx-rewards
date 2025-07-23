import React, { useState, useEffect } from 'react';
import apiService from '../services/api';
import RedemptionConfirmation from './RedemptionConfirmation';

const Dashboard = ({ user, onLogout }) => {
  const [rewards, setRewards] = useState([]);
  const [redemptions, setRedemptions] = useState([]);
  const [currentUser, setCurrentUser] = useState(user);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');
  const [activeTab, setActiveTab] = useState('rewards');
  const [confirmationReward, setConfirmationReward] = useState(null);

  useEffect(() => {
    loadData();
  }, []);

  const loadData = async () => {
    try {
      const [rewardsData, redemptionsData, userData] = await Promise.all([
        apiService.getRewards(),
        apiService.getRedemptions(),
        apiService.getCurrentUser()
      ]);
      setRewards(rewardsData);
      setRedemptions(redemptionsData);
      setCurrentUser(userData);
    } catch (error) {
      setError('Failed to load data');
    }
  };

  const handleRedeemClick = (reward) => {
    setConfirmationReward(reward);
  };

  const handleConfirmRedeem = async () => {
    if (!confirmationReward) return;
    
    setLoading(true);
    setError('');

    try {
      await apiService.redeemReward(confirmationReward.id);
      await loadData();
      setConfirmationReward(null);
      setError('');
    } catch (error) {
      setError(error.message);
    } finally {
      setLoading(false);
    }
  };

  const handleCancelRedeem = () => {
    setConfirmationReward(null);
  };

  const formatDate = (dateString) => {
    return new Date(dateString).toLocaleDateString();
  };

  return (
    <div style={{ maxWidth: '800px', margin: '20px auto', padding: '20px' }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '30px' }}>
        <div>
          <h1>Welcome, {currentUser.first_name}!</h1>
          <p style={{ fontSize: '18px', color: '#007bff' }}>
            Points Balance: <strong>{currentUser.points_balance}</strong>
          </p>
        </div>
        <button 
          onClick={onLogout}
          style={{ padding: '8px 16px', backgroundColor: '#dc3545', color: 'white', border: 'none', cursor: 'pointer' }}
        >
          Logout
        </button>
      </div>

      <div style={{ borderBottom: '1px solid #ddd', marginBottom: '20px' }}>
        <button
          onClick={() => setActiveTab('rewards')}
          style={{
            padding: '10px 20px',
            border: 'none',
            backgroundColor: activeTab === 'rewards' ? '#007bff' : 'transparent',
            color: activeTab === 'rewards' ? 'white' : '#007bff',
            cursor: 'pointer',
            marginRight: '10px'
          }}
        >
          Available Rewards
        </button>
        <button
          onClick={() => setActiveTab('history')}
          style={{
            padding: '10px 20px',
            border: 'none',
            backgroundColor: activeTab === 'history' ? '#007bff' : 'transparent',
            color: activeTab === 'history' ? 'white' : '#007bff',
            cursor: 'pointer'
          }}
        >
          Redemption History
        </button>
      </div>

      {error && (
        <div style={{ backgroundColor: '#f8d7da', color: '#721c24', padding: '10px', marginBottom: '20px', borderRadius: '4px' }}>
          {error}
        </div>
      )}

      {activeTab === 'rewards' && (
        <div>
          <h2>Available Rewards</h2>
          <div style={{ display: 'grid', gap: '20px' }}>
            {rewards.map((reward) => (
              <div key={reward.id} style={{ border: '1px solid #ddd', padding: '20px', borderRadius: '8px' }}>
                <h3>{reward.name}</h3>
                <p>{reward.description}</p>
                <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginTop: '15px' }}>
                  <span style={{ fontSize: '16px', fontWeight: 'bold' }}>
                    {reward.points_cost} points
                  </span>
                  <button
                    onClick={() => handleRedeemClick(reward)}
                    disabled={!reward.sufficient_balance || loading}
                    style={{
                      padding: '8px 16px',
                      backgroundColor: reward.sufficient_balance ? '#28a745' : '#6c757d',
                      color: 'white',
                      border: 'none',
                      cursor: reward.sufficient_balance ? 'pointer' : 'not-allowed',
                      borderRadius: '4px'
                    }}
                  >
                    {loading ? 'Redeeming...' : reward.sufficient_balance ? 'Redeem' : 'Insufficient Points'}
                  </button>
                </div>
              </div>
            ))}
          </div>
        </div>
      )}

      {activeTab === 'history' && (
        <div>
          <h2>Redemption History</h2>
          {redemptions.length === 0 ? (
            <p>No redemptions yet.</p>
          ) : (
            <div style={{ display: 'grid', gap: '15px' }}>
              {redemptions.map((redemption) => (
                <div key={redemption.id} style={{ border: '1px solid #ddd', padding: '15px', borderRadius: '8px' }}>
                  <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                    <div>
                      <h4>{redemption.reward.name}</h4>
                      <p style={{ margin: '5px 0', color: '#666' }}>{redemption.reward.description}</p>
                    </div>
                    <div style={{ textAlign: 'right' }}>
                      <div style={{ fontWeight: 'bold' }}>{redemption.points_spent} points</div>
                      <div style={{ fontSize: '14px', color: '#666' }}>
                        {formatDate(redemption.redeemed_at)}
                      </div>
                    </div>
                  </div>
                </div>
              ))}
            </div>
          )}
        </div>
      )}

      <RedemptionConfirmation
        reward={confirmationReward}
        user={currentUser}
        onConfirm={handleConfirmRedeem}
        onCancel={handleCancelRedeem}
      />
    </div>
  );
};

export default Dashboard;

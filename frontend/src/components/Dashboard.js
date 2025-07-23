import React, { useState, useEffect } from 'react';
import apiService from '../services/api';
import RedemptionConfirmation from './RedemptionConfirmation';
import UserHeader from './common/UserHeader';
import TabNavigation from './common/TabNavigation';
import ErrorAlert from './common/ErrorAlert';
import LoadingSpinner from './common/LoadingSpinner';
import RewardsList from './rewards/RewardsList';
import RedemptionHistory from './redemptions/RedemptionHistory';

const Dashboard = ({ user, onLogout }) => {
  const [rewardsData, setRewardsData] = useState([]);
  const [redemptionsData, setRedemptionsData] = useState([]);
  const [currentUser, setCurrentUser] = useState(user);
  const [isLoading, setIsLoading] = useState(false);
  const [isInitialLoading, setIsInitialLoading] = useState(true);
  const [errorMessage, setErrorMessage] = useState('');
  const [activeTab, setActiveTab] = useState('rewards');
  const [confirmationReward, setConfirmationReward] = useState(null);

  useEffect(() => {
    loadInitialData();
  }, []);

  const loadInitialData = async () => {
    setIsInitialLoading(true);
    setErrorMessage('');

    try {
      const [rewards, redemptions, userData] = await Promise.all([
        apiService.getRewards(),
        apiService.getRedemptions(),
        apiService.getCurrentUser()
      ]);

      setRewardsData(rewards);
      setRedemptionsData(redemptions);
      setCurrentUser(userData);
    } catch (error) {
      setErrorMessage('Failed to load data. Please try again.');
      console.error('Failed to load initial data:', error);
    } finally {
      setIsInitialLoading(false);
    }
  };

  const refreshData = async () => {
    try {
      const [rewards, redemptions, userData] = await Promise.all([
        apiService.getRewards(),
        apiService.getRedemptions(),
        apiService.getCurrentUser()
      ]);

      setRewardsData(rewards);
      setRedemptionsData(redemptions);
      setCurrentUser(userData);
      setErrorMessage('');
    } catch (error) {
      setErrorMessage('Failed to refresh data');
      console.error('Failed to refresh data:', error);
    }
  };

  const handleRedeemClick = (reward) => {
    setConfirmationReward(reward);
  };

  const handleConfirmRedemption = async () => {
    if (!confirmationReward) return;

    setIsLoading(true);
    setErrorMessage('');

    try {
      await apiService.redeemReward(confirmationReward.id);
      await refreshData();
      setConfirmationReward(null);
    } catch (error) {
      setErrorMessage(error.message || 'Failed to redeem reward');
      console.error('Redemption failed:', error);
    } finally {
      setIsLoading(false);
    }
  };

  const handleCancelRedemption = () => {
    setConfirmationReward(null);
  };

  const handleDismissError = () => {
    setErrorMessage('');
  };

  const handleRetryLoadData = () => {
    if (isInitialLoading) {
      loadInitialData();
    } else {
      refreshData();
    }
  };

  if (isInitialLoading) {
    return <LoadingSpinner message="Loading your rewards dashboard..." size="large" />;
  }

  return (
    <div style={{ maxWidth: '1200px', margin: '20px auto', padding: '20px' }}>
      <UserHeader user={currentUser} onLogout={onLogout} />

      <ErrorAlert
        error={errorMessage}
        onDismiss={handleDismissError}
        showRetry={true}
        onRetry={handleRetryLoadData}
      />

      <TabNavigation
        activeTab={activeTab}
        onTabChange={setActiveTab}
      />

      {activeTab === 'rewards' && (
        <RewardsList
          rewards={rewardsData}
          onRedeemClick={handleRedeemClick}
          isLoading={isLoading}
        />
      )}

      {activeTab === 'history' && (
        <RedemptionHistory redemptions={redemptionsData} />
      )}

      <RedemptionConfirmation
        reward={confirmationReward}
        user={currentUser}
        onConfirm={handleConfirmRedemption}
        onCancel={handleCancelRedemption}
      />
    </div>
  );
};

export default Dashboard;
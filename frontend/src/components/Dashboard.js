import React, { useState, useEffect } from 'react';
import apiService from '../services/api';
import RedemptionConfirmation from './RedemptionConfirmation';
import UserHeader from './common/UserHeader';
import TabNavigation from './common/TabNavigation';
import ErrorAlert from './common/ErrorAlert';
import LoadingSpinner from './common/LoadingSpinner';
import RewardsList from './rewards/RewardsList';
import RedemptionHistory from './redemptions/RedemptionHistory';
import './Dashboard.css';

const Dashboard = ({ user, onLogout }) => {
  const [rewardsData, setRewardsData] = useState([]);
  const [redemptionsData, setRedemptionsData] = useState([]);
  const [currentUser, setCurrentUser] = useState(user);
  const [isLoading, setIsLoading] = useState(false);
  const [isInitialLoading, setIsInitialLoading] = useState(true);
  const [errorMessage, setErrorMessage] = useState('');
  const [activeTab, setActiveTab] = useState('rewards');
  const [confirmationReward, setConfirmationReward] = useState(null);
  const [redemptionStatus, setRedemptionStatus] = useState(null);
  const [redemptionError, setRedemptionError] = useState('');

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
    setRedemptionStatus(null);
    setRedemptionError('');
  };

  const handleConfirmRedemption = async () => {
    if (!confirmationReward) return;

    setIsLoading(true);
    setRedemptionStatus('loading');
    setRedemptionError('');
    setErrorMessage('');

    try {
      await apiService.redeemReward(confirmationReward.id);
      await refreshData();
      setRedemptionStatus('success');
    } catch (error) {
      setRedemptionStatus('error');
      setRedemptionError(error.message || 'Failed to redeem reward');
      console.error('Redemption failed:', error);
    } finally {
      setIsLoading(false);
    }
  };

  const handleCancelRedemption = () => {
    setConfirmationReward(null);
    setRedemptionStatus(null);
    setRedemptionError('');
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
    <div className="dashboard">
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
        status={redemptionStatus}
        isLoading={isLoading}
        errorMessage={redemptionError}
      />
    </div>
  );
};

export default Dashboard;
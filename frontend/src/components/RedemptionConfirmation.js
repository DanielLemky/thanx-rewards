import React from 'react';
import './RedemptionConfirmation.css';

const RedemptionConfirmation = ({ reward, user, onConfirm, onCancel, status, isLoading, errorMessage }) => {
  if (!reward) return null;

  const renderContent = () => {
    if (status === 'success') {
      return (
        <div className="redemption-confirmation__content">
          <div className="redemption-confirmation__status redemption-confirmation__status--success">
            <h3>✓ Redemption Successful!</h3>
            <p>Your reward "{reward.name}" has been redeemed successfully.</p>
          </div>
        </div>
      );
    }

    if (status === 'error') {
      return (
        <div className="redemption-confirmation__content">
          <div className="redemption-confirmation__status redemption-confirmation__status--error">
            <h3>✗ Redemption Failed</h3>
            <p>{errorMessage || 'An error occurred while processing your redemption.'}</p>
          </div>
        </div>
      );
    }

    if (isLoading) {
      return (
        <div className="redemption-confirmation__content">
          <div className="redemption-confirmation__status redemption-confirmation__status--loading">
            <h3>Processing Redemption...</h3>
            <p>Please wait while we process your redemption.</p>
          </div>
        </div>
      );
    }

    // Default confirmation view
    return (
      <div className="redemption-confirmation__content">
        <h3 className="redemption-confirmation__reward-name">
          {reward.name}
        </h3>
        <p className="redemption-confirmation__reward-description">
          {reward.description}
        </p>

        <div className="redemption-confirmation__details">
          <div className="redemption-confirmation__detail-row">
            <strong>Points to redeem:</strong> {reward.points_cost}
          </div>
          <div className="redemption-confirmation__detail-row">
            <strong>Current balance:</strong> {user.points_balance}
          </div>
          <div className="redemption-confirmation__detail-row">
            <strong>Balance after redemption:</strong> {user.points_balance - reward.points_cost}
          </div>
        </div>
      </div>
    );
  };

  const renderActions = () => {
    if (status === 'success' || status === 'error') {
      return (
        <div className="redemption-confirmation__actions">
          <button
            onClick={onCancel}
            className="redemption-confirmation__ok-btn"
          >
            OK
          </button>
        </div>
      );
    }

    if (isLoading) {
      return null;
    }

    return (
      <div className="redemption-confirmation__actions">
        <button
          onClick={onCancel}
          className="redemption-confirmation__cancel-btn"
        >
          Cancel
        </button>
        <button
          onClick={onConfirm}
          className="redemption-confirmation__confirm-btn"
        >
          Confirm Redemption
        </button>
      </div>
    );
  };

  const getTitle = () => {
    if (status === 'success') return 'Redemption Complete';
    if (status === 'error') return 'Redemption Failed';
    if (isLoading) return 'Processing...';
    return 'Confirm Redemption';
  };

  return (
    <div className="redemption-confirmation">
      <div className="redemption-confirmation__modal">
        <h2 className="redemption-confirmation__title">
          {getTitle()}
        </h2>

        {renderContent()}
        {renderActions()}
      </div>
    </div>
  );
};

export default RedemptionConfirmation;
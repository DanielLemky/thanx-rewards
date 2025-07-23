import React from 'react';
import './RedemptionConfirmation.css';

const RedemptionConfirmation = ({ reward, user, onConfirm, onCancel }) => {
  if (!reward) return null;

  return (
    <div className="redemption-confirmation">
      <div className="redemption-confirmation__modal">
        <h2 className="redemption-confirmation__title">
          Confirm Redemption
        </h2>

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
      </div>
    </div>
  );
};

export default RedemptionConfirmation;
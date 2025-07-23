import React from 'react';
import './ErrorAlert.css';

const ErrorAlert = ({ error, onDismiss, showRetry = false, onRetry }) => {
  if (!error) return null;

  return (
    <div className="error-alert">
      <div className="error-alert__message">
        <strong>Error:</strong> {error}
      </div>
      <div className="error-alert__actions">
        {showRetry && onRetry && (
          <button
            onClick={onRetry}
            className="error-alert__retry-btn"
          >
            Retry
          </button>
        )}
        {onDismiss && (
          <button
            onClick={onDismiss}
            className="error-alert__dismiss-btn"
          >
            ×
          </button>
        )}
      </div>
    </div>
  );
};

export default ErrorAlert;
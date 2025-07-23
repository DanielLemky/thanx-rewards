import React from 'react';

const ErrorAlert = ({ error, onDismiss, showRetry = false, onRetry }) => {
  if (!error) return null;

  return (
    <div style={{
      backgroundColor: '#f8d7da',
      color: '#721c24',
      padding: '15px',
      marginBottom: '20px',
      borderRadius: '4px',
      border: '1px solid #f5c6cb',
      display: 'flex',
      justifyContent: 'space-between',
      alignItems: 'center'
    }}>
      <div style={{ flex: 1 }}>
        <strong>Error:</strong> {error}
      </div>
      <div style={{ display: 'flex', gap: '10px', marginLeft: '15px' }}>
        {showRetry && onRetry && (
          <button
            onClick={onRetry}
            style={{
              padding: '4px 8px',
              backgroundColor: '#721c24',
              color: 'white',
              border: 'none',
              borderRadius: '3px',
              cursor: 'pointer',
              fontSize: '12px'
            }}
          >
            Retry
          </button>
        )}
        {onDismiss && (
          <button
            onClick={onDismiss}
            style={{
              padding: '4px 8px',
              backgroundColor: 'transparent',
              color: '#721c24',
              border: '1px solid #721c24',
              borderRadius: '3px',
              cursor: 'pointer',
              fontSize: '12px'
            }}
          >
            ×
          </button>
        )}
      </div>
    </div>
  );
};

export default ErrorAlert;
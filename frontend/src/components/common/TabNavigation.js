import React from 'react';

const TabNavigation = ({ activeTab, onTabChange }) => {
  const tabs = [
    { id: 'rewards', label: 'Available Rewards' },
    { id: 'history', label: 'Redemption History' }
  ];

  return (
    <div style={{ 
      borderBottom: '2px solid #e9ecef', 
      marginBottom: '30px',
      backgroundColor: '#fff'
    }}>
      {tabs.map((tab) => (
        <button
          key={tab.id}
          onClick={() => onTabChange(tab.id)}
          style={{
            padding: '12px 24px',
            border: 'none',
            backgroundColor: activeTab === tab.id ? '#007bff' : 'transparent',
            color: activeTab === tab.id ? 'white' : '#007bff',
            cursor: 'pointer',
            marginRight: '2px',
            borderTopLeftRadius: '6px',
            borderTopRightRadius: '6px',
            fontSize: '14px',
            fontWeight: '500',
            borderBottom: activeTab === tab.id ? '2px solid #007bff' : '2px solid transparent',
            transition: 'all 0.2s ease'
          }}
        >
          {tab.label}
        </button>
      ))}
    </div>
  );
};

export default TabNavigation;
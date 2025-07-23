import React from 'react';
import './TabNavigation.css';

const TabNavigation = ({ activeTab, onTabChange }) => {
  const tabs = [
    { id: 'rewards', label: 'Available Rewards' },
    { id: 'history', label: 'Redemption History' }
  ];

  return (
    <div className="tab-navigation">
      {tabs.map((tab) => (
        <button
          key={tab.id}
          onClick={() => onTabChange(tab.id)}
          className={`tab-navigation__button ${
            activeTab === tab.id
              ? 'tab-navigation__button--active'
              : 'tab-navigation__button--inactive'
          }`}
        >
          {tab.label}
        </button>
      ))}
    </div>
  );
};

export default TabNavigation;

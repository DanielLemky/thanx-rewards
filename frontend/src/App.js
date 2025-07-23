import React, { useState, useEffect } from 'react';
import Login from './components/Login';
import Dashboard from './components/Dashboard';
import ErrorBoundary from './components/common/ErrorBoundary';
import LoadingSpinner from './components/common/LoadingSpinner';
import apiService from './services/api';

function App() {
  const [user, setUser] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    checkAuthStatus();
  }, []);

  const checkAuthStatus = async () => {
    try {
      if (apiService.token) {
        const userData = await apiService.getCurrentUser();
        setUser(userData);
      }
    } catch (error) {
      apiService.clearToken();
    } finally {
      setLoading(false);
    }
  };

  const handleLogin = async (email, password) => {
    const data = await apiService.login(email, password);
    setUser(data.user);
  };

  const handleLogout = () => {
    apiService.clearToken();
    setUser(null);
  };

  if (loading) {
    return <LoadingSpinner message="Initializing application..." size="large" />;
  }

  return (
    <ErrorBoundary>
      <div className="App">
        {user ? (
          <Dashboard user={user} onLogout={handleLogout} />
        ) : (
          <Login onLogin={handleLogin} />
        )}
      </div>
    </ErrorBoundary>
  );
}

export default App;
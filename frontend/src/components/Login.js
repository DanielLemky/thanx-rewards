import React, { useState } from 'react';
import './Login.css';

const Login = ({ onLogin }) => {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');

  const handleSubmit = async (e) => {
    e.preventDefault();
    setLoading(true);
    setError('');

    try {
      await onLogin(email, password);
    } catch (error) {
      setError(error.message);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="login">
      <h2 className="login__title">Login to Rewards App</h2>
      <form onSubmit={handleSubmit}>
        <div className="login__form-group">
          <label className="login__label">Email:</label>
          <input
            type="email"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            required
            className="login__input"
          />
        </div>
        <div className="login__form-group">
          <label className="login__label">Password:</label>
          <input
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            required
            className="login__input"
          />
        </div>
        {error && (
          <div className="login__error">{error}</div>
        )}
        <button
          type="submit"
          disabled={loading}
          className="login__submit-btn"
        >
          {loading ? 'Logging in...' : 'Login'}
        </button>
      </form>
      <div className="login__test-users">
        <p>Test users:</p>
        <p>john@example.com / password123 (1000 points)</p>
        <p>jane@example.com / password123 (500 points)</p>
        <p>bob@example.com / password123 (250 points)</p>
      </div>
    </div>
  );
};

export default Login;

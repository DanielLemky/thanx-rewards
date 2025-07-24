const API_BASE_URL = 'http://localhost:3000/api/v1';

class ApiService {
  constructor() {
    this.token = localStorage.getItem('authToken');
  }

  setToken(token) {
    this.token = token;
    localStorage.setItem('authToken', token);
  }

  clearToken() {
    this.token = null;
    localStorage.removeItem('authToken');
  }

  async request(endpoint, options = {}) {
    const url = `${API_BASE_URL}${endpoint}`;
    const headers = {
      'Content-Type': 'application/json',
      ...options.headers,
    };

    if (this.token) {
      headers.Authorization = `Bearer ${this.token}`;
    }

    const response = await fetch(url, {
      ...options,
      headers,
    });

    if (!response.ok) {
      const errorData = await response.json().catch(() => ({ error: 'Unknown error' }));
      throw new Error(errorData.error || 'Request failed');
    }

    return response.json();
  }

  async login(email, password) {
    const data = await this.request('/auth/login', {
      method: 'POST',
      body: JSON.stringify({ auth: { email, password } }),
    });

    this.setToken(data.token);
    return data;
  }

  async getCurrentUser() {
    return this.request('/user');
  }

  async getRewards() {
    return this.request('/rewards');
  }

  async redeemReward(rewardId) {
    return this.request('/redemptions', {
      method: 'POST',
      body: JSON.stringify({ redemption: { reward_id: rewardId } }),
    });
  }

  async getRedemptions() {
    return this.request('/redemptions');
  }
}

const apiService = new ApiService();
export default apiService;

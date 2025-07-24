# Rewards Redemption Web App

A full-stack rewards redemption system built with Rails API backend and React frontend.

## Features

- **User Authentication**: JWT-based authentication for secure API access
- **Points Management**: Users can view their current points balance
- **Rewards Catalog**: Browse available rewards with point costs and availability indicators
- **Reward Redemption**: Redeem rewards using points with confirmation dialog and proper validation
- **Redemption History**: View complete history of past redemptions with detailed information
- **Concurrent Safety**: Database-level locking prevents race conditions during redemptions
- **Error Handling**: Comprehensive error boundaries and user-friendly error messages
- **Responsive Design**: Clean, modern UI with proper loading states and feedback

## Tech Stack

- **Backend**: Ruby on Rails 8.0.2 (API mode)
- **Frontend**: React 18.2.0
- **Database**: SQLite3
- **Authentication**: JWT tokens
- **CORS**: Rack::Cors for cross-origin requests

## Setup Instructions

### Quick Setup (added for convenience)

For first-time setup, run the automated setup script:

```bash
./setup.sh
```

This script will:
- Install all Ruby gems and npm dependencies
- Set up and seed the database
- Verify all required tools are installed

After setup is complete, start the development servers:

```bash
./dev.sh
```

This will start:
- Rails API server on `http://localhost:3000`
- React frontend on `http://localhost:3001`

### Manual Setup

If you prefer to set up manually:

#### Backend Setup

1. **Install dependencies**:
   ```bash
   bundle install
   ```

2. **Database setup**:
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

3. **Start the Rails server**:
   ```bash
   rails server -p 3000
   ```

#### Frontend Setup

1. **Navigate to frontend directory**:
   ```bash
   cd frontend
   ```

2. **Install dependencies**:
   ```bash
   npm install
   ```

3. **Start the React development server**:
   ```bash
   npm start
   ```

## API Endpoints

### Authentication
- `POST /api/v1/auth/login` - User login

### User Management
- `GET /api/v1/user` - Get current user info and points balance

### Rewards
- `GET /api/v1/rewards` - Get available rewards

### Redemptions
- `GET /api/v1/redemptions` - Get user's redemption history
- `POST /api/v1/redemptions` - Redeem a reward

## Test Users

The application comes with pre-seeded test users:

- **john@example.com** / password123 (1000 points)
- **jane@example.com** / password123 (500 points)
- **bob@example.com** / password123 (250 points)

## Sample Rewards

- $5 Gift Cards (100 points)
- $10 Gift Cards (200 points)
- Free Appetizer (200 points)
- Free Dessert (200 points)
- $20 Gift Cards (400 points)
- $50 Gift Cards (1000 points)
- Party Platter (1000 points)
- An example unavailable reward (1000 points) - *Unavailable*

## Key Features Implemented

### Database Design
- **Proper constraints**: Non-null fields, check constraints for positive values
- **Indexes**: Optimized queries with appropriate database indexes
- **Foreign keys**: Referential integrity between users, rewards, and redemptions

### Business Logic
- **Service Objects**: Business logic located in `RewardRedemptionService`
- **Atomic Transactions**: All redemptions wrapped in database transactions
- **Row-level Locking**: Prevents concurrent redemption issues using `with_lock`
- **Proper Validations**: Both model-level and database-level validations

### API Design
- **RESTful Endpoints**: Following REST conventions
- **Proper HTTP Status Codes**: Appropriate responses for different scenarios
- **JWT Authentication**: Stateless authentication for API access
- **Error Handling**: Comprehensive error responses with meaningful messages

### Frontend Implementation
- **Component Structure**: Reusable components
- **State Management**: Local state with error handling
- **Responsive Design**: Basic but responsive user interface

## Testing the Application

1. Start both servers using `./dev.sh` or run them individually:
   - Rails server: `rails server -p 3000`
   - React app: `cd frontend && npm start` (runs on port 3001)
2. Open `http://localhost:3001` in your browser
3. Login with one of the test users
4. View your points balance and available rewards
5. Try redeeming rewards (includes confirmation dialog)
6. Check the redemption history tab
7. Test error scenarios (insufficient points, network errors)
8. Test with different users to see different point balances

## Code Quality & Testing

### Frontend Testing
```bash
cd frontend
npm test
```

### Frontend Linting
```bash
cd frontend
npm run lint
npm run lint:fix
```

### Backend Testing
```bash
rails test
```

### Backend Linting & Security Analysis
```bash
# Code style linting
bundle exec rubocop

# Security analysis
bundle exec brakeman
```

## Development Notes

- The application uses CORS to allow React frontend to communicate with Rails API
- JWT tokens are stored in localStorage for persistence
- All redemptions are atomic operations with proper error handling
- The database schema includes check constraints to prevent invalid data
- Service object handles business logic with proper transaction management
- Error boundaries prevent React crashes and provide graceful fallbacks
- ESLint enforces consistent code style across the frontend

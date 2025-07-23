#!/bin/bash

# Development server startup script
# Rails runs on port 3000, React on port 3001

echo "Starting development servers..."

# Start Rails server in background
echo "Starting Rails server on port 3000..."
rails server -p 3000 &
RAILS_PID=$!

# Wait a moment for Rails to start
sleep 2

# Start React frontend in background
echo "Starting React frontend on port 3001..."
cd frontend && npm start &
FRONTEND_PID=$!

echo "Development servers started:"
echo "  Rails API: http://localhost:3000"
echo "  React Frontend: http://localhost:3001"
echo ""
echo "Press Ctrl+C to stop both servers"

# Function to cleanup on exit
cleanup() {
    echo "Stopping servers..."
    kill $RAILS_PID 2>/dev/null
    kill $FRONTEND_PID 2>/dev/null
    exit
}

# Trap Ctrl+C and cleanup
trap cleanup SIGINT

# Wait for background processes
wait
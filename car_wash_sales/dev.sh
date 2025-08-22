#!/bin/bash

# Start the Phoenix server and Electron app in development mode

# Check if the database exists, if not create it
echo "Setting up the database..."
mix ecto.setup || mix ecto.create && mix ecto.migrate

# Start the Phoenix server in the background
echo "Starting Phoenix server..."
mix phx.server &
PHOENIX_PID=$!

# Wait for Phoenix server to start
echo "Waiting for Phoenix server to start..."
sleep 5

# Start the Electron app
echo "Starting Electron app..."
npm run start

# When Electron exits, kill the Phoenix server
kill $PHOENIX_PID
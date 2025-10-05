#!/bin/bash

# Define the VNC password (required for security)
VNC_PASSWORD="password"

# --- 1. Start Xvfb (Virtual Framebuffer) ---
# Creates a virtual screen (e.g., 1920x1080 resolution)
Xvfb :99 -screen 0 1920x1080x24 &

# Wait for the Xvfb server to start
sleep 5

# --- 2. Start X11VNC Server ---
# Captures the output of Xvfb and provides VNC access
x11vnc -display $DISPLAY -passwd $VNC_PASSWORD -forever -usepw -rfbport 5900 -xkb -noshm -nomodtweak &

# Wait for the VNC server to start
sleep 2

# --- 3. Start noVNC (WebSockets to VNC) ---
# Wraps the VNC port (5900) in a WebSocket connection (6901) for web browser access
websockify -D --web /usr/share/novnc 6901 127.0.0.1:5900

# --- 4. Launch your Puppeteer script ---
# Launch Chrome in non-headless mode inside the virtual display. Only run in production
if [ "$NODE_ENV" = "production" ]; then
  npm start &
fi

# Wait for all background jobs to finish (keeps the container running)
wait -n
# Start from a Node.js base image (or a minimal image with tools like Alpine)
FROM node:20-alpine

# Set the working directory
WORKDIR /app

# Install dependencies for Chrome, Xvfb, and VNC
# Note: This is an extensive list for a graphical environment
RUN apk update && apk add --no-cache \
    chromium \
    nss \
    freetype \
    harfbuzz \
    dbus \
    ttf-freefont \
    xvfb \
    x11vnc \
    websockify \
    novnc \
    bash \
    tini \
    # Install fonts required by Chrome
    font-dejavu

# Set environment variables for the virtual display
ENV DISPLAY=:99.0

# Install Puppeteer and a small script to manage the services
COPY package.json .
RUN npm install

COPY . .

# The entrypoint is 'tini' to handle signals correctly with multiple processes
ENTRYPOINT ["/sbin/tini", "--"]

# The default command runs the VNC launch script
# It starts Xvfb, the VNC server, and your main node script (which runs Puppeteer)
CMD ["./launch-vnc.sh"]

# Expose ports for VNC (5900) and noVNC/websockify (6901)
EXPOSE 5900 6901
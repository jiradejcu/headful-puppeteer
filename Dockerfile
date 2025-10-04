# .devcontainer/Dockerfile

FROM node:20-alpine

# Set the working directory
WORKDIR /app

# Install dependencies for Chrome, Xvfb, VNC, and fonts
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
    # Ensure system libraries for Chrome are installed (often handled by the packages above, but good to be thorough)
    libstdc++ \
    && rm -rf /var/cache/apk/*

# Set environment variables for the virtual display
ENV DISPLAY=:99.0

# Install Puppeteer-core
COPY package.json .
RUN npm install

# Copy project files
COPY puppeteer-script.js .
COPY launch-vnc.sh .
RUN chmod +x launch-vnc.sh

# Expose ports for VNC (5900) and noVNC/websockify (6901)
EXPOSE 5900 6901

# Overriding the entrypoint for better process management inside dev container
ENTRYPOINT ["/sbin/tini", "-g", "--"]

# Use a command that just keeps the container running indefinitely
# The VNC/Puppeteer startup will be handled by a VS Code postCreateCommand
CMD ["sleep", "infinity"]
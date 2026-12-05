FROM mcr.microsoft.com/devcontainers/python:1-3.11-bookworm

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl gnupg ffmpeg xvfb openbox x11vnc novnc websockify \
    fonts-liberation libnss3 libatk-bridge2.0-0 libxkbcommon0 libgbm1 \
    libasound2 libxdamage1 libxrandr2 libxcomposite1 libxfixes3 libx11-xcb1 \
    && install -d -m 0755 /etc/apt/keyrings \
    && curl -fsSL https://dl.google.com/linux/linux_signing_key.pub | gpg --dearmor -o /etc/apt/keyrings/google-chrome.gpg \
    && chmod a+r /etc/apt/keyrings/google-chrome.gpg \
    && echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/google-chrome.gpg] http://dl.google.com/linux/chrome/deb/ stable main" > /etc/apt/sources.list.d/google-chrome.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends google-chrome-stable \
    && rm -rf /var/lib/apt/lists/*

RUN python -m pip install --no-cache-dir uv

ENV DISPLAY=:1
ENV GFLOW_CLI_HOME=/workspaces/gflow-cli/.gflow-data
ENV GFLOW_CLI_OUTPUT_DIR=/workspaces/gflow-cli/output

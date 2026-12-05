#!/usr/bin/env bash
set -euo pipefail

if ! pgrep -x Xvfb >/dev/null 2>&1; then
  Xvfb :1 -screen 0 1280x800x24 -ac +extension GLX +render -noreset >/tmp/gflow-xvfb.log 2>&1 &
fi

for _ in $(seq 1 30); do
  if [ -S /tmp/.X11-unix/X1 ]; then break; fi
  sleep 1
done

if ! pgrep -x openbox >/dev/null 2>&1; then
  DISPLAY=:1 openbox >/tmp/gflow-openbox.log 2>&1 &
fi

if ! pgrep -f "x11vnc.*5900" >/dev/null 2>&1; then
  x11vnc -display :1 -nopw -forever -shared -rfbport 5900 -listen 127.0.0.1 >/tmp/gflow-x11vnc.log 2>&1 &
fi

if ! pgrep -f "websockify.*6080" >/dev/null 2>&1; then
  websockify --web=/usr/share/novnc 6080 127.0.0.1:5900 >/tmp/gflow-websockify.log 2>&1 &
fi

if ! pgrep -f "google-chrome.*gflow-chrome-profile" >/dev/null 2>&1; then
  mkdir -p "${GFLOW_CLI_HOME:-/workspaces/gflow-cli/.gflow-data}/chrome-profile"
  DISPLAY=:1 google-chrome-stable \
    --no-sandbox \
    --disable-dev-shm-usage \
    --disable-gpu \
    --user-data-dir="${GFLOW_CLI_HOME:-/workspaces/gflow-cli/.gflow-data}/chrome-profile" \
    --no-first-run \
    --no-default-browser-check \
    https://labs.google/fx/tools/flow \
    >/tmp/gflow-chrome.log 2>&1 &
fi

echo "Desktop ready. Open forwarded port 6080 to use Google Flow."

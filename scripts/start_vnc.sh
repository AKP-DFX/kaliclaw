#!/bin/bash

# Start VNC server
vncserver :1 -geometry 1280x720 -depth 24

# Start noVNC
/usr/share/novnc/utils/launch.sh --vnc localhost:5901 --listen 6080 &

# Start Ollama
sudo ollama serve &

# Keep the container running
tail -f /dev/null

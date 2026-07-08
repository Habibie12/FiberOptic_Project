#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

source "$PROJECT_DIR/configs/system.conf"

echo "========================================"
echo " Fiber Video Streaming System v1.0"
echo "========================================"
echo

#############################################
# Check Camera
#############################################

echo "[1/4] Checking Front Camera..."

if [ ! -e "$FRONT_CAMERA_DEVICE" ]; then
    echo "ERROR: Front camera not found!"
    exit 1
fi

echo "✓ Front Camera Found"
echo

#############################################
# Check MediaMTX
#############################################

echo "[2/4] Checking MediaMTX..."

if pgrep -x mediamtx > /dev/null; then
    echo "✓ MediaMTX already running."
else
    echo "Starting MediaMTX..."
    "$PROJECT_DIR/scripts/start_mediamtx.sh" &
    sleep 2
fi

echo

#############################################
# Check Camera Stream
#############################################

echo "[3/4] Checking Front Camera Stream..."

if pgrep -f ffmpeg > /dev/null; then
    echo "✓ Front Camera already streaming."
else
    echo "Starting Front Camera..."
    "$PROJECT_DIR/scripts/start_camera_front.sh" &
    sleep 2
fi

echo

#############################################
# Finish
#############################################

echo "[4/4] System Ready"

echo
echo "Front Camera:"
echo "rtsp://${PI_IP}:${RTSP_PORT}/${FRONT_STREAM_NAME}"
echo
echo "Open VLC to view the stream."
echo "========================================"
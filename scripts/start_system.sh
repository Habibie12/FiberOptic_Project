#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

source "$PROJECT_DIR/configs/system.conf"
STREAM_HOST="${JETSON_IP:-${PI_IP}}"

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
if [ ! -e "$REAR_CAMERA_DEVICE" ]; then
    echo "ERROR: Rear camera not found!"
    exit 1
fi

echo "✓ Front Camera Found"
echo "✓ Rear Camera Found"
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

echo "[3/5] Checking Front Camera Stream..."

if pgrep -f "start_camera_front.sh" > /dev/null; then
    echo "✓ Front Camera already streaming."
else
    echo "Starting Front Camera..."
    "$PROJECT_DIR/scripts/start_camera_front.sh" &
    # "$PROJECT_DIR/scripts/start_camera_front_jetson_hw.sh" &
    sleep 2
fi

echo

echo "[4/5] Checking Rear Camera Stream..."

if pgrep -f "start_camera_rear.sh" > /dev/null; then
    echo "✓ Rear Camera already streaming."
else
    echo "Starting Rear Camera..."
    "$PROJECT_DIR/scripts/start_camera_rear.sh" &
    sleep 2
fi

echo

#############################################
# Finish
#############################################

echo "[5/5] System Ready"

echo
echo "Front Camera:"
echo "  RTSP  : rtsp://${STREAM_HOST}:${RTSP_PORT}/${FRONT_STREAM_NAME}"
echo "  WebRTC: http://${STREAM_HOST}:${WEBRTC_PORT}/${FRONT_STREAM_NAME}"
echo
echo "Rear Camera:"
echo "  RTSP  : rtsp://${STREAM_HOST}:${RTSP_PORT}/${REAR_STREAM_NAME}"
echo "  WebRTC: http://${STREAM_HOST}:${WEBRTC_PORT}/${REAR_STREAM_NAME}"
echo
echo "Primary viewer:"
echo "  Browser WebRTC: http://${STREAM_HOST}:${WEBRTC_PORT}/${FRONT_STREAM_NAME}"
echo "  Open the app page in your browser to watch the stream."
echo
echo "Optional Jetson hardware encoder test:"
echo "  Stop the current ffmpeg camera process, then run:"
echo "     bash scripts/start_camera_front_jetson_hw.sh"
echo "========================================"

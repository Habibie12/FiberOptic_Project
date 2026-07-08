#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

source "$PROJECT_DIR/configs/system.conf"

echo "========================================"
echo "Starting Front Camera"
echo "Device : $$FRONT_CAMERA_DEVICE"
echo "Size   : ${VIDEO_WIDTH}x${VIDEO_HEIGHT}"
echo "FPS    : $VIDEO_FPS"
echo "Stream : ${FRONT_STREAM_NAME}"
echo "========================================"

ffmpeg \
-f v4l2 \
-input_format mjpeg \
-framerate "$VIDEO_FPS" \
-video_size "${VIDEO_WIDTH}x${VIDEO_HEIGHT}" \
-i "$FRONT_CAMERA_DEVICE" \
-c:v libx264 \
-preset ultrafast \
-tune zerolatency \
-f rtsp \
-rtsp_transport tcp \
"rtsp://127.0.0.1:${RTSP_PORT}/${FRONT_STREAM_NAME}"
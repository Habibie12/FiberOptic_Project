#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

source "$PROJECT_DIR/configs/system.conf"

echo "========================================"
echo "Starting Front Camera"
echo "Device : ${FRONT_CAMERA_DEVICE}"
echo "Size   : ${VIDEO_WIDTH}x${VIDEO_HEIGHT}"
echo "FPS    : $VIDEO_FPS"
echo "Stream : ${FRONT_STREAM_NAME}"
echo "RTSP   : ${RTSP_PUBLISH_TRANSPORT:-udp}"
echo "========================================"

VIDEO_GOP=$(awk "BEGIN { gop = int(${VIDEO_FPS} * ${VIDEO_GOP_SECONDS}); print gop < 1 ? 1 : gop }")

echo "Waiting for MediaMTX on 127.0.0.1:${RTSP_PORT}..."
for i in $(seq 1 20); do
    if timeout 1 bash -c "</dev/tcp/127.0.0.1/${RTSP_PORT}" >/dev/null 2>&1; then
        break
    fi
    sleep 1
done

if ! timeout 1 bash -c "</dev/tcp/127.0.0.1/${RTSP_PORT}" >/dev/null 2>&1; then
    echo "ERROR: MediaMTX is not available on port ${RTSP_PORT}"
    exit 1
fi

ffmpeg \
-hide_banner \
-fflags nobuffer \
-flags low_delay \
-avioflags direct \
-f v4l2 \
-thread_queue_size 1 \
-rtbufsize "$VIDEO_RTBUF_SIZE" \
-input_format mjpeg \
-framerate "$VIDEO_FPS" \
-video_size "${VIDEO_WIDTH}x${VIDEO_HEIGHT}" \
-use_wallclock_as_timestamps 1 \
-i "$FRONT_CAMERA_DEVICE" \
-an \
-c:v libx264 \
-preset veryfast \
-tune zerolatency \
-profile:v baseline \
-pix_fmt yuv420p \
-bf 0 \
-g "$VIDEO_GOP" \
-keyint_min "$VIDEO_GOP" \
-sc_threshold 0 \
-b:v "$VIDEO_BITRATE" \
-maxrate "$VIDEO_BITRATE" \
-bufsize "$VIDEO_BUFSIZE" \
-x264-params "rc-lookahead=0:sync-lookahead=0:sliced-threads=1:force-cfr=1:repeat-headers=1" \
-f rtsp \
-flush_packets 1 \
-muxdelay 0 \
-muxpreload 0 \
-rtsp_transport "${RTSP_PUBLISH_TRANSPORT:-udp}" \
"rtsp://127.0.0.1:${RTSP_PORT}/${FRONT_STREAM_NAME}"

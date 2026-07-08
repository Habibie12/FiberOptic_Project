#!/bin/bash

echo "========================================"
echo "Stopping Fiber Video Streaming System"
echo "========================================"
echo

echo "Stopping Front Camera..."

pkill -f ffmpeg 2>/dev/null

echo "✓ Front Camera Stopped"

echo

echo "Stopping MediaMTX..."

pkill mediamtx 2>/dev/null

echo "✓ MediaMTX Stopped"

echo
echo "========================================"
echo "System Stopped"
echo "========================================"
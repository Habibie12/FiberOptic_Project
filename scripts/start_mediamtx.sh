#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "Starting MediaMTX..."

"$PROJECT_DIR/mediamtx/mediamtx" \
"$PROJECT_DIR/mediamtx/mediamtx.yml"
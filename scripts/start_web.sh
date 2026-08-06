#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

cd "$PROJECT_DIR"

echo "========================================"
echo "Starting Fiber Web Server"
echo "========================================"

python3 app.py
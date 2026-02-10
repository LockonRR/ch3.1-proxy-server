#!/bin/bash

echo "=========================================="
echo "     Building Docker Images..."
echo "=========================================="

docker-compose build

if [ $? -ne 0 ]; then
    echo "[ERROR] Build failed!"
    exit 1
fi

echo ""
echo "[SUCCESS] Build completed successfully!"

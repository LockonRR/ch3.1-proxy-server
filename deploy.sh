#!/bin/bash

echo "=========================================="
echo "     Deploying Application..."
echo "=========================================="

echo "Stopping existing containers..."
docker-compose down

echo ""
echo "Starting containers..."
docker-compose up -d --build

if [ $? -ne 0 ]; then
    echo "[ERROR] Deployment failed!"
    exit 1
fi

echo ""
echo "[SUCCESS] Application deployed!"
echo "Access the application at: http://localhost"

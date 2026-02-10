@echo off
echo ==========================================
echo      Deploying Application...
echo ==========================================

echo Stopping existing containers...
docker-compose down

echo.
echo Starting containers...
docker-compose up -d --build

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Deployment failed!
    exit /b %ERRORLEVEL%
)

echo.
echo [SUCCESS] Application deployed!
echo Access the application at: http://localhost
pause

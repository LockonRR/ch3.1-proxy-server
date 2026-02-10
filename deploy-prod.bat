@echo off
echoOptions
echo ==========================================
echo      PRODUCTION DEPLOYMENT
echo ==========================================
echo [WARNING] You are about to deploy to PRODUCTION environment.
pause

echo.
echo Stopping existing containers...
docker-compose -f docker-compose.yml -f docker-compose.prod.yml down

echo.
echo Deploying in Production Mode...
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d --build

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Deployment failed!
    exit /b %ERRORLEVEL%
)

echo.
echo [SUCCESS] Production deployment completed!
pause

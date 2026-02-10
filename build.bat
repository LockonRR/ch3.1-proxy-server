@echo off
echo ==========================================
echo      Building Docker Images...
echo ==========================================

docker-compose build

if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Build failed!
    exit /b %ERRORLEVEL%
)

echo.
echo [SUCCESS] Build completed successfully!
pause

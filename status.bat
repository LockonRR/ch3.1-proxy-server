@echo off
echo ==========================================
echo      System Status Check
echo ==========================================

echo [CONTAINERS]
docker-compose ps

echo.
echo [NGINX CONFIG TEST]
docker-compose exec nginx nginx -t

echo.
echo [SERVICE HEALTH]
curl -I http://localhost/health

echo.
echo [RECENT LOGS]
docker-compose logs --tail=20

pause

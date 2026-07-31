@echo off
echo ============================================
echo   HambaHub Portable Setup for New Machine
echo ============================================
cd /d D:\hambahub
echo [1] Starting Docker containers...
docker-compose up -d
echo [2] Waiting for services (30 sec)...
timeout /t 30 /nobreak > nul
echo [3] Creating database tables...
docker-compose exec -T postgres psql -U hambahub -d hambahub -f /docker-entrypoint-initdb.d/V001__extensions_and_identity.sql
echo [4] Running recovery script...
powershell -ExecutionPolicy Bypass -File recover.ps1
echo ============================================
echo   Setup Complete! System is Ready.
echo ============================================
pause

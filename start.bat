@echo off
REM new backend - single-click start (Windows). Double-click this file.
REM Needs Docker Desktop installed and running. First run builds the image (slow), later runs are fast.
cd /d "%~dp0"
docker info >nul 2>&1
if errorlevel 1 (
  echo Docker nahi chal raha. Pehle Docker Desktop start karo, phir dobara double-click karo.
  pause
  exit /b 1
)
if not exist .env (
  echo .env nahi mila. .env.example ko copy karke .env banao aur MYSQL_ROOT_PASSWORD bharo.
  pause
  exit /b 1
)
echo.
echo App yahan khulega: http://localhost:8000  (docs: http://localhost:8000/docs)
echo Band karne ke liye is window me Ctrl+C dabao, phir: docker compose down
echo.
docker compose up --build
pause

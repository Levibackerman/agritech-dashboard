@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo 🚀 Agritech Dashboard Deployment Script
echo ======================================
echo.

:: Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed. Please install Node.js 18+ first.
    pause
    exit /b 1
)

:: Check Node.js version
for /f "tokens=1,2 delims=." %%a in ('node --version') do set NODE_VERSION=%%a
set NODE_VERSION=!NODE_VERSION:~1!
if !NODE_VERSION! lss 18 (
    echo [ERROR] Node.js version 18+ is required. Current version: 
    node --version
    pause
    exit /b 1
)

echo [SUCCESS] Node.js version: 
node --version

:: Check if npm is installed
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] npm is not installed. Please install npm first.
    pause
    exit /b 1
)

echo [SUCCESS] npm version: 
npm --version

:: Install dependencies
echo.
echo [INFO] Installing dependencies...
call npm install
if %errorlevel% neq 0 (
    echo [ERROR] Failed to install dependencies.
    pause
    exit /b 1
)
echo [SUCCESS] Dependencies installed successfully

:: Build the project
echo.
echo [INFO] Building the project...
call npm run build
if %errorlevel% neq 0 (
    echo [ERROR] Failed to build the project.
    pause
    exit /b 1
)
echo [SUCCESS] Project built successfully

:: Show deployment options
:menu
echo.
echo Choose your deployment option:
echo 1) Deploy to Vercel (Recommended)
echo 2) Deploy to Netlify
echo 3) Deploy with Docker
echo 4) Deploy with Docker Compose
echo 5) Just build the project
echo 6) Exit
echo.
set /p choice="Enter your choice (1-6): "

if "%choice%"=="1" goto deploy_vercel
if "%choice%"=="2" goto deploy_netlify
if "%choice%"=="3" goto deploy_docker
if "%choice%"=="4" goto deploy_docker_compose
if "%choice%"=="5" goto build_only
if "%choice%"=="6" goto exit_script
echo [ERROR] Invalid choice. Please enter a number between 1-6.
goto menu

:deploy_vercel
echo.
echo [INFO] Deploying to Vercel...
vercel --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARNING] Vercel CLI not found. Installing...
    call npm install -g vercel
)
call vercel --prod
echo [SUCCESS] Deployed to Vercel successfully!
goto end

:deploy_netlify
echo.
echo [INFO] Deploying to Netlify...
netlify --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARNING] Netlify CLI not found. Installing...
    call npm install -g netlify-cli
)
call netlify deploy --prod
echo [SUCCESS] Deployed to Netlify successfully!
goto end

:deploy_docker
echo.
echo [INFO] Deploying with Docker...
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Docker is not installed. Please install Docker first.
    pause
    exit /b 1
)
call docker build -t agritech-dashboard .
call docker run -d -p 3000:3000 --name agritech-dashboard-container agritech-dashboard
echo [SUCCESS] Deployed with Docker successfully!
echo [INFO] Access your dashboard at: http://localhost:3000
goto end

:deploy_docker_compose
echo.
echo [INFO] Deploying with Docker Compose...
docker-compose --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Docker Compose is not installed. Please install Docker Compose first.
    pause
    exit /b 1
)
call docker-compose up -d
echo [SUCCESS] Deployed with Docker Compose successfully!
echo [INFO] Access your dashboard at: http://localhost:3000
goto end

:build_only
echo.
echo [SUCCESS] Project built successfully!
echo [INFO] You can now manually deploy the .next folder
goto end

:exit_script
echo.
echo [INFO] Exiting...
exit /b 0

:end
echo.
echo Deployment completed!
pause

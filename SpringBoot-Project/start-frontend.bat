@echo off
setlocal enabledelayedexpansion
chcp 65001 > nul

set "ROOT_DIR=%~dp0"
set "ADMIN_DIR=%ROOT_DIR%src\main\resources\admin\admin"
set "NODE_OPTIONS=--localstorage-file=%ADMIN_DIR%\.node-localstorage"
set "BACKEND_URL=http://localhost:8080/SpringBootproject/"
set "FRONT_URL=http://localhost:8080/SpringBootproject/front/front/index.html"
set "ADMIN_DEV_URL=http://localhost:8081/"
set "ADMIN_BUILD_URL=http://localhost:8080/SpringBootproject/admin/admin/dist/index.html"

echo.
echo ==========================================
echo  Frontend startup helper
echo ==========================================
echo  Project root     : %ROOT_DIR%
echo  Admin frontend   : %ADMIN_DIR%
echo  Node options     : %NODE_OPTIONS%
echo.
echo  Access URLs
echo  - Front home     : %FRONT_URL%
echo  - Admin dev      : %ADMIN_DEV_URL%
echo  - Admin build    : %ADMIN_BUILD_URL%
echo  - Backend root   : %BACKEND_URL%
echo.

if not exist "%ADMIN_DIR%" (
  echo [ERROR] Admin frontend directory not found.
  exit /b 1
)

pushd "%ADMIN_DIR%"

if not exist "node_modules\" (
  echo [INFO] node_modules not found, running npm install...
  call npm install
  if errorlevel 1 (
    echo [ERROR] npm install failed.
    popd
    exit /b 1
  )
)

echo [INFO] Starting admin frontend dev server on %ADMIN_DEV_URL%
start "Admin Frontend" cmd /k "npm run serve"

popd

echo [INFO] Waiting for the dev server to warm up...
timeout /t 8 /nobreak > nul

echo [INFO] Opening browser tabs...
start "" "%FRONT_URL%"
start "" "%ADMIN_DEV_URL%"

echo.
echo [DONE] The frontend dev server has been launched in a new window.
echo [DONE] Browser tabs opened:
echo        %FRONT_URL%
echo        %ADMIN_DEV_URL%
echo.
pause

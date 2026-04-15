@echo off
setlocal enabledelayedexpansion
chcp 65001 > nul

set "PROJECT_DIR=%~dp0"
if "%PROJECT_DIR:~-1%"=="\" set "PROJECT_DIR=%PROJECT_DIR:~0,-1%"
set "ROOT_DIR=%PROJECT_DIR%\.."
set "TARGET_DIR=%PROJECT_DIR%\target"
set "RELEASE_DIR=%PROJECT_DIR%\release"
set "DEPLOY_DIR=%PROJECT_DIR%\deploy"

echo ====================================
echo Build Release Package
echo ====================================
echo.

if not exist "%PROJECT_DIR%\mvnw.cmd" (
    echo [ERROR] Missing Maven Wrapper: %PROJECT_DIR%\mvnw.cmd
    exit /b 1
)

echo [1/5] Build backend jar...
call "%PROJECT_DIR%\mvnw.cmd" clean package -DskipTests
if errorlevel 1 (
    echo [ERROR] Maven package failed
    exit /b 1
)

set "JAR_FILE="
for %%F in ("%TARGET_DIR%\*.jar") do (
    if /I not "%%~xF"==".original" (
        set "JAR_FILE=%%~fF"
    )
)

if not defined JAR_FILE (
    echo [ERROR] No runnable jar found in %TARGET_DIR%
    exit /b 1
)

echo [2/5] Recreate release folder...
if exist "%RELEASE_DIR%" rmdir /s /q "%RELEASE_DIR%"
mkdir "%RELEASE_DIR%"
mkdir "%RELEASE_DIR%\config"
mkdir "%RELEASE_DIR%\upload"

echo [3/5] Copy runtime files...
copy /y "!JAR_FILE!" "%RELEASE_DIR%\SpringBootproject.jar" > nul
copy /y "%DEPLOY_DIR%\application.yml.example" "%RELEASE_DIR%\config\application.yml" > nul
copy /y "%DEPLOY_DIR%\start-server.bat" "%RELEASE_DIR%\start-server.bat" > nul
copy /y "%DEPLOY_DIR%\README-deploy.md" "%RELEASE_DIR%\README-deploy.md" > nul

if exist "%ROOT_DIR%\db.sql" copy /y "%ROOT_DIR%\db.sql" "%RELEASE_DIR%\db.sql" > nul
if exist "%ROOT_DIR%\upload" xcopy "%ROOT_DIR%\upload" "%RELEASE_DIR%\upload\" /e /i /y > nul

echo [4/5] Write build info...
(
    echo jar=!JAR_FILE!
    echo built_at=%date% %time%
) > "%RELEASE_DIR%\build-info.txt"

echo [5/5] Done
echo Release directory: %RELEASE_DIR%
echo.
echo Files included:
echo   - SpringBootproject.jar
echo   - config\application.yml
echo   - db.sql
echo   - upload\
echo   - start-server.bat
echo   - README-deploy.md
echo.
exit /b 0

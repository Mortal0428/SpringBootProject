@echo off
setlocal
chcp 65001 > nul

set "APP_HOME=%~dp0"
cd /d "%APP_HOME%"

echo ====================================
echo   启动 SpringBootproject
echo ====================================
echo.

java -version > nul 2>&1
if errorlevel 1 (
    echo [错误] 未检测到 Java，请先安装 JDK 8 并配置 PATH
    pause
    exit /b 1
)

if not exist "%APP_HOME%SpringBootproject.jar" (
    echo [错误] 未找到 SpringBootproject.jar
    pause
    exit /b 1
)

if not exist "%APP_HOME%config\application.yml" (
    echo [错误] 未找到配置文件 config\application.yml
    pause
    exit /b 1
)

echo 正在启动服务...
java -jar "%APP_HOME%SpringBootproject.jar" --spring.config.location="%APP_HOME%config\application.yml"

pause

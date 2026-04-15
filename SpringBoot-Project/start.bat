@echo off
chcp 65001 > nul
echo ====================================
echo   Spring Boot 项目启动脚本
echo ====================================
echo.

echo [1] 检查 Java 环境...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未找到 Java，请先安装 Java
    pause
    exit /b 1
)
echo [√] Java 环境正常
echo.

echo [2] 检查 Maven 环境...
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [警告] 未找到 Maven
    echo.
    echo 请选择启动方式：
    echo   A - 使用 IntelliJ IDEA
    echo   B - 使用 Eclipse
    echo   C - 安装 Maven 后使用命令行
    echo.
    set /p choice=请输入选项 (A/B/C):
    
    if /i "%choice%"=="A" (
        echo.
        echo 正在打开 IntelliJ IDEA...
        start "" "C:\Program Files\JetBrains\IntelliJ IDEA\bin\idea64.exe" "%cd%"
        if %errorlevel% neq 0 start "" "C:\Program Files\JetBrains\IntelliJ IDEA Community\bin\idea64.exe" "%cd%"
    )
    if /i "%choice%"=="B" (
        echo.
        echo 正在打开 Eclipse...
        start "" eclipse.exe "%cd%"
    )
    if /i "%choice%"=="C" (
        echo.
        echo 请按以下步骤安装 Maven：
        echo 1. 下载 Maven: https://maven.apache.org/download.cgi
        echo 2. 解压到某个目录（如 C:\apache-maven-3.8.6）
        echo 3. 设置环境变量 MAVEN_HOME=C:\apache-maven-3.8.6
        echo 4. 将 %%MAVEN_HOME%%\bin 添加到 PATH
        echo 5. 打开新的命令窗口重新运行此脚本
    )
    pause
    exit /b 0
)
echo [√] Maven 环境正常
echo.

echo [3] 清理并打包项目...
call mvnw.cmd clean package -DskipTests
if %errorlevel% neq 0 (
    echo [错误] 打包失败
    pause
    exit /b 1
)
echo [√] 打包成功
echo.

echo [4] 启动 Spring Boot 应用...
java -jar target\springboot-schema-0.0.1-SNAPSHOT.jar

if %errorlevel% neq 0 (
    echo.
    echo [错误] 启动失败
    pause
)

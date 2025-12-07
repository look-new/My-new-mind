@echo off
chcp 65001 >nul
echo ==========================================
echo MindVault - 思维金库 本地服务器
echo ==========================================
echo.

REM 检查 Python
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo [√] 检测到 Python，正在启动服务器...
    echo.
    echo 请在浏览器中打开: http://localhost:8000
    echo.
    echo 按 Ctrl+C 可以停止服务器
    echo ==========================================
    echo.
    python -m http.server 8000
    goto :end
)

REM 检查 Node.js
node --version >nul 2>&1
if %errorlevel% == 0 (
    echo [√] 检测到 Node.js，正在启动服务器...
    echo.
    echo 请在浏览器中打开: http://localhost:8000
    echo.
    echo 按 Ctrl+C 可以停止服务器
    echo ==========================================
    echo.
    npx -y http-server -p 8000
    goto :end
)

echo [×] 未检测到 Python 或 Node.js
echo.
echo 请选择以下方案之一：
echo.
echo 1. 安装 Python: https://www.python.org/downloads/
echo 2. 安装 Node.js: https://nodejs.org/
echo 3. 将 dist 文件夹部署到在线服务（推荐）
echo.
pause
:end


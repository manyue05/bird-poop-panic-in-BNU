@echo off
title 师大天屎·速速躲避 - 联机服务器
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo  [错误] 未找到 Node.js。
  echo  联机模式需要先安装 Node.js（建议 18+）： https://nodejs.org/
  echo  安装后重新双击本文件即可。
  echo.
  pause
  exit /b 1
)

echo.
echo  ============================================
echo   师大天屎·速速躲避 - 局域网联机服务器
echo  ============================================
echo.
echo  正在启动，请把下面打印出的网址发给同一 WiFi 下的朋友。
echo  按 Ctrl+C 可停止服务器。
echo.
chcp 65001 >nul
node "%~dp0server\lan-server.js" --port=8787
chcp 936 >nul
echo.
echo  服务器已停止。
pause

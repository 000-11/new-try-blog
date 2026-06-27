@echo off
cd /d "%~dp0"

echo.
echo ============================================
echo   BigWind's Blog 正在启动...
echo ============================================
echo.
echo   服务器启动需要 5-8 秒，请稍候...
echo   浏览器就绪后会自动打开，按 Ctrl+C 停止
echo.

:: 在新窗口中启动 Astro dev 服务器
start "Astro Dev Server" /min cmd /c "title Astro Dev Server && npx astro dev --host && pause"

:: 等待服务器启动
timeout /t 8 /nobreak >nul

:: 打开浏览器
start http://localhost:4321

echo.
echo   博客已启动！浏览器应该已经打开了。
echo   如果没有打开，请手动访问 http://localhost:4321
echo.
pause

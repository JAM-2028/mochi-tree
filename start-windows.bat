@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ==================================================
echo   Mochi Christmas Tree  -  暗夜星空圣诞树
echo ==================================================
echo.
set PORT=8080
set PY=
where python >nul 2>nul && set PY=python
if not defined PY where py >nul 2>nul && set PY=py -3
if not defined PY goto NOPY
echo 浏览器将打开 http://localhost:%PORT%/night.html
echo 按 Ctrl+C 结束。
start "" http://localhost:%PORT%/night.html
%PY% -m http.server %PORT%
goto END
:NOPY
echo.
echo 没检测到 Python。两种办法：
echo   1) 装 Python 3 后重新双击本文件；
echo   2) 用 VS Code 装 Live Server 插件，右键 night.html -^> Open with Live Server。
echo.
echo 注意：直接双击 night.html 用 file:// 打开会因浏览器安全限制加载不出来。
pause
:END

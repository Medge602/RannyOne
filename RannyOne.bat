@echo off
title Windows Defender SmartScreen
color 1F
if "%~1"=="srv" goto srv

:ss
cls
echo.
echo  ==========================================================
echo   Windows protected your PC
echo  ==========================================================
echo.
echo   Microsoft Defender SmartScreen prevented an unrecognized
echo   app from starting. Running this app might put your PC at risk.
echo.
echo   App:       RannyOne.bat
echo   Publisher: Unknown publisher
echo.
echo  ----------------------------------------------------------
echo   [Y] Run anyway      [N] Don't run
echo  ----------------------------------------------------------
echo.
set /p c="Choose action (Y/N): "
if /i "%c%"=="Y" goto main
if /i "%c%"=="N" exit
goto ss

:main
title RannyOne v2.0
color 0F
cls
echo.
echo   ____                            ___
echo  ^|  _ \ __ _ _ __  _ __  _   _   / _ \ _ __   ___
echo  ^| ^|_) / _` ^| '_ \^| '_ \^| ^| ^| ^| ^| ^| ^| ^| '_ \ / _ \
echo  ^|  _ ^< (_^| ^| ^| ^| ^| ^| ^| ^| ^|_^| ^| ^| ^|_^| ^| ^| ^| ^|  __/
echo  ^|_^| \_\__,_^|_^| ^|_^|_^| ^|_^|\__, ^|  \___/^|_^| ^|_^|\___^|
echo                          ^|___/
echo.
echo  ==================================================
echo   1. About & System Info
echo   2. Service (Opens New Window)
echo   3. Network & Ping Tools
echo   4. Quick Cleaner (Temp & DNS)
echo   5. Password Generator
echo   6. Official Site
echo   7. Exit From Program
echo  ==================================================
echo.
set /p m="Select option (1-7): "

if "%m%"=="1" goto about
if "%m%"=="2" start "RannyOne Service" cmd /k ""%~f0" srv" & goto main
if "%m%"=="3" goto net
if "%m%"=="4" goto clean
if "%m%"=="5" goto passgen
if "%m%"=="6" start "" "https://example.com" & goto main
if "%m%"=="7" exit
goto main

:about
cls
echo.
echo  === ABOUT RANNYONE v2.0 ===
echo  Author: RannyOne Dev
echo  Build:  Pure ASCII Batch Edition
echo.
echo  === QUICK PC SPECS ===
echo  User:     %USERNAME%
echo  PC Name:  %COMPUTERNAME%
echo  OS:       %OS%
echo  Cores:    %NUMBER_OF_PROCESSORS%
echo.
pause
goto main

:net
cls
echo.
echo  === NETWORK & PING TOOLS ===
echo   1. Check Internet Connection (Ping 8.8.8.8)
echo   2. Show Local & Public IP Info
echo   3. Flush DNS Cache
echo   4. Back to Main Menu
echo.
set /p n="Select (1-4): "
if "%n%"=="1" cls & ping 8.8.8.8 -n 4 & pause & goto net
if "%n%"=="2" cls & ipconfig | findstr /i "IPv4" & pause & goto net
if "%n%"=="3" cls & ipconfig /flushdns & pause & goto net
if "%n%"=="4" goto main
goto net

:clean
cls
echo.
echo  === QUICK SYSTEM CLEANER ===
echo  Cleaning temporary files (%TEMP%)...
del /q /f /s "%TEMP%\*" >nul 2>&1
echo  Done! Junk files removed.
echo.
pause
goto main

:passgen
cls
echo.
echo  === RANDOM PIN / PASSWORD GENERATOR ===
set /a p1=%RANDOM% * 8999 / 32768 + 1000
set /a p2=%RANDOM% * 8999 / 32768 + 1000
echo  Generated 8-digit code: %p1%%p2%
echo  Generated 4-digit PIN:  %p1%
echo.
pause
goto main

:srv
title RannyOne - Service Module
color 0F
cls
echo.
echo  ==========================================
echo   RANNYONE SERVICE MODULE
echo  ==========================================
echo   1. View running programs (Tasklist)
echo   2. Check exact date and time
echo   3. Kill a program by name (.exe)
echo   4. Open Windows Task Manager
echo   5. Close this window
echo  ==========================================
echo.
set /p s="Select action (1-5): "

if "%s%"=="1" cls & tasklist & pause & goto srv
if "%s%"=="2" cls & echo Date: %date% & echo Time: %time% & pause & goto srv
if "%s%"=="3" goto killproc
if "%s%"=="4" start taskmgr & goto srv
if "%s%"=="5" exit
goto srv

:killproc
cls
echo.
set /p proc="Enter process name (e.g. notepad.exe): "
taskkill /f /im "%proc%"
echo.
pause
goto srv

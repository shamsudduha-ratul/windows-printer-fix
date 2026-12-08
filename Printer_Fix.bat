@echo off
setlocal enableextensions
title Printer Troubleshooter - One Click Fix
color 0B

:: ============================================================
::  Auto-elevate to Administrator
:: ============================================================
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator permission...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo ============================================================
echo.
echo                 Shamsudduha Sarkar Ratul
echo                          PC ICT
echo.
echo ============================================================
echo   PRINTER TROUBLESHOOTER
echo ============================================================
echo.

:: ------------------------------------------------------------
:: Step 1: Stop Print Spooler
:: ------------------------------------------------------------
echo [1/6] Stopping Print Spooler service...
net stop spooler /y >nul 2>&1
timeout /t 2 /nobreak >nul

:: ------------------------------------------------------------
:: Step 2: Clear stuck print jobs
:: ------------------------------------------------------------
echo [2/6] Clearing stuck print jobs...
del /q /f /s "%SystemRoot%\System32\spool\PRINTERS\*.*" >nul 2>&1

:: ------------------------------------------------------------
:: Step 3: Make sure required services are set to Automatic
:: ------------------------------------------------------------
echo [3/6] Fixing service startup settings...
sc config spooler start= auto >nul 2>&1
sc config rpcss start= auto >nul 2>&1
sc config PrintNotify start= demand >nul 2>&1

:: ------------------------------------------------------------
:: Step 4: Start required services
:: ------------------------------------------------------------
echo [4/6] Starting services...
net start rpcss >nul 2>&1
net start spooler >nul 2>&1

:: ------------------------------------------------------------
:: Step 5: Verify spooler status
:: ------------------------------------------------------------
echo [5/6] Checking Print Spooler status...
sc query spooler | find "RUNNING" >nul
if %errorlevel%==0 (
    echo       Print Spooler is RUNNING.
) else (
    echo       WARNING: Print Spooler failed to start. Retrying...
    timeout /t 3 /nobreak >nul
    net start spooler
)

:: ------------------------------------------------------------
:: Step 6: List installed printers and their status
:: ------------------------------------------------------------
echo [6/6] Installed printers:
echo ------------------------------------------------------------
powershell -NoProfile -Command "Get-Printer | Select-Object Name, DriverName, PortName, PrinterStatus | Format-Table -AutoSize"
echo ------------------------------------------------------------

echo.
echo ============================================================
echo   DONE! Now try printing again.
echo.
echo   If it still fails, check:
echo    - Printer is ON and cable / Wi-Fi is connected
echo    - Printer is not set to "Use Printer Offline"
echo    - Reinstall or update the printer driver
echo ============================================================
echo.
pause
endlocal

@echo off
title Smart Emergency Evacuation
cd /d "%~dp0"
py -3.12 game.py
if errorlevel 1 (
    echo.
    echo The simulator exited with an error.
    echo If this is your first run, try running setup.bat first.
    pause
)

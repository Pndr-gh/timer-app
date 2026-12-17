@echo off
setlocal
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    where python >nul 2>nul
    if %errorlevel% neq 0 (
        echo Python was not found on this PC. Please install Python 3.10+ and check "Add Python to PATH".
        pause
        exit /b 1
    )

    echo Creating virtual environment...
    python -m venv .venv
    if %errorlevel% neq 0 (
        echo Failed to create virtual environment.
        pause
        exit /b 1
    )

    if exist "requirements.txt" (
        <nul set /p ="Upgrading pip"
        ping -n 2 127.0.0.1 >nul & <nul set /p ="."
        ping -n 2 127.0.0.1 >nul & <nul set /p ="."
        ping -n 2 127.0.0.1 >nul & echo .
        ".venv\Scripts\pip.exe" install --upgrade pip -q

        <nul set /p ="Downloading and installing requirements"
        ping -n 2 127.0.0.1 >nul & <nul set /p ="."
        ping -n 2 127.0.0.1 >nul & <nul set /p ="."
        ping -n 2 127.0.0.1 >nul & echo .
        ".venv\Scripts\pip.exe" install -r requirements.txt
        if %errorlevel% neq 0 (
            echo Failed to install requirements.
            pause
            exit /b 1
        )
    )

    echo Applying database migrations...
    ".venv\Scripts\python.exe" manage.py migrate
)

echo Starting Django server...
start "Django Pomodoro Server" ".venv\Scripts\python.exe" manage.py runserver

:: ~1 second delay before opening the browser
ping -n 2 127.0.0.1 >nul

start "" "http://127.0.0.1:8000"
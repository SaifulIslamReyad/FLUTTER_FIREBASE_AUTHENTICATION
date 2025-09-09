@echo off
echo Checking Firebase CLI installation...
firebase --version
if errorlevel 1 (
    echo Firebase CLI not found. Installing...
    npm install -g firebase-tools
) else (
    echo Firebase CLI is installed. Proceeding with login...
    firebase login
)

echo.
echo Next, run: flutterfire configure
echo.
pause

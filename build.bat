@echo off
cd /d %~dp0
echo Starting Maven build...
call mvn clean compile -DskipTests -B
if %ERRORLEVEL% EQU 0 (
    echo Build successful!
) else (
    echo Build failed with error code %ERRORLEVEL%
)
pause

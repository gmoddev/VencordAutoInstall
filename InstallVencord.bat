@echo off
setlocal

set EXE=%~dp0VencordInstallerCli.exe

if not exist "%EXE%" (
    echo VencordInstallerCli.exe not found!
    exit /b 1
)

echo Installing Vencord...

"%EXE%" --install --branch stable

if errorlevel 1 (
    echo Vencord install failed!
    exit /b 1
)

echo Vencord installed successfully!
exit /b 0

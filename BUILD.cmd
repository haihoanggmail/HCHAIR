@echo off
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0PrepareLogo.ps1"
if errorlevel 1 (echo LOGO FAILED & pause & exit /b 1)
dotnet publish src\Air.csproj -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -p:EnableCompressionInSingleFile=true -p:DebugType=None -p:DebugSymbols=false -o dist
if errorlevel 1 (echo BUILD FAILED & pause & exit /b 1)
echo dist\HACHIHI_AIR.exe
pause

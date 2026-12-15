@echo off
setlocal
where dotnet >nul 2>nul
if errorlevel 1 (
  echo .NET 10 SDK is required. Install it from https://dotnet.microsoft.com/download/dotnet/10.0
  pause
  exit /b 1
)
if not exist "engine\MasterHub.slnx" (
  echo Engine submodule is missing. Run: git submodule update --init --recursive
  pause
  exit /b 1
)
dotnet build "engine\MasterHub.slnx" -c Release
if errorlevel 1 (
  echo Build failed. Review the errors above.
  pause
  exit /b 1
)
echo Build completed. The app output is under engine\src\MasterHub.Avalonia\bin\Release.
pause

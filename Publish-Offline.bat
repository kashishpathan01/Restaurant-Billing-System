@echo off
title Publish Restaurant Billing System (Offline)
echo Publishing Restaurant Billing System for offline Windows deployment...
echo.

dotnet publish "%~dp0RestaurantBillingSystem\RestaurantBillingSystem.csproj" ^
  -c Release ^
  -r win-x64 ^
  --self-contained false ^
  -o "%~dp0Deploy"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ===================================================
    echo SUCCESS! Ready-to-run folder created:
    echo %~dp0Deploy
    echo Copy the "Deploy" folder to any Windows PC with .NET 10 Desktop Runtime.
    echo Double-click RestaurantBillingSystem.exe to run offline!
    echo ===================================================
) else (
    echo.
    echo Publish failed. Please make sure .NET 10 SDK is installed.
)
pause

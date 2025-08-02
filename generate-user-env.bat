@echo off
:: Get UID and GID on Windows using PowerShell (Git Bash / WSL may differ)
FOR /F %%i IN ('powershell -Command "[System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value"') DO SET USER_SID=%%i

:: Default fallback values
SET LOCAL_UID=1000
SET LOCAL_GID=1000

:: Generate .env file
(
echo LOCAL_UID=%LOCAL_UID%
echo LOCAL_GID=%LOCAL_GID%
) > .env

echo .env file created with default LOCAL_UID=%LOCAL_UID% and LOCAL_GID=%LOCAL_GID%
echo NOTE: Replace with correct UID/GID if needed.

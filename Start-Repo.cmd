@echo off
rem Start the repo-local server (repo layout, not the release package).
rem Requires runtime\ and the ignored build artifacts described in RUN-LOCAL.md section 2.
setlocal
cd /d "%~dp0"

if exist "runtime\node.exe" (
  echo [Start-Repo] using bundled runtime\node.exe
  "runtime\node.exe" start-server.mjs
) else (
  echo [Start-Repo] runtime\node.exe not found, falling back to node in PATH
  node start-server.mjs
)

set "code=%ERRORLEVEL%"
if not "%code%"=="0" (
  echo.
  echo [Start-Repo] server exited with code %code%.
  echo If it printed PORT_BUSY, close the existing server window first.
  pause
)
endlocal & exit /b %code%

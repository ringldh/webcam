@echo off
setlocal enabledelayedexpansion
cd /d %~dp0
echo Starting local server at http://localhost:8090
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /i "IPv4"') do (
  set ip=%%a
  set ip=!ip: =!
  echo Try on phone: http://!ip!:8090
)
echo Press Ctrl+C to stop.
py -3 -m http.server 8090 --bind 0.0.0.0

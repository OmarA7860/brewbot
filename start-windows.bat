@echo off
REM Starts a local web server for BrewBot, then opens it in the browser.
REM Voice input needs the page to be served from localhost (not opened as a file).
REM Keep this window open while you use BrewBot. Close it to stop the server.
cd /d "%~dp0"
REM Open the browser after 3 seconds, once the server is running.
start "" /b cmd /c "timeout /t 3 /nobreak >nul & start "" http://localhost:8000"
python -m http.server 8000 2>nul || py -m http.server 8000
pause

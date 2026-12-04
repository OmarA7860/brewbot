#!/bin/bash
# Starts a local web server for BrewBot, then opens it in Chrome (or the default browser).
# Voice input needs the page to be served from localhost (not opened as a file).
# Keep this window open while you use BrewBot. Close it to stop the server.
cd "$(dirname "$0")"
(sleep 3; open -a "Google Chrome" http://localhost:8000 || open http://localhost:8000) &
python3 -m http.server 8000

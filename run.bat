@echo off
chcp 65001 >nul
cd /d "%~dp0"
python -c "import http.server,pathlib,urllib.parse,webbrowser; s=http.server.ThreadingHTTPServer(('127.0.0.1',0),http.server.SimpleHTTPRequestHandler); url='http://127.0.0.1:'+str(s.server_port)+'/'+urllib.parse.quote('星树来信.html'); print(url,flush=True); webbrowser.open(url); s.serve_forever()"

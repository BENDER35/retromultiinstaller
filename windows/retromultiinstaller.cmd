@echo off
rem Lanzador Windows para retromultiinstaller (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0retromultiinstaller.ps1" %*
exit /b %ERRORLEVEL%

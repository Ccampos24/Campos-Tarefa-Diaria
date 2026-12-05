@echo off
echo Iniciando TaskFlow Backend e Frontend...
start "TaskFlow Backend (3000)" cmd /k "cd /d %~dp0backend && npm install && npm start"
start "TaskFlow Frontend (4200)" cmd /k "cd /d %~dp0frontend && npm install && npm start"
echo Janelas abertas! Aguarde o servidor iniciar e acesse http://localhost:4200
pause

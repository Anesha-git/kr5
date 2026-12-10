@echo off
chcp 65001 >nul
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js не установлен. Скачайте версию LTS на https://nodejs.org и запустите этот файл снова.
  pause
  exit /b
)
if not exist node_modules (
  echo Первый запуск: устанавливаю зависимости, подождите минуту...
  call npm install
)
echo Запускаю сайт. Чтобы остановить, закройте это окно.
call npm run dev
pause

#!/bin/bash
cd "$(dirname "$0")"
if ! command -v node >/dev/null 2>&1; then
  echo "Node.js не установлен. Скачайте версию LTS на https://nodejs.org и запустите файл снова."
  read -n 1 -s -r -p "Нажмите любую клавишу..."
  exit 1
fi
[ -d node_modules ] || { echo "Первый запуск: устанавливаю зависимости..."; npm install; }
npm run dev

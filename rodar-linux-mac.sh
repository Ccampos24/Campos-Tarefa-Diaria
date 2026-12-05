#!/usr/bin/env bash
set -e
ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Iniciando TaskFlow Backend (http://localhost:3000)..."
(cd "$ROOT_DIR/backend" && npm install && npm start) &
BACKEND_PID=$!

echo "Iniciando TaskFlow Frontend (http://localhost:4200)..."
(cd "$ROOT_DIR/frontend" && npm install && npm start) &
FRONTEND_PID=$!

trap "kill $BACKEND_PID $FRONTEND_PID 2>/dev/null || true" EXIT
wait

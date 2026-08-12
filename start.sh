#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

echo "Installing backend…"
(cd backend && npm install)

echo "Installing and building web app…"
(cd web && npm install && npm run build)

if [ ! -f backend/.env ]; then
  cp backend/.env.example backend/.env
  echo "Created backend/.env — change JWT_SECRET before going public."
fi

echo
echo "BizAI is starting on http://localhost:8080"
echo "Demo: malik@bizai.pk  /  Malik@123"
echo
cd backend && npm start

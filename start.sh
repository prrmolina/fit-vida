#!/bin/bash

echo "================================"
echo "   FIT VIDA - Iniciando app...  "
echo "================================"
echo ""

# Check for Node.js
if ! command -v node &> /dev/null; then
  echo "Node.js nao encontrado."
  echo "Por favor, instale em: https://nodejs.org"
  echo ""
  read -p "Pressione Enter para abrir o site de download..."
  open "https://nodejs.org" 2>/dev/null || xdg-open "https://nodejs.org" 2>/dev/null
  exit 1
fi

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
  echo "Instalando dependencias (apenas na primeira vez)..."
  npm install
  echo ""
fi

echo "Abrindo o app no navegador..."
echo "Para encerrar, pressione Ctrl+C"
echo ""

# Open browser after a short delay
(sleep 2 && open "http://localhost:5173" 2>/dev/null || xdg-open "http://localhost:5173" 2>/dev/null) &

npm run dev

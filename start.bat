@echo off
title FIT VIDA

echo ================================
echo    FIT VIDA - Iniciando app...
echo ================================
echo.

:: Check for Node.js
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo Node.js nao encontrado.
    echo Por favor, instale em: https://nodejs.org
    echo.
    pause
    start https://nodejs.org
    exit /b 1
)

:: Install dependencies if needed
if not exist "node_modules\" (
    echo Instalando dependencias ^(apenas na primeira vez^)...
    npm install
    echo.
)

echo Abrindo o app no navegador...
echo Para encerrar, feche esta janela.
echo.

:: Open browser after a short delay
start "" cmd /c "timeout /t 2 >nul && start http://localhost:5173"

npm run dev

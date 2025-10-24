@echo off
echo ========================================
echo   Servidor HTTP Local para HTML5
echo ========================================
echo.
echo Iniciando servidor en http://localhost:8000
echo.
echo Instrucciones:
echo 1. Abre tu navegador
echo 2. Ve a: http://localhost:8000
echo 3. Para detener el servidor: Ctrl+C
echo.
echo ========================================
echo.

cd build\web
python -m http.server 8000

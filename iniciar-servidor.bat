@echo off
echo ========================================
echo   SERVIDOR DE PRESENTACION BOB-A-THON
echo ========================================
echo.
echo Iniciando servidor local...
echo.

cd /d "%~dp0"

echo Tu presentacion estara disponible en:
echo.
echo   http://localhost:8000/presentacion.html
echo.
echo Para compartir en tu red local:
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set IP=%%a
    set IP=!IP:~1!
    echo   http://!IP!:8000/presentacion.html
)
echo.
echo Presiona Ctrl+C para detener el servidor
echo ========================================
echo.

python -m http.server 8000

pause

@REM Made with Bob

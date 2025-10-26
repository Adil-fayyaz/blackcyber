@echo off
echo ========================================
echo BLACK CYBER - SERVER DOWNLOAD APK
echo ========================================
echo.
echo Avvio server HTTP locale...
echo.
echo Copia questo indirizzo nel browser del telefono:
echo.
ipconfig | findstr IPv4
echo.
echo Poi aggiungi :8000 alla fine
echo Esempio: http://192.168.1.100:8000
echo.
echo Clicca su "app-debug.apk" per scaricare
echo.
echo ========================================
echo.

cd build\app\outputs\flutter-apk
python -m http.server 8000

pause



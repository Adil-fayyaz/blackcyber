@echo off
echo ========================================
echo BLACK CYBER - INSTALLAZIONE AUTOMATICA
echo ========================================
echo.

set ADB="C:\Users\adil\AppData\Local\Android\sdk\platform-tools\adb.exe"
set APK="C:\Users\adil\Desktop\blackcyber\build\app\outputs\flutter-apk\app-debug.apk"

echo Cercando dispositivi connessi...
%ADB% devices
echo.

echo In attesa del telefono...
%ADB% wait-for-device
echo.

echo Telefono trovato! Installazione in corso...
%ADB% install -r %APK%
echo.

echo Avvio dell'app...
%ADB% shell am start -n com.example.blackcyber/.MainActivity
echo.

echo ========================================
echo INSTALLAZIONE COMPLETATA!
echo ========================================
pause



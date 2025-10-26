@echo off
chcp 65001 >nul
cls
echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║                                                          ║
echo ║        📱 BLACK CYBER - INSTALLATORE TELEFONO 📱         ║
echo ║                                                          ║
echo ╚══════════════════════════════════════════════════════════╝
echo.

REM Trova l'APK più recente sul Desktop
for /f "delims=" %%a in ('dir /b /od "%USERPROFILE%\Desktop\BLACK_CYBER_v*.apk" 2^>nul') do set "LATEST_APK=%%a"

if "%LATEST_APK%"=="" (
    echo ❌ Nessun APK trovato sul Desktop
    echo.
    echo Genera prima un APK usando: GENERA_APK_PULITO.bat
    pause
    exit /b 1
)

echo 📦 APK trovato: %LATEST_APK%
echo.
echo 🔌 Controllo connessione telefono...
echo.

"%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" devices

echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║                                                          ║
echo ║   SCEGLI MODALITÀ DI INSTALLAZIONE:                     ║
echo ║                                                          ║
echo ║   1. USB (telefono connesso con Debug USB attivo)       ║
echo ║   2. Manuale (copia APK e installa sul telefono)        ║
echo ║   3. Annulla                                             ║
echo ║                                                          ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
choice /c 123 /n /m "Scegli [1/2/3]: "

if errorlevel 3 exit /b 0
if errorlevel 2 goto manuale
if errorlevel 1 goto usb

:usb
echo.
echo [1/2] 🗑️ Disinstallazione app vecchia...
"%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" uninstall com.example.blackcyber 2>nul
echo.
echo [2/2] 📲 Installazione nuova versione...
"%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe" install "%USERPROFILE%\Desktop\%LATEST_APK%"
if errorlevel 1 (
    echo.
    echo ❌ Installazione fallita
    echo.
    echo Possibili cause:
    echo • Telefono non connesso
    echo • Debug USB non attivo
    echo • Driver USB non installati
    echo.
    echo Prova modalità manuale (opzione 2)
    pause
    exit /b 1
)
echo.
echo ✅ Installazione completata!
pause
exit /b 0

:manuale
echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║                                                          ║
echo ║   📋 ISTRUZIONI INSTALLAZIONE MANUALE:                   ║
echo ║                                                          ║
echo ║   1. Vai sul Desktop                                     ║
echo ║   2. Trova file: %LATEST_APK%
echo ║   3. Invia file via WhatsApp/Telegram/Email              ║
echo ║   4. Sul telefono, apri il file ricevuto                 ║
echo ║   5. Se chiede, attiva "Installa da fonti sconosciute"  ║
echo ║   6. Click su INSTALLA                                   ║
echo ║   7. Android disinstallerà automaticamente la vecchia    ║
echo ║                                                          ║
echo ║   ⚠️  IMPORTANTE:                                        ║
echo ║   Se l'app vecchia non si aggiorna, disinstallala        ║
echo ║   manualmente prima di installare la nuova.              ║
echo ║                                                          ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
echo Premi un tasto per aprire la cartella Desktop...
pause >nul
explorer "%USERPROFILE%\Desktop"
exit /b 0


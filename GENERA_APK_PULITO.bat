@echo off
chcp 65001 >nul
cls
echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║                                                          ║
echo ║           🔥 BLACK CYBER - APK GENERATOR 🔥              ║
echo ║                                                          ║
echo ║   ⚡ Questo script genera un APK PULITO con:            ║
echo ║   • Cache completamente pulita                           ║
echo ║   • VersionCode incrementato automaticamente             ║
echo ║   • Tutte le nuove funzionalità incluse                  ║
echo ║                                                          ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
echo.

cd /d "%~dp0"

echo [1/6] 📦 Pulizia cache Flutter...
echo.
call flutter clean
if errorlevel 1 (
    echo ❌ ERRORE: Flutter clean fallito
    pause
    exit /b 1
)

echo.
echo [2/6] 🗑️ Eliminazione build Android e cache Gradle...
echo.
rmdir /s /q "android\.gradle" 2>nul
rmdir /s /q "android\app\build" 2>nul
rmdir /s /q "android\build" 2>nul
rmdir /s /q "build" 2>nul
del /f /q "android\local.properties" 2>nul
echo Pulizia cache Gradle globale (se esiste)...
rmdir /s /q "%USERPROFILE%\.gradle\caches\transforms-3" 2>nul

echo.
echo [3/6] 📥 Download dipendenze...
echo.
call flutter pub get
if errorlevel 1 (
    echo ❌ ERRORE: Flutter pub get fallito
    pause
    exit /b 1
)

echo.
echo [4/6] 🔄 Incremento automatico versionCode...
echo.
powershell -ExecutionPolicy Bypass -Command "$content = Get-Content 'pubspec.yaml' -Raw; if ($content -match 'version:\s+(\d+\.\d+\.\d+)\+(\d+)') { $major = $matches[1]; $code = [int]$matches[2] + 1; $newVersion = \"version: $major+$code\"; $content = $content -replace 'version:\s+\d+\.\d+\.\d+\+\d+', $newVersion; Set-Content 'pubspec.yaml' -Value $content -NoNewline; Write-Host \"✅ VersionCode incrementato: $major+$code\" -ForegroundColor Green } else { Write-Host \"❌ Formato versione non trovato\" -ForegroundColor Red; exit 1 }"
if errorlevel 1 (
    echo ❌ ERRORE: Incremento versione fallito
    pause
    exit /b 1
)

echo.
echo [5/6] 🔨 Compilazione APK (può richiedere 3-5 minuti)...
echo.
call flutter build apk --release
if errorlevel 1 (
    echo ❌ ERRORE: Build fallita
    pause
    exit /b 1
)

echo.
echo [6/6] 📋 Copia APK sul Desktop...
echo.

REM Leggi versione da pubspec.yaml
for /f "tokens=2 delims=+" %%a in ('findstr /r "version:" pubspec.yaml') do set VERSION=%%a

REM Rimuovi spazi
set VERSION=%VERSION: =%

REM Copia APK sul Desktop con nome versione
copy /y "build\app\outputs\flutter-apk\app-release.apk" "%USERPROFILE%\Desktop\BLACK_CYBER_v%VERSION%.apk"

echo.
echo ╔══════════════════════════════════════════════════════════╗
echo ║                                                          ║
echo ║                   ✅ COMPLETATO! ✅                      ║
echo ║                                                          ║
echo ║   📱 APK generato: Desktop\BLACK_CYBER_v%VERSION%.apk
echo ║                                                          ║
echo ║   🎯 PROSSIMI PASSI:                                     ║
echo ║   1. Disinstalla app vecchia dal telefono               ║
echo ║   2. Installa BLACK_CYBER_v%VERSION%.apk
echo ║   3. Tutte le nuove funzionalità saranno visibili!      ║
echo ║                                                          ║
echo ╚══════════════════════════════════════════════════════════╝
echo.
pause


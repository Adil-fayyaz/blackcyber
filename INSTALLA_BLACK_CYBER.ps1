# BLACK CYBER - Installazione Automatica
Write-Host "========================================" -ForegroundColor Green
Write-Host "BLACK CYBER - INSTALLAZIONE AUTOMATICA" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

$adb = "C:\Users\adil\AppData\Local\Android\sdk\platform-tools\adb.exe"
$apk = "C:\Users\adil\Desktop\blackcyber\build\app\outputs\flutter-apk\app-debug.apk"

Write-Host "Verifico dispositivi connessi..." -ForegroundColor Yellow
& $adb devices
Write-Host ""

$devices = & $adb devices | Select-String "device$"
if ($devices.Count -gt 1) {
    Write-Host "Telefono trovato! Installazione in corso..." -ForegroundColor Green
    & $adb install -r $apk
    Write-Host ""
    Write-Host "Avvio BLACK CYBER..." -ForegroundColor Green
    & $adb shell am start -n com.example.blackcyber/.MainActivity
    Write-Host ""
    Write-Host "INSTALLAZIONE COMPLETATA!" -ForegroundColor Green
} else {
    Write-Host "NESSUN TELEFONO CONNESSO!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Collega il telefono e riprova." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Premi un tasto per chiudere..." -ForegroundColor Cyan
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")



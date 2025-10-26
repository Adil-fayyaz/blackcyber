# BLACK CYBER - INSTALLAZIONE

## METODO 1: Script Automatico (VELOCE)

1. **Collega il telefono al PC** via USB
2. **Attiva Debug USB** sul telefono
3. **Doppio clic** su: `INSTALLA_BLACK_CYBER.bat`
4. Fatto! L'app si installerà automaticamente

---

## METODO 2: ADB Manuale

```bash
adb devices
adb install -r app-debug.apk
adb shell am start -n com.example.blackcyber/.MainActivity
```

---

## METODO 3: Trasferimento Diretto

1. Copia il file `app-debug.apk` sul telefono
2. Apri il file sul telefono
3. Clicca "Installa"

---

## File APK:
`C:\Users\adil\Desktop\blackcyber\build\app\outputs\flutter-apk\app-debug.apk`

## App: BLACK CYBER 🌍
Messaggistica globale con Device ID



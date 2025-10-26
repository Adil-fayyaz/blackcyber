# ⚡ Black Cyber - Quick Start

Guida ultra-rapida per far partire l'app in 5 minuti.

## 📋 Prerequisiti

```bash
# Verifica Flutter
flutter doctor

# Installa Firebase CLI
npm install -g firebase-tools
```

## 🚀 Setup (3 comandi)

```bash
# 1. Configura Firebase
dart pub global activate flutterfire_cli
flutterfire configure

# 2. Installa dipendenze
flutter pub get

# 3. Run!
flutter run
```

## 🔥 Firebase Setup

### 1. Crea progetto

- https://console.firebase.google.com/
- "Aggiungi progetto" → Nome: BlackCyber

### 2. Abilita Firestore

- Firestore Database → "Crea database"
- Modalità: Test
- Region: europe-west1

### 3. Deploy regole

```bash
firebase login
firebase deploy --only firestore:rules
```

## 👤 Primo utilizzo

### Registra utente

1. Run app → Inserisci nome → Registrati
2. Vedrai: "In attesa di approvazione"

### Approva utente

Firebase Console → Firestore → users → [tuo utente]

Cambia:
```
isApproved: false  →  true
```

### Accedi

Riapri app → Accesso automatico! 🎉

## 🧪 Test con 2 dispositivi

Terminal 1:
```bash
flutter run -d emulator-5554
```

Terminal 2:
```bash
flutter run -d <device-id>
```

Approva entrambi su Firestore.

## ❌ Problemi?

### "Firebase not initialized"
```bash
flutterfire configure
flutter clean && flutter pub get
```

### "Permission denied"
Verifica che utente sia approvato (`isApproved: true`)

### "Device ID unknown"
Verifica `AndroidManifest.xml` ha permesso `READ_PHONE_STATE`

## 📖 Documentazione completa

Leggi `README.md` e `SETUP_GUIDE.md` per dettagli completi.

---

**Fatto! Ora chatta in sicurezza! 🔒**






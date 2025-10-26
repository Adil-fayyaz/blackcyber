# 🚀 Guida Rapida al Setup - Black Cyber

Questa guida ti accompagnerà passo-passo nel setup completo dell'app Black Cyber.

## ⚡ Quick Start (5 minuti)

### 1. Prerequisiti

Assicurati di avere installato:
- ✅ Flutter SDK: `flutter doctor`
- ✅ Firebase CLI: `npm install -g firebase-tools`
- ✅ Android Studio / Xcode

### 2. Setup Firebase in 3 passi

#### Passo 1: Crea progetto Firebase

```bash
# Apri browser
https://console.firebase.google.com/

# Clicca "Aggiungi progetto"
# Nome: BlackCyber (o quello che vuoi)
# Segui wizard
```

#### Passo 2: Abilita Firestore

```
Firebase Console → Firestore Database → Crea database
Modalità: Test (o Produzione)
Region: europe-west1 (o la più vicina)
```

#### Passo 3: Configura app con FlutterFire

```bash
# Installa FlutterFire CLI
dart pub global activate flutterfire_cli

# Configura (segui wizard)
flutterfire configure

# Installa dipendenze
flutter pub get
```

### 3. Deploy Firestore Rules

```bash
firebase deploy --only firestore:rules
```

### 4. Esegui l'app

```bash
flutter run
```

---

## 📖 Setup Dettagliato

### Parte 1: Firebase Project Setup

#### 1.1 Crea progetto

1. Vai su [Firebase Console](https://console.firebase.google.com/)
2. Clicca "Aggiungi progetto"
3. Nome progetto: `BlackCyber` (o personalizzato)
4. Abilita Google Analytics (opzionale)
5. Crea progetto

#### 1.2 Aggiungi app Android

1. Nel progetto, clicca icona Android
2. **Package Android:** `com.example.blackcyber`
   - ⚠️ Deve corrispondere a quello in `android/app/build.gradle`
3. **Nome app (opzionale):** Black Cyber
4. Scarica `google-services.json`
5. Posiziona in `android/app/google-services.json`
6. Clicca "Avanti" fino a completare

#### 1.3 (Opzionale) Aggiungi app iOS

1. Clicca icona iOS
2. **iOS bundle ID:** `com.example.blackcyber`
3. Scarica `GoogleService-Info.plist`
4. Aggiungi a `ios/Runner/` tramite Xcode
5. Completa wizard

### Parte 2: Firestore Database

#### 2.1 Crea database

```
Firebase Console → Firestore Database → Crea database
```

Scegli:
- **Modalità:**
  - Test (regole permissive, scadono dopo 30 giorni) ← Usa questa per sviluppo
  - Produzione (regole restrittive)
- **Location:** europe-west1 o la più vicina

#### 2.2 Struttura iniziale

Non serve creare collections manualmente, l'app le creerà automaticamente:
- `users` - Utenti registrati
- `group_messages` - Messaggi chat di gruppo
- `private_chats` - Chat private

#### 2.3 Deploy Security Rules

Opzione A - Da terminale (raccomandato):
```bash
firebase deploy --only firestore:rules
```

Opzione B - Manuale:
1. Firestore → Regole
2. Copia contenuto da `firestore.rules`
3. Pubblica

### Parte 3: Firebase Functions (Opzionale)

Le Functions servono per:
- Notifiche quando un utente si registra
- Logging eventi
- Pulizia automatica messaggi vecchi
- API per approvazione utenti

#### 3.1 Installa Firebase CLI

```bash
npm install -g firebase-tools
```

#### 3.2 Login

```bash
firebase login
```

#### 3.3 Inizializza progetto

```bash
# Nella root del progetto
firebase init

# Seleziona:
# - Functions
# - Firestore
# - Usa progetto esistente (quello creato)
# - JavaScript
# - ESLint: Yes
# - Install dependencies: Yes
```

⚠️ **Attenzione:** Questo sovrascriverà i file in `firebase/functions/`. 

**Alternativa:** Salta l'init e usa direttamente i file già presenti in `firebase/functions/`.

#### 3.4 Installa dipendenze Functions

```bash
cd firebase/functions
npm install
cd ../..
```

#### 3.5 Deploy Functions

```bash
firebase deploy --only functions
```

Aspetta il deploy (1-2 minuti). Vedrai gli URL delle functions:
```
✔  functions[onUserCreated]: Successful create operation.
✔  functions[approveUser]: https://REGION-PROJECT.cloudfunctions.net/approveUser
```

### Parte 4: Configurazione App

#### 4.1 Verifica package name

File: `android/app/build.gradle`
```gradle
android {
    defaultConfig {
        applicationId "com.example.blackcyber"  // ← Deve corrispondere a Firebase
    }
}
```

#### 4.2 Verifica permessi Android

File: `android/app/src/main/AndroidManifest.xml`

Già configurato con:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.READ_PHONE_STATE"/>
```

#### 4.3 Installa dipendenze Flutter

```bash
flutter pub get
```

### Parte 5: Test e Run

#### 5.1 Verifica configurazione

```bash
flutter doctor
```

Risolvi eventuali problemi segnalati.

#### 5.2 Connetti device/emulatore

Android:
```bash
# Lista devices
flutter devices

# Avvia emulatore (se non già avviato)
flutter emulators --launch <emulator_id>
```

iOS (solo macOS):
```bash
open -a Simulator
```

#### 5.3 Run app

```bash
flutter run
```

Primo avvio compilerà (~2-3 minuti).

### Parte 6: Primo utilizzo

#### 6.1 Registrazione

1. Apri app
2. L'app rileva automaticamente il Device ID
3. Inserisci un nome (es. "Admin")
4. Clicca "REGISTRATI"
5. Vedrai "In attesa di approvazione"

#### 6.2 Approvazione utente

Vai su Firebase Console:

```
Firestore → users → [seleziona documento utente]
```

Campi visibili:
```
androidId: "abc123..."
name: "Admin"
isApproved: false  ← Clicca e cambia a true
createdAt: 1234567890
```

Modifica `isApproved` da `false` a `true` e salva.

#### 6.3 Accesso

1. Riapri l'app (o clicca "Riprova")
2. Accesso automatico → Chat di Gruppo!

#### 6.4 Test chat

1. Invia messaggio in chat di gruppo
2. Apri drawer laterale (icona menu in alto a sinistra)
3. Per chat privata: registra un secondo dispositivo/emulatore

---

## 🔧 Test con più dispositivi

### Opzione 1: Due emulatori Android

Terminal 1:
```bash
flutter emulators --launch Pixel_4_API_30
flutter run -d emulator-5554
```

Terminal 2:
```bash
flutter emulators --launch Pixel_5_API_31
flutter run -d emulator-5556
```

### Opzione 2: Emulatore + Device fisico

```bash
# Emulatore
flutter run -d emulator-5554

# Device fisico (USB debugging abilitato)
flutter run -d <device-id>
```

### Approva entrambi gli utenti

Per ogni utente, vai su Firestore e imposta `isApproved: true`.

---

## 🎯 Checklist Setup Completo

- [ ] Flutter SDK installato
- [ ] Firebase CLI installato
- [ ] Progetto Firebase creato
- [ ] Firestore abilitato
- [ ] App Android aggiunta a Firebase
- [ ] `google-services.json` in `android/app/`
- [ ] `flutterfire configure` eseguito
- [ ] Firestore rules deployate
- [ ] `flutter pub get` eseguito
- [ ] Functions deployate (opzionale)
- [ ] App eseguita con `flutter run`
- [ ] Utente registrato e approvato
- [ ] Chat testata

---

## ❓ FAQ e Troubleshooting

### Q: "PlatformException: Unable to detect device id"

**A:** Verifica permessi in `AndroidManifest.xml` e riavvia app.

### Q: "Firebase not initialized"

**A:** 
```bash
# Riesegui configurazione
flutterfire configure
flutter pub get
flutter clean
flutter run
```

### Q: "Permission denied" su Firestore

**A:** Verifica che:
1. Firestore rules siano deployate
2. Utente sia approvato (`isApproved: true`)
3. Modalità non sia in test mode scaduto

### Q: Messaggi non si aggiornano in tempo reale

**A:** 
- Controlla connessione internet
- Verifica Firestore rules
- Riavvia app

### Q: Come resettare tutto?

```bash
# Flutter
flutter clean
flutter pub get

# Firebase (RE-DEPLOY rules)
firebase deploy --only firestore:rules

# Firestore (ELIMINA tutti i dati)
Firebase Console → Firestore → Elimina collection users e messages
```

---

## 🚀 Next Steps

Dopo il setup:

1. **Personalizza UI**: Modifica colori in `lib/main.dart`
2. **Aggiungi features**: Notifiche push, audio/video, condivisione file
3. **Implementa admin panel**: Web app per gestire utenti
4. **Deploy produzione**: Build APK/AAB per Google Play
5. **Monitoring**: Abilita Firebase Crashlytics e Analytics

---

## 📚 Risorse Utili

- [Flutter Docs](https://docs.flutter.dev/)
- [Firebase Docs](https://firebase.google.com/docs)
- [FlutterFire](https://firebase.flutter.dev/)
- [Firestore Security Rules](https://firebase.google.com/docs/firestore/security/get-started)

---

**Buon coding! 🚀**






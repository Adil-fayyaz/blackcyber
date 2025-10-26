# Black Cyber - App di Messaggistica Sicura

![Black Cyber](https://img.shields.io/badge/Black-Cyber-00FF88?style=for-the-badge)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)

**Black Cyber** è un'app di messaggistica mobile sicura che utilizza l'identificazione univoca del dispositivo (Android ID) per autenticazione e approvazione manuale dal server. Nessuna password richiesta!

## 🚀 Funzionalità

- ✅ **Autenticazione basata su Device ID** (Android ID)
- 💬 **Chat di Gruppo** in tempo reale
- 🔒 **Chat Private** 1-to-1
- 👥 **Lista utenti approvati**
- 🛡️ **Sistema di approvazione manuale** degli utenti
- 🎨 **UI moderna** con tema dark e effetti neon
- 📱 **Responsive e ottimizzata**

## 📋 Requisiti

- Flutter SDK (>=3.0.0)
- Firebase Project (Firestore + Functions)
- Android Studio / Xcode
- Node.js (per Firebase Functions)

## 🔧 Setup Iniziale

### 1. Clona il progetto

```bash
git clone <repository-url>
cd blackcyber
```

### 2. Installa dipendenze Flutter

```bash
flutter pub get
```

### 3. Configura Firebase

#### 3.1 Crea un progetto Firebase

1. Vai su [Firebase Console](https://console.firebase.google.com/)
2. Clicca su "Aggiungi progetto"
3. Segui la procedura guidata

#### 3.2 Aggiungi app Android

1. Nel progetto Firebase, clicca su "Aggiungi app" → Android
2. Inserisci il package name: `com.example.blackcyber` (o il tuo)
3. Scarica il file `google-services.json`
4. Posiziona `google-services.json` in `android/app/`

#### 3.3 Configura FlutterFire CLI (raccomandato)

```bash
# Installa FlutterFire CLI
dart pub global activate flutterfire_cli

# Configura Firebase per Flutter
flutterfire configure
```

Seleziona il progetto Firebase e le piattaforme (Android/iOS).

#### 3.4 Abilita Firestore

1. Vai su Firebase Console → Firestore Database
2. Clicca "Crea database"
3. Scegli modalità di test (o produzione con regole personalizzate)
4. Seleziona una region (es. europe-west1)

#### 3.5 Configura le regole di sicurezza Firestore

Vai su Firestore → Regole e sostituisci con il contenuto di `firestore.rules`:

```
firebase deploy --only firestore:rules
```

Oppure copia manualmente il contenuto da `firestore.rules`.

### 4. Configura Firebase Functions (Opzionale ma consigliato)

#### 4.1 Installa Firebase CLI

```bash
npm install -g firebase-tools
```

#### 4.2 Login a Firebase

```bash
firebase login
```

#### 4.3 Inizializza Firebase Functions

```bash
firebase init functions
```

Scegli:
- Progetto esistente (quello creato)
- Linguaggio: JavaScript
- ESLint: Sì
- Installa dipendenze: Sì

**Nota:** I file delle functions sono già presenti in `firebase/functions/`, quindi puoi saltare l'init se non vuoi sovrascrivere.

#### 4.4 Installa dipendenze Functions

```bash
cd firebase/functions
npm install
cd ../..
```

#### 4.5 Deploy Functions

```bash
firebase deploy --only functions
```

### 5. Build e Run

#### Android

```bash
flutter run
```

#### iOS (richiede macOS)

```bash
cd ios
pod install
cd ..
flutter run
```

## 🏗️ Struttura del Progetto

```
blackcyber/
├── lib/
│   ├── main.dart                    # Entry point
│   ├── models/                      # Data models
│   │   ├── user_model.dart
│   │   ├── message_model.dart
│   │   └── chat_model.dart
│   ├── services/                    # Business logic
│   │   ├── auth_service.dart        # Autenticazione
│   │   ├── device_service.dart      # Device ID detection
│   │   ├── firestore_service.dart   # Database operations
│   │   └── chat_service.dart        # Chat logic
│   ├── screens/                     # UI Screens
│   │   ├── splash_screen.dart
│   │   ├── registration_screen.dart
│   │   ├── group_chat_screen.dart
│   │   └── private_chat_screen.dart
│   └── widgets/                     # Reusable widgets
│       ├── message_bubble.dart
│       ├── chat_input.dart
│       └── user_list_drawer.dart
├── android/
│   └── app/src/main/AndroidManifest.xml
├── firebase/
│   └── functions/                   # Cloud Functions
│       ├── index.js
│       └── package.json
├── firestore.rules                  # Security rules
├── firestore.indexes.json           # Database indexes
├── firebase.json
└── pubspec.yaml
```

## 📊 Database Structure

### Firestore Collections

#### `users`
```json
{
  "androidId": "1234abcd...",
  "name": "NomeUtente",
  "isApproved": false,
  "createdAt": 1234567890
}
```

#### `group_messages`
```json
{
  "senderId": "userId123",
  "senderName": "Nome",
  "text": "Messaggio",
  "timestamp": 1234567890
}
```

#### `private_chats/{chatId}/messages`
```json
{
  "senderId": "userId123",
  "text": "Messaggio privato",
  "timestamp": 1234567890
}
```

## 👤 Gestione Utenti

### Flusso di registrazione

1. **Utente apre l'app** → Device ID rilevato automaticamente
2. **Inserisce il nome** → Dati inviati a Firestore
3. **Stato: "In attesa di approvazione"**
4. **Admin approva** → Utente può accedere

### Come approvare un utente

#### Metodo 1: Firebase Console (Manuale)

1. Vai su Firebase Console → Firestore
2. Apri la collection `users`
3. Trova l'utente da approvare
4. Modifica il campo `isApproved` da `false` a `true`
5. Salva

#### Metodo 2: HTTP Function (Automatico)

```bash
curl -X POST https://REGION-PROJECT_ID.cloudfunctions.net/approveUser \
  -H "Content-Type: application/json" \
  -d '{
    "userId": "USER_ID_FROM_FIRESTORE",
    "adminSecret": "your-secret-key-here"
  }'
```

**Nota:** Imposta `adminSecret` nelle Firebase Functions config:

```bash
firebase functions:config:set admin.secret="your-secret-key-here"
firebase deploy --only functions
```

#### Metodo 3: Crea pannello admin (Opzionale)

Puoi creare una web app per gestire le approvazioni utenti.

## 🔐 Sicurezza

### Device ID

- **Android:** Utilizza `android.id` (unico per ogni installazione)
- **iOS:** Utilizza `identifierForVendor` (unico per vendor)

### Firestore Security Rules

Le regole in `firestore.rules` garantiscono:
- Solo utenti approvati possono leggere/scrivere messaggi
- Nuovi utenti possono solo registrarsi
- Nessuno può modificare lo stato di approvazione (solo admin via console)

### Best Practices

1. **Non esporre mai i secret** nel codice
2. **Usa Firebase App Check** per proteggere da abuse
3. **Implementa rate limiting** nelle Functions
4. **Abilita Cloud Armor** per protezione DDoS

## 🎨 Personalizzazione

### Colori

Modifica i colori in `lib/main.dart`:

```dart
ColorScheme.dark(
  primary: Color(0xFF00FF88),      // Verde neon
  secondary: Color(0xFF00D9FF),    // Cyan
  surface: Color(0xFF1A1A1A),
  background: Color(0xFF0A0A0A),
)
```

### Nome e Package

1. Modifica `pubspec.yaml`:
```yaml
name: your_app_name
```

2. Cambia package in Android (`android/app/build.gradle`):
```gradle
applicationId "com.yourcompany.yourapp"
```

3. Aggiorna `AndroidManifest.xml` e altri file di config

## 🐛 Troubleshooting

### Errore: "Firebase not initialized"

Assicurati di aver eseguito `flutterfire configure` e che `google-services.json` sia presente.

### Errore: "Permission denied" su Firestore

Controlla le Firestore rules e verifica che l'utente sia approvato (`isApproved: true`).

### Device ID restituisce "unknown"

Verifica i permessi in `AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.READ_PHONE_STATE"/>
```

### L'app non riceve messaggi in tempo reale

Controlla la connessione internet e verifica che Firestore sia abilitato nel progetto Firebase.

## 📱 Build per Produzione

### Android APK

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (Google Play)

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### iOS (richiede macOS)

```bash
flutter build ios --release
```

Apri `ios/Runner.xcworkspace` in Xcode per archiviare e distribuire.

## 📄 Licenza

MIT License - Sentiti libero di usare e modificare questo progetto.

## 🤝 Contributi

Contributi, issues e feature requests sono benvenuti!

## 📞 Support

Per domande o supporto, apri una issue su GitHub.

---

**Sviluppato con ❤️ e Flutter**






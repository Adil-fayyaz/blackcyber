# 📁 Black Cyber - Struttura del Progetto

## Panoramica

```
blackcyber/
├── 📱 lib/                          # Codice sorgente Flutter
├── 🤖 android/                      # Configurazione Android
├── 🍎 ios/                          # Configurazione iOS (da generare)
├── 🔥 firebase/                     # Firebase Functions
├── ⚙️ Configurazione
└── 📚 Documentazione
```

## Struttura Dettagliata

### 📱 lib/ - Codice Flutter

```
lib/
├── main.dart                        # Entry point dell'app
│
├── models/                          # Data Models
│   ├── user_model.dart              # Modello utente (androidId, name, isApproved)
│   ├── message_model.dart           # Modello messaggio (senderId, text, timestamp)
│   └── chat_model.dart              # Modello chat (chatId, users)
│
├── services/                        # Business Logic Layer
│   ├── auth_service.dart            # Gestione autenticazione e stato utente
│   ├── device_service.dart          # Lettura Device ID (Android/iOS)
│   ├── firestore_service.dart       # Operazioni CRUD su Firestore
│   └── chat_service.dart            # Logica chat (gruppo e private)
│
├── screens/                         # UI Screens
│   ├── splash_screen.dart           # Schermata iniziale + controllo auth
│   ├── registration_screen.dart    # Form registrazione nome utente
│   ├── group_chat_screen.dart       # Chat di gruppo principale
│   └── private_chat_screen.dart    # Chat privata 1-to-1
│
└── widgets/                         # Componenti Riusabili
    ├── message_bubble.dart          # Bolla messaggio con stile custom
    ├── chat_input.dart              # Input testuale + pulsante invio
    └── user_list_drawer.dart        # Drawer laterale con lista utenti
```

### 🤖 android/ - Configurazione Android

```
android/
├── app/
│   ├── src/main/
│   │   ├── AndroidManifest.xml      # Permessi (INTERNET, READ_PHONE_STATE)
│   │   └── kotlin/                  # MainActivity (auto-generato)
│   └── build.gradle                 # Config app (package, versions, Firebase)
├── build.gradle                     # Config progetto (dependencies)
├── settings.gradle                  # Plugin management
└── gradle.properties                # Proprietà Gradle
```

**Importante:** 
- `google-services.json` va in `android/app/` (scaricato da Firebase)

### 🍎 ios/ - Configurazione iOS

```
ios/
├── Runner/
│   ├── Info.plist                   # Configurazione app iOS
│   ├── AppDelegate.swift            # Entry point iOS
│   └── GoogleService-Info.plist     # Config Firebase iOS
└── Podfile                          # Dipendenze CocoaPods
```

**Generazione:**
```bash
flutter create --platforms=ios .
```

### 🔥 firebase/ - Backend

```
firebase/
└── functions/
    ├── index.js                     # Cloud Functions:
    │                                  - onUserCreated (notifica registrazione)
    │                                  - onUserApproved (notifica approvazione)
    │                                  - approveUser (HTTP endpoint)
    │                                  - cleanOldMessages (scheduled)
    ├── package.json                 # Dipendenze Node.js
    ├── .eslintrc.js                 # Configurazione linter
    └── .gitignore                   # Esclusioni git
```

### ⚙️ File di Configurazione

```
root/
├── pubspec.yaml                     # Dipendenze Flutter
├── analysis_options.yaml            # Regole lint Dart
├── firebase.json                    # Config Firebase CLI
├── firestore.rules                  # Security rules Firestore
├── firestore.indexes.json           # Indici database
├── .gitignore                       # Esclusioni git
└── android/app/google-services.json # Config Firebase Android (git-ignored)
```

### 📚 Documentazione

```
root/
├── README.md                        # Documentazione completa
├── SETUP_GUIDE.md                   # Guida setup dettagliata
├── QUICKSTART.md                    # Quick start 5 minuti
└── PROJECT_STRUCTURE.md             # Questo file
```

## 🗃️ Database Structure (Firestore)

### Collection: `users`

```
users/
  {userId}/
    ├── androidId: string            # Device ID univoco
    ├── name: string                 # Nome utente
    ├── isApproved: boolean          # Stato approvazione
    └── createdAt: timestamp         # Data registrazione
```

**Query:**
- Trova utente: `WHERE androidId == 'xxx'`
- Lista approvati: `WHERE isApproved == true`

### Collection: `group_messages`

```
group_messages/
  {messageId}/
    ├── senderId: string             # ID utente mittente
    ├── senderName: string           # Nome mittente
    ├── text: string                 # Testo messaggio
    └── timestamp: timestamp         # Data/ora invio
```

**Query:**
- Messaggi recenti: `ORDER BY timestamp DESC LIMIT 100`

### Collection: `private_chats`

```
private_chats/
  {chatId}/                          # Format: userId1_userId2 (ordinato)
    └── messages/
        {messageId}/
          ├── senderId: string
          ├── text: string
          └── timestamp: timestamp
```

**chatId:** Combinazione ordinata degli userId:
```dart
String chatId = [userId1, userId2].sort().join('_');
// Esempio: "abc123_xyz789"
```

## 📦 Dipendenze

### Flutter (pubspec.yaml)

| Package | Versione | Scopo |
|---------|----------|-------|
| `firebase_core` | ^2.24.2 | Inizializzazione Firebase |
| `cloud_firestore` | ^4.13.6 | Database real-time |
| `device_info_plus` | ^9.1.1 | Lettura Device ID |
| `provider` | ^6.1.1 | State management |
| `intl` | ^0.18.1 | Formattazione date |
| `uuid` | ^4.2.2 | Generazione ID unici |
| `flutter_lints` | ^2.0.0 | Linting (dev) |

### Firebase Functions (package.json)

| Package | Versione | Scopo |
|---------|----------|-------|
| `firebase-admin` | ^11.8.0 | Admin SDK |
| `firebase-functions` | ^4.3.1 | Cloud Functions |

## 🎨 Theme e Styling

### Colori

```dart
ColorScheme.dark(
  primary: Color(0xFF00FF88),        // Verde neon (accent)
  secondary: Color(0xFF00D9FF),      // Cyan (highlight)
  surface: Color(0xFF1A1A1A),        // Grigio scuro (card)
  background: Color(0xFF0A0A0A),     // Nero (sfondo)
)
```

### Font

- Default: Roboto (Material Design)
- Monospace: per Device ID e codici

### Componenti Custom

1. **MessageBubble**
   - Bolle arrotondate
   - Colore diverso per mittente/destinatario
   - Shadow per profondità
   - Avatar circolare

2. **ChatInput**
   - TextField con border radius
   - Pulsante invio con gradient
   - Auto-resize per testo lungo

3. **UserListDrawer**
   - Header con gradient
   - Lista scrollabile utenti
   - Avatar colorato con iniziali

## 🔐 Security

### Firestore Rules

```javascript
// Solo utenti approvati possono leggere/scrivere
match /group_messages/{messageId} {
  allow read: if isApproved(request.auth.uid);
  allow create: if isApproved(request.auth.uid) &&
                   validMessage(request.resource.data);
}

function isApproved(userId) {
  return get(/users/$(userId)).data.isApproved == true;
}
```

### Android Permissions

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.READ_PHONE_STATE"/>
```

**READ_PHONE_STATE** necessario per `android.id`

## 🚀 Build e Deploy

### Development

```bash
flutter run                          # Debug mode
flutter run --profile                # Profile mode (performance)
```

### Production

```bash
# Android APK
flutter build apk --release

# Android App Bundle (Google Play)
flutter build appbundle --release

# iOS (macOS only)
flutter build ios --release
```

### Firebase Deploy

```bash
# Deploy tutto
firebase deploy

# Deploy selettivo
firebase deploy --only firestore:rules
firebase deploy --only functions
```

## 📊 Flusso Dati

### Registrazione

```
User → RegistrationScreen
  → AuthService.register(name)
    → DeviceService.getDeviceId()
    → FirestoreService.registerUser(androidId, name)
      → Firestore: users/{userId}
        → isApproved: false
```

### Login Automatico

```
SplashScreen → AuthService.checkAuthStatus()
  → DeviceService.getDeviceId()
  → FirestoreService.getUserByAndroidId()
    → if isApproved: true → GroupChatScreen
    → if isApproved: false → Pending dialog
    → if not found → RegistrationScreen
```

### Invio Messaggio

```
User → ChatInput.onSend(text)
  → ChatService.sendGroupMessage(text)
    → FirestoreService.sendGroupMessage(message)
      → Firestore: group_messages/{messageId}
        → StreamBuilder aggiorna UI in tempo reale
```

## 🧪 Testing

### Unit Tests

```bash
flutter test
```

### Integration Tests

```bash
flutter drive --target=test_driver/app.dart
```

### Firebase Emulators

```bash
firebase emulators:start
```

Configura app per usare emulatori:
```dart
FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);
```

## 📈 Monitoring

### Firebase Console

- **Authentication:** N/A (custom device-based)
- **Firestore:** Visualizza dati, query stats
- **Functions:** Logs, esecuzioni, errori
- **Performance:** Tempi caricamento, network
- **Crashlytics:** Crash reports (da configurare)

### Logs

```bash
# Flutter logs
flutter logs

# Firebase Functions logs
firebase functions:log
```

## 🔧 Maintenance

### Pulizia Messaggi Vecchi

Automatica via Cloud Function (scheduled):
```javascript
// Esegui ogni giorno alle 2 AM
exports.cleanOldMessages = functions.pubsub
  .schedule('0 2 * * *')
  .onRun(...);
```

### Backup Database

```bash
gcloud firestore export gs://[BUCKET_NAME]/[EXPORT_PREFIX]
```

## 📝 Checklist Deployment

- [ ] `google-services.json` configurato
- [ ] Firestore rules deployate
- [ ] Firebase Functions deployate
- [ ] Versione aggiornata in `pubspec.yaml`
- [ ] APK/AAB firmato
- [ ] Testing su dispositivi reali
- [ ] Privacy policy e ToS pronti
- [ ] Google Play Console configurata
- [ ] Monitoring attivo

---

**Pronto per il deploy! 🚀**






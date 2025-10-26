# 🚀 Black Cyber - Deployment Guide

Guida completa per il deploy dell'app in produzione.

## 📋 Pre-requisiti

- [ ] Flutter SDK configurato
- [ ] Firebase progetto creato
- [ ] App testata su device reale
- [ ] Google Play Developer Account (per Android)
- [ ] Apple Developer Account (per iOS)

---

## 🤖 Android Deployment

### 1. Prepara App per Release

#### 1.1 Aggiorna versione

File: `pubspec.yaml`
```yaml
version: 1.0.0+1  # Format: version+buildNumber
```

#### 1.2 Configura app name e package

File: `android/app/build.gradle`
```gradle
defaultConfig {
    applicationId "com.yourcompany.blackcyber"  # Cambia questo!
    versionCode 1
    versionName "1.0.0"
}
```

File: `android/app/src/main/AndroidManifest.xml`
```xml
<application android:label="Black Cyber">
```

#### 1.3 Crea icona app

Sostituisci o crea:
- `android/app/src/main/res/mipmap-*/ic_launcher.png`

Oppure usa `flutter_launcher_icons`:
```yaml
# pubspec.yaml
flutter_icons:
  android: true
  image_path: "assets/icon.png"
```

```bash
flutter pub run flutter_launcher_icons
```

### 2. Firma Digitale

#### 2.1 Genera keystore

```bash
keytool -genkey -v -keystore ~/blackcyber-release-key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias blackcyber
```

**Salva le password in modo sicuro!**

#### 2.2 Configura signing

Crea file: `android/key.properties`
```properties
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=blackcyber
storeFile=/path/to/blackcyber-release-key.jks
```

⚠️ **Aggiungi a `.gitignore`:**
```
android/key.properties
*.jks
```

#### 2.3 Modifica build.gradle

File: `android/app/build.gradle`

Aggiungi prima di `android {}`:
```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

android {
    // ...
    
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }
    
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
        }
    }
}
```

### 3. Build Release

#### APK (per test/distribuzione diretta)

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

#### App Bundle (per Google Play)

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

**Google Play richiede App Bundle dal 2021.**

### 4. Google Play Console

#### 4.1 Crea app

1. Vai su [Google Play Console](https://play.google.com/console)
2. "Crea app"
3. Compila informazioni:
   - Nome: Black Cyber
   - Lingua: Italiano
   - Tipo: App o gioco
   - Gratuita o a pagamento

#### 4.2 Setup app

**Sezioni richieste:**

1. **Contenuto dell'app**
   - Fascia d'età
   - Privacy policy
   - Categorie

2. **Prodotti in-app**
   - Nessuno (se app gratuita senza acquisti)

3. **Store listing**
   - Descrizione breve (80 caratteri)
   - Descrizione completa (4000 caratteri)
   - Screenshots (minimo 2)
   - Icona app (512x512 PNG)
   - Feature graphic (1024x500)

4. **Scheda Prezzi e distribuzione**
   - Paesi disponibili
   - Categorie
   - Contenuto per adulti

#### 4.3 Upload AAB

1. Produzione → Rilasci
2. "Crea nuovo rilascio"
3. Upload `app-release.aab`
4. Aggiungi note di rilascio
5. Revisione e rollout

#### 4.4 Revisione

Google revisionerà l'app (1-3 giorni).

---

## 🍎 iOS Deployment

### 1. Prerequisiti macOS

```bash
# Installa CocoaPods
sudo gem install cocoapods

# Setup iOS
cd ios
pod install
cd ..
```

### 2. Configura Xcode

#### 2.1 Apri progetto

```bash
open ios/Runner.xcworkspace
```

#### 2.2 Configura Bundle ID

1. Seleziona `Runner` nel navigator
2. Target: Runner
3. General → Identity
4. Bundle Identifier: `com.yourcompany.blackcyber`

#### 2.3 Configura Signing

1. Signing & Capabilities
2. Team: Seleziona il tuo Apple Developer Team
3. Automatically manage signing: ✅

### 3. Build Release

```bash
flutter build ios --release
```

### 4. Archive e Upload

1. Xcode → Product → Archive
2. Aspetta build (5-10 min)
3. Window → Organizer → Archives
4. Seleziona archive → "Distribute App"
5. App Store Connect → Upload
6. Aspetta processing (30-60 min)

### 5. App Store Connect

1. Vai su [App Store Connect](https://appstoreconnect.apple.com/)
2. "Le mie app" → "+"
3. Compila informazioni app
4. Upload screenshots (iPhone, iPad)
5. Seleziona build uploadato
6. Invia per revisione

**Revisione Apple: 1-5 giorni**

---

## 🔥 Firebase Production Setup

### 1. Upgrade Firebase Plan

Free plan ha limiti. Per produzione:

```
Blaze Plan (pay-as-you-go)
```

Limiti gratuiti generosi, paghi solo l'eccedenza.

### 2. Security Rules Produzione

File: `firestore.rules`

Verifica regole restrittive:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Mai permettere accesso non autenticato in produzione
    match /{document=**} {
      allow read, write: if false;
    }
    
    // Solo regole specifiche per collection
    match /users/{userId} {
      allow read: if resource.data.isApproved == true;
      allow create: if validUserData(request.resource.data);
    }
    
    // ...altre regole
  }
}
```

Deploy:
```bash
firebase deploy --only firestore:rules
```

### 3. Firestore Indexes

```bash
firebase deploy --only firestore:indexes
```

Monitora logs per index mancanti.

### 4. Functions Ottimizzazione

#### 4.1 Configura secrets

```bash
firebase functions:config:set admin.secret="YOUR_STRONG_SECRET_KEY"
```

#### 4.2 Aumenta memoria (se necessario)

File: `firebase/functions/index.js`
```javascript
exports.heavyFunction = functions
  .runWith({ memory: '1GB', timeoutSeconds: 300 })
  .https.onRequest(...);
```

#### 4.3 Deploy

```bash
cd firebase/functions
npm install --production
cd ../..
firebase deploy --only functions
```

### 5. Monitoring

Abilita:
- Firebase Performance Monitoring
- Firebase Crashlytics
- Cloud Monitoring

```dart
// lib/main.dart
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_performance/firebase_performance.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  
  // Crashlytics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
  
  runApp(MyApp());
}
```

---

## 🔒 Security Checklist

- [ ] **API Keys protette** (Firebase App Check)
- [ ] **Firestore rules testate** (`firebase emulators:start`)
- [ ] **Secrets non nel codice** (Environment variables)
- [ ] **HTTPS only** (Firebase hosting)
- [ ] **Rate limiting** (Cloud Functions)
- [ ] **Input validation** (client e server)
- [ ] **Encryption** (per dati sensibili)

### Firebase App Check

Protegge da abuse:

```dart
// lib/main.dart
import 'package:firebase_app_check/firebase_app_check.dart';

await FirebaseAppCheck.instance.activate(
  androidProvider: AndroidProvider.playIntegrity,
  appleProvider: AppleProvider.deviceCheck,
);
```

---

## 📊 Analytics e Monitoring

### 1. Google Analytics

```dart
import 'package:firebase_analytics/firebase_analytics.dart';

FirebaseAnalytics analytics = FirebaseAnalytics.instance;

// Log eventi
analytics.logEvent(
  name: 'message_sent',
  parameters: {'type': 'group'},
);
```

### 2. Performance Monitoring

```dart
import 'package:firebase_performance/firebase_performance.dart';

final Trace trace = FirebasePerformance.instance.newTrace('load_messages');
await trace.start();
// ... operazione
await trace.stop();
```

### 3. Crashlytics

```dart
FirebaseCrashlytics.instance.log('User sent message');

try {
  // codice
} catch (e, stack) {
  FirebaseCrashlytics.instance.recordError(e, stack);
}
```

---

## 🌍 Localizzazione (Opzionale)

### 1. Setup

```yaml
# pubspec.yaml
dependencies:
  flutter_localizations:
    sdk: flutter
  intl: ^0.18.1
```

### 2. Genera traduzioni

```bash
flutter gen-l10n
```

### 3. Aggiungi lingue

- `lib/l10n/app_it.arb` (Italiano)
- `lib/l10n/app_en.arb` (Inglese)

---

## 💰 Monetizzazione (Opzionale)

### Google AdMob

```yaml
dependencies:
  google_mobile_ads: ^3.0.0
```

### In-App Purchases

```yaml
dependencies:
  in_app_purchase: ^3.1.0
```

### Subscription

Firebase Extensions: "Stripe Subscriptions"

---

## 📈 Post-Launch

### Monitoring

- [ ] Daily active users
- [ ] Crash-free sessions (>99%)
- [ ] App performance (startup time <2s)
- [ ] Firestore costs
- [ ] Functions invocations

### Updates

```bash
# Bump version
# pubspec.yaml: version: 1.0.1+2

flutter build appbundle --release
```

Upload su Play Console → Nuovo rilascio.

### User Feedback

- Google Play Reviews
- Firebase Crashlytics
- Analytics events
- Support email

---

## 🆘 Troubleshooting Produzione

### App crash in release (ma non in debug)

```bash
# Abilita logging
flutter build apk --release --verbose

# Analizza crash
adb logcat | grep flutter
```

### Firestore quota exceeded

Firebase Console → Usage and billing

Ottimizza query:
- Usa indici
- Limita documenti letti
- Cache client-side

### Functions timeout

- Aumenta timeout (max 540s)
- Ottimizza codice
- Usa batch operations

### Play Store rejected

Leggi email di rifiuto, risolvi problemi:
- Privacy policy mancante
- Permessi non giustificati
- Contenuto violato policy

---

## 📞 Support

### Google Play

https://support.google.com/googleplay/android-developer

### Apple App Store

https://developer.apple.com/support/

### Firebase

https://firebase.google.com/support

---

## ✅ Deployment Checklist Finale

- [ ] Version bump
- [ ] Changelog aggiornato
- [ ] App testata su device reale
- [ ] APK/AAB firmato
- [ ] Firebase rules deployate
- [ ] Functions deployate
- [ ] Crashlytics configurato
- [ ] Analytics testato
- [ ] Privacy policy pubblicata
- [ ] Screenshots preparati
- [ ] Store listing completo
- [ ] Upload su store
- [ ] Monitoring attivo

---

**Congratulazioni! App in produzione! 🎉**






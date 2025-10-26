# 🚀 Deploy BlackCyber su Railway (GRATIS)

## Configurazione Veloce

### 1. Backend Server (Railway)

Railway rileva automaticamente il server Node.js in `/server`

**Setup:**
1. Vai su https://railway.app
2. New Project → Deploy from GitHub
3. Seleziona questo repo
4. Railway auto-rileva `server/package.json`
5. **Environment Variables:**
   - `FIREBASE_PROJECT_ID`: Il tuo Firebase Project ID
   - `FIREBASE_PRIVATE_KEY`: Private key da Firebase Admin SDK
   - `FIREBASE_CLIENT_EMAIL`: Client email da Firebase Admin SDK
   - `PORT`: Lascia vuoto (Railway gestisce)
6. Deploy!

### 2. Firebase Setup

**Ottieni le credenziali:**
1. Firebase Console → Project Settings → Service Accounts
2. Generate New Private Key
3. Scarica JSON
4. Copia i valori in Railway

### 3. Update Flutter App

Dopo deploy, aggiorna `lib/main.dart`:
```dart
// Aggiungi variable per l'API URL
const String API_URL = 'https://your-app.railway.app';
```

## ✅ Risultato

- **Backend**: `https://your-app.railway.app` (Railway - FREE)
- **Frontend**: Firebase Hosting o compila APK
- **Database**: Firestore (Firebase)
- **Tutto gratis!**

## Comandi Locali

```bash
# Server
cd server
npm install
npm start

# Flutter
flutter run
```


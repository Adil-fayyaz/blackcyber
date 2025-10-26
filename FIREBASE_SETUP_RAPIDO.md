# ⚡ Setup Firebase - Guida Rapida

## 🚨 IMPORTANTE

L'app è stata avviata con configurazioni Firebase **DEMO**. Per farla funzionare realmente, devi configurare un progetto Firebase vero.

## 📝 Setup in 3 Passi

### 1️⃣ Crea Progetto Firebase

1. Vai su https://console.firebase.google.com/
2. Clicca "Aggiungi progetto"
3. Nome: **BlackCyber** (o quello che vuoi)
4. Segui il wizard (2-3 minuti)

### 2️⃣ Abilita Firestore

1. Nel progetto Firebase → **Firestore Database**
2. Clicca "Crea database"
3. Modalità: **Test** (per sviluppo)
4. Location: **europe-west1**

### 3️⃣ Configura App

Nella cartella del progetto, esegui:

```bash
# Configura Firebase automaticamente
C:\Users\adil\AppData\Local\Pub\Cache\bin\flutterfire.bat configure
```

**Oppure aggiungi al PATH** per usare solo `flutterfire`:
- Aggiungi `C:\Users\adil\AppData\Local\Pub\Cache\bin` al PATH di Windows
- Riavvia PowerShell
- Esegui `flutterfire configure`

Il comando:
1. Ti farà selezionare il progetto Firebase
2. Scaricherà le configurazioni
3. Genererà `lib/firebase_options.dart` e `android/app/google-services.json`

## ✅ Verifica

Dopo la configurazione:

```bash
flutter run
```

L'app si connetterà al tuo Firebase reale!

## 🔧 Deploy Regole Firestore

Per far funzionare l'autenticazione e i messaggi:

```bash
firebase login
firebase deploy --only firestore:rules
```

## 📱 Approvazione Utenti

Dopo la registrazione:

1. Firebase Console → Firestore → Collection `users`
2. Trova il tuo utente
3. Campo `isApproved`: cambia da `false` a `true`
4. Riapri app → Accesso automatico!

## 🆘 Problemi?

### "Firebase not configured"

Hai ancora le configurazioni demo. Esegui:
```bash
flutterfire configure
```

### "Permission denied"

Deploy le regole Firestore:
```bash
firebase deploy --only firestore:rules
```

### "Device ID unknown"

Verifica permessi in `android/app/src/main/AndroidManifest.xml`

---

**Serve aiuto?** Leggi `SETUP_GUIDE.md` per dettagli completi!






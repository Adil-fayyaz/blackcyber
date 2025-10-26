# 🔥 GUIDA CONFIGURAZIONE FIREBASE - BLACK CYBER

## PASSO 1: Crea Progetto Firebase (2 minuti)

1. Vai su: https://console.firebase.google.com/
2. Clicca **"Aggiungi progetto"**
3. Nome progetto: `blackcyber-demo` (o quello che preferisci)
4. Disabilita Google Analytics (non serve)
5. Clicca **"Crea progetto"**

---

## PASSO 2: Aggiungi App Android (2 minuti)

1. Nel progetto Firebase, clicca l'icona **Android**
2. **Nome pacchetto**: `com.example.blackcyber`
3. **Nickname app**: `Black Cyber`
4. Clicca **"Registra app"**
5. **Scarica** il file `google-services.json`
6. **COPIA** `google-services.json` in: `C:\Users\adil\Desktop\blackcyber\android\app\`

---

## PASSO 3: Abilita Firestore (1 minuto)

1. Nel menu laterale Firebase, vai su **"Firestore Database"**
2. Clicca **"Crea database"**
3. Seleziona **"Avvia in modalità test"** (PER ORA)
4. Scegli regione: **europe-west1** (o più vicina)
5. Clicca **"Abilita"**

---

## PASSO 4: Configura Regole Firestore (1 minuto)

1. In Firestore, vai su tab **"Regole"**
2. **SOSTITUISCI** tutto con queste regole:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Utenti: tutti possono leggere utenti approvati
    match /users/{userId} {
      allow read: if resource.data.isApproved == true;
      allow create: if request.auth == null; // Registrazione libera
      allow update: if false; // Solo admin manuale
    }
    
    // Chat di gruppo: solo utenti approvati
    match /group_messages/{messageId} {
      allow read: if exists(/databases/$(database)/documents/users/$(request.auth.uid)) &&
                     get(/databases/$(database)/documents/users/$(request.auth.uid)).data.isApproved == true;
      allow create: if exists(/databases/$(database)/documents/users/$(request.auth.uid)) &&
                       get(/databases/$(database)/documents/users/$(request.auth.uid)).data.isApproved == true;
    }
    
    // Chat private: solo partecipanti approvati
    match /private_chats/{chatId}/messages/{messageId} {
      allow read, create: if exists(/databases/$(database)/documents/users/$(request.auth.uid)) &&
                             get(/databases/$(database)/documents/users/$(request.auth.uid)).data.isApproved == true;
    }
  }
}
```

3. Clicca **"Pubblica"**

**NOTA IMPORTANTE**: Queste regole sono semplificate. Per ora permettono la registrazione libera.

---

## PASSO 5: Genera File Firebase (1 minuto)

Nel terminale PowerShell:

```powershell
cd C:\Users\adil\Desktop\blackcyber
firebase login
flutterfire configure
```

Seleziona il progetto `blackcyber-demo` che hai creato.

---

## PASSO 6: Approva Utenti Manualmente

### Metodo 1: Tramite Console Firebase (FACILE)

1. Vai su Firebase Console → **Firestore Database**
2. Apri collezione **`users`**
3. Vedrai l'utente registrato dall'app
4. Clicca sul documento utente
5. Trova campo **`isApproved`** → cambia da `false` a **`true`**
6. Salva

### Metodo 2: Tramite Script (AVANZATO)

Creerò uno script per approvare utenti da terminale.

---

## VERIFICA FUNZIONAMENTO

1. Apri app su telefono
2. Inserisci nome → Registra
3. Vedrai "In attesa di approvazione"
4. Vai su Firebase Console → Approva utente (metodo sopra)
5. Chiudi e riapri app
6. **Entrerai nella chat di gruppo!** 🎉

---

## REGOLE FIRESTORE SICURE (PRODUZIONE)

**IMPORTANTE**: Le regole attuali sono per DEMO. Per produzione usa queste:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    function isApprovedUser() {
      return exists(/databases/$(database)/documents/users/$(request.auth.uid)) &&
             get(/databases/$(database)/documents/users/$(request.auth.uid)).data.isApproved == true;
    }
    
    match /users/{userId} {
      allow read: if resource.data.isApproved == true;
      allow create: if request.auth == null; // Solo prima registrazione
      allow update, delete: if false; // Solo admin Firebase
    }
    
    match /group_messages/{messageId} {
      allow read, create: if isApprovedUser();
      allow update, delete: if false;
    }
    
    match /private_chats/{chatId}/messages/{messageId} {
      allow read, create: if isApprovedUser();
      allow update, delete: if false;
    }
  }
}
```

---

## PROBLEMA: PERMISSION_DENIED?

Se vedi errori "Permission denied":

1. **Verifica** che `google-services.json` sia in `android/app/`
2. **Approva** l'utente in Firestore Console (campo `isApproved = true`)
3. **Ricompila** app: `flutter clean && flutter run`

---

## PROSSIMI PASSI (OPZIONALE)

- **Firebase Authentication Custom**: Per sicurezza avanzata
- **Cloud Functions**: Per approvazione automatica o notifiche push
- **Firebase Storage**: Per invio immagini/file nelle chat

---

## SUPPORTO

Se incontri problemi:
1. Controlla log Firebase Console → Firestore
2. Verifica file `google-services.json` presente
3. Controlla regole Firestore pubblicate






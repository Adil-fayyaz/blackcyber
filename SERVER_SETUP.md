# 🚀 GUIDA RAPIDA SERVER - BLACK CYBER

## INSTALLAZIONE (3 minuti)

### 1. Installa Node.js (se non ce l'hai)
Scarica da: https://nodejs.org/ (versione LTS)

### 2. Installa dipendenze server

```powershell
cd C:\Users\adil\Desktop\blackcyber\server
npm install
```

---

## CONFIGURAZIONE FIREBASE ADMIN

### 1. Scarica Service Account Key

1. Vai su Firebase Console: https://console.firebase.google.com/
2. Vai al tuo progetto → ⚙️ Impostazioni → **Account di servizio**
3. Clicca **"Genera nuova chiave privata"**
4. Scarica il file JSON (es: `blackcyber-demo-firebase-adminsdk-xxxxx.json`)

### 2. Crea file `.env`

Nella cartella `server`, crea un file chiamato `.env` (copia da `env.example`):

```env
FIREBASE_PROJECT_ID=blackcyber-demo
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0B...\n-----END PRIVATE KEY-----\n"
FIREBASE_CLIENT_EMAIL=firebase-adminsdk-xxxxx@blackcyber-demo.iam.gserviceaccount.com

PORT=3000
SECRET_TOKEN=mio-token-sicuro-123
```

**IMPORTANTE:** Prendi i valori dal file JSON scaricato:
- `FIREBASE_PROJECT_ID` → campo `project_id`
- `FIREBASE_PRIVATE_KEY` → campo `private_key` (tieni le `\n`)
- `FIREBASE_CLIENT_EMAIL` → campo `client_email`

---

## AVVIO SERVER

### Modalità sviluppo (auto-reload):

```powershell
cd C:\Users\adil\Desktop\blackcyber\server
npm run dev
```

### Modalità produzione:

```powershell
npm start
```

**Output atteso:**
```
🚀 Black Cyber Server in esecuzione su porta 3000
📡 API disponibile: http://localhost:3000
🔥 Firebase Project: blackcyber-demo
```

---

## TEST SERVER

Apri browser su: **http://localhost:3000/health**

Dovresti vedere:
```json
{
  "status": "OK",
  "service": "Black Cyber API",
  "timestamp": "2024-10-23T..."
}
```

---

## APPROVARE UTENTI (3 metodi)

### Metodo 1: Script CLI (FACILE)

```powershell
# Lista utenti in attesa
node scripts/approve-user.js list

# Approva utente specifico
node scripts/approve-user.js <userId>

# Approva TUTTI gli utenti
node scripts/approve-user.js all
```

### Metodo 2: Firebase Console (MANUALE)

1. Vai su Firebase Console → Firestore Database
2. Collezione `users` → Seleziona utente
3. Campo `isApproved` → Cambia a `true`
4. Salva

### Metodo 3: API REST (AVANZATO)

```bash
curl -X POST http://localhost:3000/api/users/<userId>/approve \
  -H "x-admin-token: mio-token-sicuro-123"
```

---

## API DISPONIBILI

### 🔐 Autenticazione

- `POST /api/auth/register` - Registra utente
- `POST /api/auth/login` - Login automatico
- `GET /api/auth/status/:androidId` - Verifica stato

### 👥 Utenti

- `GET /api/users/approved` - Lista utenti approvati
- `GET /api/users/pending` - Lista utenti in attesa (ADMIN)
- `POST /api/users/:userId/approve` - Approva utente (ADMIN)
- `DELETE /api/users/:userId` - Elimina utente (ADMIN)
- `GET /api/users/stats` - Statistiche (ADMIN)

### 💬 Chat

- `GET /api/chat/group/messages` - Messaggi gruppo
- `GET /api/chat/private/:chatId/messages` - Messaggi privati
- `POST /api/chat/group/message` - Invia messaggio gruppo
- `POST /api/chat/private/:chatId/message` - Invia messaggio privato

---

## WORKFLOW COMPLETO

1. **Utente apre app** → Registra nome
2. **Server riceve registrazione** → Salva in Firestore `isApproved=false`
3. **Admin approva** (via script/console/API)
4. **Utente riapre app** → Login automatico → Entra in chat! ✅

---

## NOTA IMPORTANTE

**Il server è OPZIONALE!** 

L'app Flutter funziona già direttamente con Firebase Firestore per:
- ✅ Registrazione
- ✅ Login automatico
- ✅ Chat in tempo reale

**Il server serve per:**
- 🔧 API REST (se preferisci REST a Firestore)
- 👨‍💼 Pannello admin
- 📊 Statistiche avanzate
- 🤖 Automazioni future

**Per testing base, approva utenti da Firebase Console!**

---

## TROUBLESHOOTING

**Errore: "Cannot find module"**
```powershell
cd server
npm install
```

**Errore: "Firebase credentials invalid"**
→ Verifica `.env` con chiavi corrette dal JSON Firebase

**Errore: "Port 3000 already in use"**
```powershell
npx kill-port 3000
```
O cambia `PORT` in `.env`

**Server non parte**
→ Controlla log errori e verifica Node.js installato: `node --version`

---

## DEPLOY ONLINE (OPZIONALE)

### Railway.app (GRATIS, FACILE)

1. Vai su https://railway.app
2. Connetti GitHub
3. Deploy `server/`
4. Aggiungi variabili `.env`
5. URL pubblico generato automaticamente!

Dettagli in `server/README.md`

---

## FILE CREATI

```
server/
├── index.js                  # Entry point server
├── routes/
│   ├── auth.js              # API autenticazione
│   ├── users.js             # API utenti
│   └── chat.js              # API chat
├── middleware/
│   └── auth.js              # Middleware auth
├── utils/
│   └── validation.js        # Validazione dati
├── scripts/
│   └── approve-user.js      # Script approvazione CLI
├── package.json             # Dipendenze
├── env.example              # Template env
└── README.md                # Documentazione completa
```

**TUTTO PRONTO!** 🎉





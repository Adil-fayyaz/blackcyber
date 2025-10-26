# 🚀 Black Cyber Server

Server backend Node.js per l'app Black Cyber.

## 📋 Funzionalità

- ✅ **Autenticazione** con Android ID (senza password)
- ✅ **Registrazione** utenti con approvazione manuale
- ✅ **API Chat** gruppo e privata
- ✅ **Gestione utenti** (approvazione, eliminazione)
- ✅ **Statistiche** utenti
- ✅ **Security**: Rate limiting, Helmet, CORS
- ✅ **Script CLI** per approvazione utenti

---

## 🔧 Installazione

### 1. Installa dipendenze

```bash
cd server
npm install
```

### 2. Configura Firebase Admin SDK

1. Vai su Firebase Console → Impostazioni Progetto → Account di servizio
2. Clicca **"Genera nuova chiave privata"**
3. Scarica il file JSON

### 3. Crea file `.env`

```bash
cp .env.example .env
```

Modifica `.env` con i tuoi dati Firebase:

```env
FIREBASE_PROJECT_ID=blackcyber-demo
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\n...\n-----END PRIVATE KEY-----\n"
FIREBASE_CLIENT_EMAIL=firebase-adminsdk-xxxxx@blackcyber-demo.iam.gserviceaccount.com

PORT=3000
SECRET_TOKEN=tuo-token-admin-sicuro
```

---

## 🚀 Avvio Server

### Modalità sviluppo (auto-reload)

```bash
npm run dev
```

### Modalità produzione

```bash
npm start
```

Server in esecuzione su: `http://localhost:3000`

---

## 📡 API Endpoints

### 🔐 Autenticazione

#### POST `/api/auth/register`
Registra nuovo utente

**Request:**
```json
{
  "android_id": "1234abcd5678efgh",
  "name": "Mario Rossi"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Utente registrato. In attesa di approvazione.",
  "user": {
    "id": "abc123",
    "name": "Mario Rossi",
    "androidId": "1234abcd5678efgh",
    "isApproved": false
  }
}
```

#### POST `/api/auth/login`
Login automatico

**Request:**
```json
{
  "android_id": "1234abcd5678efgh"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Login effettuato",
  "user": {
    "id": "abc123",
    "name": "Mario Rossi",
    "isApproved": true
  }
}
```

#### GET `/api/auth/status/:androidId`
Verifica stato utente

---

### 👥 Utenti

#### GET `/api/users/approved`
Lista utenti approvati

**Response:**
```json
{
  "users": [
    {
      "id": "abc123",
      "name": "Mario Rossi",
      "createdAt": 1704067200000
    }
  ]
}
```

#### GET `/api/users/pending`
Lista utenti in attesa (ADMIN)

**Headers:**
```
x-admin-token: tuo-token-admin
```

#### POST `/api/users/:userId/approve`
Approva utente (ADMIN)

#### DELETE `/api/users/:userId`
Elimina utente (ADMIN)

#### GET `/api/users/stats`
Statistiche utenti (ADMIN)

---

### 💬 Chat

#### GET `/api/chat/group/messages?limit=100`
Recupera messaggi chat di gruppo

#### GET `/api/chat/private/:chatId/messages?limit=100`
Recupera messaggi chat privata

#### POST `/api/chat/group/message`
Invia messaggio gruppo

**Request:**
```json
{
  "senderId": "abc123",
  "senderName": "Mario Rossi",
  "text": "Ciao a tutti!"
}
```

#### POST `/api/chat/private/:chatId/message`
Invia messaggio privato

---

## 🛠️ Script CLI

### Lista utenti in attesa

```bash
node scripts/approve-user.js list
```

### Approva utente specifico

```bash
node scripts/approve-user.js <userId>
```

### Approva tutti gli utenti in attesa

```bash
node scripts/approve-user.js all
```

**Esempio output:**
```
📋 UTENTI IN ATTESA (2):

ID                       Nome                Android ID          Data
-------------------------------------------------------------------------------------
abc123def456             Mario Rossi         1234abcd5678...     23/10/2024, 10:30:00
xyz789ghi012             Luca Bianchi        9876zyxw5432...     23/10/2024, 10:35:00

💡 Per approvare: node scripts/approve-user.js <userId>
💡 Per approvare tutti: node scripts/approve-user.js all
```

---

## 🔒 Sicurezza

- **Rate Limiting**: Max 100 richieste per IP ogni 15 minuti
- **Helmet**: Headers di sicurezza HTTP
- **CORS**: Configurabile per domini specifici
- **Validazione input**: Tutti i dati validati server-side
- **Admin Token**: Richiesto per operazioni sensibili

---

## 📁 Struttura

```
server/
├── index.js                  # Entry point
├── routes/
│   ├── auth.js              # Autenticazione
│   ├── users.js             # Gestione utenti
│   └── chat.js              # Chat API
├── middleware/
│   └── auth.js              # Middleware autenticazione
├── utils/
│   └── validation.js        # Validazione input
├── scripts/
│   └── approve-user.js      # Script approvazione CLI
├── package.json
├── .env.example
└── README.md
```

---

## 🧪 Test API

### Health Check

```bash
curl http://localhost:3000/health
```

### Registra utente

```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"android_id":"test123456","name":"Test User"}'
```

### Login

```bash
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"android_id":"test123456"}'
```

---

## 🚀 Deploy Produzione

### Opzione 1: Railway.app

1. Crea account su https://railway.app
2. Connetti repository GitHub
3. Aggiungi variabili ambiente `.env`
4. Deploy automatico

### Opzione 2: Heroku

```bash
heroku create blackcyber-api
heroku config:set FIREBASE_PROJECT_ID=xxx
heroku config:set FIREBASE_PRIVATE_KEY="xxx"
heroku config:set FIREBASE_CLIENT_EMAIL=xxx
git push heroku main
```

### Opzione 3: Vercel

```bash
vercel --prod
```

---

## 📝 Note

- Il server usa Firebase Firestore come database
- L'app Flutter si connette direttamente a Firestore (real-time)
- Questo server è OPZIONALE per operazioni admin e API REST
- Per funzionalità base, l'app funziona solo con Firestore

---

## 🐛 Troubleshooting

**Errore: "Firebase credentials invalid"**
→ Verifica che `.env` contenga chiavi corrette

**Errore: "Port already in use"**
→ Cambia `PORT` in `.env` o termina processo: `npx kill-port 3000`

**Errore: "CORS blocked"**
→ Configura domini permessi in `index.js`

---

## 📞 Supporto

Per problemi o domande, controlla i log del server:
```bash
npm run dev
```





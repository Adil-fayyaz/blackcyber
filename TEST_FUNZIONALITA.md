# ✅ TEST FUNZIONALITÀ BLACK CYBER

## 📱 COSA TESTARE SULL'APP

### 1. ✅ SPLASH SCREEN E LOGIN AUTOMATICO

**Cosa vedere:**
- Logo "Black Cyber" verde neon su sfondo nero
- Caricamento automatico per 2 secondi
- Rilevamento automatico Android ID

**Comportamento atteso:**
- **Se NON registrato** → Vai a Registrazione
- **Se registrato ma NON approvato** → Messaggio "In attesa approvazione"
- **Se approvato** → Vai direttamente a Chat Gruppo

---

### 2. ✅ REGISTRAZIONE (Solo Nome)

**Schermata registrazione:**
- Campo input "Inserisci il tuo nome"
- Bottone "Registra"
- Design moderno dark theme

**Test:**
1. Inserisci nome (es: "Mario")
2. Clicca "Registra"
3. Vedi messaggio: "In attesa di approvazione dall'amministratore"

**Verifica Firebase:**
- Vai su Firebase Console → Firestore
- Collezione `users` → Vedi nuovo utente
- Campi: `name`, `androidId`, `isApproved=false`, `createdAt`

---

### 3. ✅ APPROVAZIONE UTENTE

**Metodo 1 - Firebase Console (VELOCE):**
1. Firebase Console → Firestore → `users`
2. Clicca sul documento utente
3. Campo `isApproved` → Cambia da `false` a `true`
4. Salva
5. **Chiudi e riapri app** → Dovresti entrare!

**Metodo 2 - Script Server (SE HAI AVVIATO SERVER):**
```powershell
cd server
node scripts/approve-user.js all
```

---

### 4. ✅ CHAT DI GRUPPO

**Dopo approvazione, dovresti vedere:**
- Schermata "Chat di Gruppo"
- AppBar verde neon con titolo
- Icona menu (hamburger) in alto a sinistra
- Area messaggi (vuota se nessun messaggio)
- Input messaggio in basso

**Test invio messaggio:**
1. Scrivi messaggio (es: "Ciao a tutti!")
2. Clicca icona invio
3. Messaggio appare istantaneamente
4. Vedi nome mittente + timestamp

**Verifica Firebase:**
- Firestore → `group_messages` collezione
- Nuovo documento con: `senderId`, `senderName`, `text`, `timestamp`

---

### 5. ✅ SIDEBAR UTENTI

**Apertura sidebar:**
- Clicca icona menu (hamburger) in alto a sinistra
- OPPURE swipe da sinistra verso destra

**Cosa vedere:**
- Header "Black Cyber" con logo
- Lista utenti approvati
- Ogni utente: avatar + nome
- Design dark con effetti neon

**Test:**
- Se solo 1 utente (tu) → Vedi solo il tuo nome
- Per testare chat privata: registra un altro dispositivo o usa emulatore

---

### 6. ✅ CHAT PRIVATA (Con 2+ utenti)

**Setup test:**
1. Registra 2° utente (altro telefono/emulatore)
2. Approva entrambi gli utenti
3. Da User 1: Apri sidebar → Clicca su User 2

**Cosa vedere:**
- Schermata "Chat con [Nome User 2]"
- Freccia indietro per tornare
- Area messaggi privata (vuota inizialmente)
- Input messaggio

**Test:**
1. User 1 invia: "Ciao!"
2. User 2 vede messaggio istantaneamente
3. User 2 risponde: "Ciao!"
4. User 1 vede risposta in tempo reale

**Verifica Firebase:**
- Firestore → `private_chats/{chatId}/messages`
- chatId formato: `userId1_userId2` (ordinati alfabeticamente)

---

### 7. ✅ TEMPO REALE

**Test streaming dati:**
1. Apri app su 2 dispositivi (entrambi approvati)
2. User 1 invia messaggio in chat gruppo
3. User 2 vede messaggio **ISTANTANEAMENTE** (senza refresh)
4. Stesso test per chat privata

**Tecnologia:** Firestore Real-time Listeners (Stream)

---

### 8. ✅ SICUREZZA E CONTROLLO ACCESSI

**Test permessi:**

**Scenario 1: Utente NON approvato**
- Registra utente ma NON approvare
- App mostra: "In attesa di approvazione"
- **NON può** accedere a chat
- **NON può** vedere altri utenti

**Scenario 2: Utente approvato**
- Approva utente
- Riapri app
- **PUÒ** accedere chat gruppo
- **PUÒ** vedere lista utenti
- **PUÒ** inviare messaggi

**Firestore Rules verificano automaticamente `isApproved=true`**

---

### 9. ✅ UI E DESIGN

**Elementi da verificare:**

**Colori:**
- Sfondo: Nero profondo (#0A0A0A)
- Accenti: Verde neon (#00FF00)
- Testo: Bianco/grigio chiaro

**Layout:**
- AppBar con ombre neon
- Message bubbles: mittente a destra (verde), altri a sinistra (grigio)
- Input con bordo arrotondato
- Icone Material Design

**Animazioni:**
- Splash fade-in
- Transizioni schermo smooth
- Scroll messaggi fluido

---

### 10. ✅ ANDROID ID

**Verifica identificazione dispositivo:**
1. Registra utente su Device A
2. Chiudi app
3. Riapri app → Login automatico (nessun input richiesto)
4. **Stesso dispositivo = stesso utente sempre**

**Cambia dispositivo:**
1. Installa app su Device B
2. Apri app → Richiede nuova registrazione
3. **Device diverso = nuovo utente**

---

## 🧪 CHECKLIST TEST COMPLETA

### Funzionalità Base
- [ ] Splash screen appare correttamente
- [ ] Rilevamento automatico Android ID
- [ ] Registrazione con solo nome funziona
- [ ] Messaggio "In attesa approvazione" appare

### Approvazione
- [ ] Approvazione da Firebase Console funziona
- [ ] Dopo approvazione, login automatico funziona
- [ ] Utente entra in chat gruppo

### Chat Gruppo
- [ ] Invio messaggio gruppo funziona
- [ ] Messaggi appaiono in tempo reale
- [ ] Nome mittente e timestamp corretti
- [ ] Scroll messaggi funziona

### Sidebar e Utenti
- [ ] Sidebar si apre (menu icon / swipe)
- [ ] Lista utenti approvati visibile
- [ ] Design e colori corretti

### Chat Privata
- [ ] Click su utente apre chat privata
- [ ] Invio messaggio privato funziona
- [ ] Messaggi tempo reale in chat privata
- [ ] Torna indietro alla chat gruppo

### Sicurezza
- [ ] Utente non approvato NON accede
- [ ] Firestore Rules bloccano accessi non autorizzati
- [ ] Solo utenti approvati in sidebar

### UI/UX
- [ ] Design dark theme corretto
- [ ] Colori verde neon visibili
- [ ] Layout responsive su vari schermi
- [ ] Animazioni fluide

---

## 🐛 PROBLEMI COMUNI

### "Permission denied" su Firestore
**Causa:** Utente non approvato o regole Firestore troppo restrittive
**Fix:** Approva utente e verifica regole in `firestore.rules`

### "Nessun messaggio appare"
**Causa:** Streaming non attivo o errore connessione
**Fix:** Controlla internet, riavvia app, verifica Firebase configurato

### "Android ID sempre diverso"
**Causa:** App in debug mode o permessi mancanti
**Fix:** Verifica permesso `READ_PHONE_STATE` in `AndroidManifest.xml`

### "Sidebar non si apre"
**Causa:** GlobalKey mancante o Drawer non configurato
**Fix:** Già implementato, verifica in `group_chat_screen.dart`

### "App crashha all'avvio"
**Causa:** Firebase non inizializzato
**Fix:** Verifica `google-services.json` in `android/app/`

---

## 📊 FIREBASE COLLECTIONS ATTESE

### Collection: `users`
```
users/
├── {userId1}/
│   ├── androidId: "abc123..."
│   ├── name: "Mario"
│   ├── isApproved: true
│   ├── createdAt: 1704067200000
│   └── lastLogin: 1704067300000
└── {userId2}/
    └── ...
```

### Collection: `group_messages`
```
group_messages/
├── {messageId1}/
│   ├── senderId: "userId1"
│   ├── senderName: "Mario"
│   ├── text: "Ciao a tutti!"
│   └── timestamp: 1704067400000
└── {messageId2}/
    └── ...
```

### Collection: `private_chats`
```
private_chats/
└── {userId1_userId2}/
    └── messages/
        ├── {messageId1}/
        │   ├── senderId: "userId1"
        │   ├── senderName: "Mario"
        │   ├── text: "Ciao!"
        │   ├── timestamp: 1704067500000
        │   └── chatId: "userId1_userId2"
        └── ...
```

---

## ✅ TUTTO FUNZIONA SE:

1. ✅ App si avvia senza crash
2. ✅ Registrazione salva utente in Firestore
3. ✅ Dopo approvazione, login automatico funziona
4. ✅ Messaggi gruppo appaiono in tempo reale
5. ✅ Sidebar mostra utenti approvati
6. ✅ Chat privata funziona tra 2 utenti
7. ✅ UI è moderna e responsive
8. ✅ Android ID identifica univocamente il dispositivo

**SE TUTTI I TEST PASSANO → APP COMPLETA E FUNZIONANTE!** 🎉

---

## 📞 DEBUG

Per vedere log dettagliati:
```powershell
flutter run --verbose
```

Per vedere log solo app:
```powershell
flutter logs
```

Per log Firebase:
- Firebase Console → Firestore → Tab "Utilizzo"
- Controlla letture/scritture in tempo reale





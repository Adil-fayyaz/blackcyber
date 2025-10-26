# 🔥 BLACK CYBER - GUIDA COMPLETA AGGIORNAMENTI

## 📖 INDICE
1. [Problema Risolto](#problema-risolto)
2. [Come Generare APK Aggiornato](#come-generare-apk-aggiornato)
3. [Come Installare sul Telefono](#come-installare-sul-telefono)
4. [Verifica Funzionamento](#verifica-funzionamento)
5. [Troubleshooting](#troubleshooting)

---

## 🎯 PROBLEMA RISOLTO

### ❌ Prima (PROBLEMA):
- Generavi APK ma nuove funzionalità non apparivano
- Android manteneva cache vecchia
- VersionCode non incrementato
- Build non completa

### ✅ Adesso (RISOLTO):
- **Cache completamente pulita** ad ogni build
- **VersionCode auto-incrementato** (Android riconosce aggiornamento)
- **Build release completa** (non hot-reload)
- **APK con nome versione** (es: BLACK_CYBER_v1.0.6.apk)

---

## 🔨 COME GENERARE APK AGGIORNATO

### Metodo 1: AUTOMATICO (RACCOMANDATO) ⭐

1. **Doppio click su:**
   ```
   GENERA_APK_PULITO.bat
   ```

2. **Lo script fa TUTTO automaticamente:**
   - ✅ Pulisce cache Flutter
   - ✅ Elimina build Android vecchi
   - ✅ Scarica dipendenze aggiornate
   - ✅ Incrementa versionCode (es: 1.0.5+5 → 1.0.5+6)
   - ✅ Compila APK release completo
   - ✅ Copia APK sul Desktop con nome: `BLACK_CYBER_v6.apk`

3. **Aspetta 3-5 minuti** (compila TUTTO da zero)

4. **Quando vedi "✅ COMPLETATO!"**, l'APK è pronto sul Desktop

---

### Metodo 2: MANUALE (se preferisci)

```powershell
# 1. Apri PowerShell nella cartella blackcyber

# 2. Pulisci cache
flutter clean
Remove-Item -Recurse -Force android\.gradle, android\build, build

# 3. Scarica dipendenze
flutter pub get

# 4. Incrementa manualmente version in pubspec.yaml
# Cambia: version: 1.0.5+5
# In:     version: 1.0.5+6  (incrementa numero dopo +)

# 5. Compila APK
flutter build apk --release

# 6. L'APK è in:
# build\app\outputs\flutter-apk\app-release.apk
```

---

## 📲 COME INSTALLARE SUL TELEFONO

### Opzione A: USB (più veloce)

1. **Connetti telefono al PC via USB**

2. **Attiva Debug USB sul telefono:**
   - Impostazioni → Info telefono
   - Tocca "Numero build" 7 volte
   - Torna indietro → Opzioni sviluppatore
   - Attiva "Debug USB"
   - Autorizza il PC quando chiede

3. **Doppio click su:**
   ```
   INSTALLA_APK_TELEFONO.bat
   ```

4. **Scegli opzione 1 (USB)**

5. **Lo script:**
   - Disinstalla app vecchia
   - Installa nuova versione
   - ✅ Fatto!

---

### Opzione B: WhatsApp/Telegram (più semplice)

1. **Trova APK sul Desktop:**
   ```
   BLACK_CYBER_v6.apk  (il numero può essere diverso)
   ```

2. **Invia file a te stesso via WhatsApp/Telegram**

3. **Sul telefono:**
   - Apri il file ricevuto
   - Se chiede, attiva "Installa da fonti sconosciute"
   - Click INSTALLA
   - Android sostituisce automaticamente la versione vecchia

4. **✅ Fatto!**

---

## ✅ VERIFICA FUNZIONAMENTO

### Come essere sicuro che le nuove funzionalità ci sono:

1. **Apri l'app**

2. **Controlla che vedi:**
   - ✅ Nuovo design con animazioni
   - ✅ Pulsanti per immagini/voice
   - ✅ Indicatori "sta scrivendo..."
   - ✅ Stato online/offline utenti
   - ✅ Timestamp messaggi
   - ✅ Read receipts (✓✓)

3. **Se NON vedi queste cose:**
   - ⚠️ Disinstalla manualmente la app vecchia
   - ⚠️ Riavvia il telefono
   - ⚠️ Installa di nuovo

---

## 🔧 TROUBLESHOOTING

### Problema: "App si aggiorna ma non vedo nuove funzionalità"

**Causa:** Android mantiene dati app vecchia

**Soluzione:**
1. Disinstalla completamente l'app
2. Riavvia telefono
3. Installa nuova versione
4. ✅ Funzionerà

---

### Problema: "Installazione bloccata - App non installata"

**Causa:** Versione vecchia in conflitto

**Soluzione:**
1. Vai in: Impostazioni → App → Black Cyber
2. Disinstalla
3. Installa nuova versione
4. ✅ Funzionerà

---

### Problema: "APK non si apre sul telefono"

**Causa:** Fonti sconosciute bloccate

**Soluzione:**
1. Impostazioni → Sicurezza
2. Attiva "Installa app da fonti sconosciute"
3. Oppure: Autorizza WhatsApp/Telegram a installare app
4. Apri di nuovo il file
5. ✅ Funzionerà

---

### Problema: "Build fallita durante compilazione"

**Causa:** Cache corrotta o dipendenze mancanti

**Soluzione:**
```powershell
# Pulisci TUTTO
flutter clean
Remove-Item -Recurse -Force android\.gradle, android\build, build

# Re-installa Flutter (se necessario)
flutter doctor

# Ri-scarica dipendenze
flutter pub get

# Prova di nuovo
.\GENERA_APK_PULITO.bat
```

---

## 📊 COME FUNZIONA IL VERSIONAMENTO

### Sistema Automatico:

```yaml
# In pubspec.yaml:
version: 1.0.5+5
         ↑     ↑
         |     └─ versionCode (incrementato ad ogni build)
         └─ versionName (cambia manualmente per major updates)
```

**Ogni volta che usi `GENERA_APK_PULITO.bat`:**
- versionCode aumenta: `1.0.5+5` → `1.0.5+6` → `1.0.5+7` ...
- Android vede numero più alto = AGGIORNAMENTO
- APK salvato come: `BLACK_CYBER_v6.apk`, `BLACK_CYBER_v7.apk` ...

**Quando cambiare versionName:**
- Aggiornamento minore (bug fix): `1.0.5` → `1.0.6`
- Nuove funzionalità: `1.0.5` → `1.1.0`
- Cambio maggiore: `1.0.5` → `2.0.0`

---

## 🎯 WORKFLOW RACCOMANDATO

### Ogni volta che aggiungi nuove funzionalità:

1. **Sviluppo:**
   ```
   flutter run  (per testare su emulatore)
   ```

2. **Release:**
   ```
   .\GENERA_APK_PULITO.bat
   ```

3. **Distribuzione:**
   ```
   .\INSTALLA_APK_TELEFONO.bat
   ```
   O invia `BLACK_CYBER_vX.apk` via WhatsApp

4. **✅ FATTO!** Tutte le nuove funzionalità saranno visibili

---

## 📝 NOTE IMPORTANTI

### ✅ Cosa è GARANTITO:

- **Cache pulita** ad ogni build
- **VersionCode auto-incrementato**
- **Build completa** (non parziale)
- **Tutte le risorse incluse** (immagini, font, assets)
- **APK con nome univoco** per ogni versione

### ⚠️ Cosa devi fare TU:

- **Disinstalla app vecchia** se Android non la sostituisce
- **Riavvia telefono** se l'app si comporta stranamente
- **Verifica "Installa da fonti sconosciute"** sia attivo

### 🚫 Cosa NON fare:

- ❌ Non usare `flutter run` per generare APK
- ❌ Non usare `flutter build apk` senza pulire cache
- ❌ Non installare sopra versione vecchia se ha problemi
- ❌ Non usare `--debug` per APK da distribuire (usa `--release`)

---

## 🎉 RISULTATO FINALE

Con questo sistema:
- ✅ Ogni APK è PULITO e COMPLETO
- ✅ Android riconosce sempre l'aggiornamento
- ✅ Nessun problema di cache
- ✅ Tutte le funzionalità sempre visibili
- ✅ Processo automatizzato al 100%

---

## 📞 SUPPORTO

Se hai ancora problemi:
1. Leggi la sezione [Troubleshooting](#troubleshooting)
2. Verifica di aver seguito TUTTI i passi
3. Prova a riavviare telefono/PC
4. Genera di nuovo APK con `GENERA_APK_PULITO.bat`

---

**Creato per Black Cyber** 🔥
*Versione: 1.0.0*
*Data: 2025-01-24*


import admin from 'firebase-admin';
import dotenv from 'dotenv';

dotenv.config();

// Inizializza Firebase
const serviceAccount = {
  type: 'service_account',
  project_id: process.env.FIREBASE_PROJECT_ID,
  private_key: process.env.FIREBASE_PRIVATE_KEY?.replace(/\\n/g, '\n'),
  client_email: process.env.FIREBASE_CLIENT_EMAIL,
};

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

const db = admin.firestore();

/**
 * Script per approvare utenti da terminale
 * 
 * Uso:
 *   node scripts/approve-user.js <userId>
 *   node scripts/approve-user.js all  (approva tutti pending)
 */
async function approveUser(userId) {
  try {
    if (userId === 'all') {
      // Approva tutti gli utenti pending
      const pendingUsers = await db.collection('users')
        .where('isApproved', '==', false)
        .get();

      if (pendingUsers.empty) {
        console.log('❌ Nessun utente in attesa di approvazione');
        return;
      }

      console.log(`📋 Trovati ${pendingUsers.size} utenti da approvare...\n`);

      for (const doc of pendingUsers.docs) {
        const userData = doc.data();
        await doc.ref.update({
          isApproved: true,
          approvedAt: Date.now(),
          approvedBy: 'script',
        });

        console.log(`✅ Approvato: ${userData.name} (${doc.id})`);
      }

      console.log(`\n🎉 ${pendingUsers.size} utenti approvati con successo!`);

    } else {
      // Approva utente specifico
      const userRef = db.collection('users').doc(userId);
      const userDoc = await userRef.get();

      if (!userDoc.exists) {
        console.log(`❌ Utente ${userId} non trovato`);
        return;
      }

      const userData = userDoc.data();

      if (userData.isApproved) {
        console.log(`ℹ️ Utente ${userData.name} è già approvato`);
        return;
      }

      await userRef.update({
        isApproved: true,
        approvedAt: Date.now(),
        approvedBy: 'script',
      });

      console.log(`✅ Utente ${userData.name} approvato con successo!`);
    }

  } catch (error) {
    console.error('❌ Errore:', error.message);
  } finally {
    process.exit(0);
  }
}

/**
 * Lista utenti pending
 */
async function listPendingUsers() {
  try {
    const pendingUsers = await db.collection('users')
      .where('isApproved', '==', false)
      .orderBy('createdAt', 'desc')
      .get();

    if (pendingUsers.empty) {
      console.log('✅ Nessun utente in attesa di approvazione');
      return;
    }

    console.log(`\n📋 UTENTI IN ATTESA (${pendingUsers.size}):\n`);
    console.log('ID'.padEnd(25) + 'Nome'.padEnd(20) + 'Android ID'.padEnd(20) + 'Data');
    console.log('-'.repeat(85));

    pendingUsers.docs.forEach(doc => {
      const user = doc.data();
      const date = new Date(user.createdAt).toLocaleString();
      const androidIdShort = user.androidId.substring(0, 12) + '...';
      
      console.log(
        doc.id.padEnd(25) +
        user.name.padEnd(20) +
        androidIdShort.padEnd(20) +
        date
      );
    });

    console.log('\n💡 Per approvare: node scripts/approve-user.js <userId>');
    console.log('💡 Per approvare tutti: node scripts/approve-user.js all\n');

  } catch (error) {
    console.error('❌ Errore:', error.message);
  } finally {
    process.exit(0);
  }
}

// Main
const command = process.argv[2];

if (!command || command === 'list') {
  listPendingUsers();
} else {
  approveUser(command);
}





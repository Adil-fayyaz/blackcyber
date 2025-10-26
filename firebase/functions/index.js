const functions = require('firebase-functions');
const admin = require('firebase-admin');

admin.initializeApp();

/**
 * Trigger quando viene creato un nuovo utente
 * Notifica gli admin via console (opzionale: invia email/push notification)
 */
exports.onUserCreated = functions.firestore
    .document('users/{userId}')
    .onCreate(async (snap, context) => {
      const userData = snap.data();
      const userId = context.params.userId;

      console.log('🔔 Nuovo utente registrato:');
      console.log(`  - ID: ${userId}`);
      console.log(`  - Nome: ${userData.name}`);
      console.log(`  - Android ID: ${userData.androidId}`);
      console.log(`  - Stato: ${userData.isApproved ? 'APPROVATO' : 'IN ATTESA'}`);
      console.log('');
      console.log('Per approvare:');
      console.log('1. Vai alla Firebase Console > Firestore');
      console.log(`2. Apri il documento users/${userId}`);
      console.log('3. Modifica il campo "isApproved" a true');

      // Opzionale: Invia notifica email/push agli admin
      // await sendNotificationToAdmins(userData);

      return null;
    });

/**
 * Trigger quando un utente viene approvato
 * Opzionale: invia notifica all'utente
 */
exports.onUserApproved = functions.firestore
    .document('users/{userId}')
    .onUpdate(async (change, context) => {
      const before = change.before.data();
      const after = change.after.data();
      const userId = context.params.userId;

      // Controlla se l'utente è stato appena approvato
      if (!before.isApproved && after.isApproved) {
        console.log('✅ Utente approvato:');
        console.log(`  - ID: ${userId}`);
        console.log(`  - Nome: ${after.name}`);
        console.log(`  - Android ID: ${after.androidId}`);

        // Opzionale: Invia notifica push all'utente
        // await sendApprovalNotification(userId, after);
      }

      return null;
    });

/**
 * HTTP Function per approvare un utente (opzionale)
 * Uso: POST /approveUser
 * Body: { "userId": "...", "adminSecret": "..." }
 */
exports.approveUser = functions.https.onRequest(async (req, res) => {
  // CORS
  res.set('Access-Control-Allow-Origin', '*');
  res.set('Access-Control-Allow-Methods', 'POST');
  res.set('Access-Control-Allow-Headers', 'Content-Type');

  if (req.method === 'OPTIONS') {
    res.status(204).send('');
    return;
  }

  if (req.method !== 'POST') {
    res.status(405).send('Method Not Allowed');
    return;
  }

  try {
    const {userId, adminSecret} = req.body;

    // Verifica admin secret (imposta questo valore nelle Firebase Functions config)
    const ADMIN_SECRET = functions.config().admin?.secret || 'your-secret-key-here';

    if (adminSecret !== ADMIN_SECRET) {
      res.status(403).json({error: 'Unauthorized'});
      return;
    }

    if (!userId) {
      res.status(400).json({error: 'userId is required'});
      return;
    }

    // Approva l'utente
    await admin.firestore().collection('users').doc(userId).update({
      isApproved: true,
    });

    console.log(`✅ Utente ${userId} approvato via HTTP Function`);

    res.status(200).json({
      success: true,
      message: 'User approved successfully',
      userId: userId,
    });
  } catch (error) {
    console.error('Errore approvazione utente:', error);
    res.status(500).json({
      error: 'Internal Server Error',
      message: error.message,
    });
  }
});

/**
 * Scheduled function per pulire messaggi vecchi (opzionale)
 * Esegui ogni giorno alle 2:00 AM
 */
exports.cleanOldMessages = functions.pubsub
    .schedule('0 2 * * *')
    .timeZone('Europe/Rome')
    .onRun(async (context) => {
      const thirtyDaysAgo = Date.now() - (30 * 24 * 60 * 60 * 1000);

      // Pulisci messaggi gruppo vecchi
      const groupMessagesSnapshot = await admin.firestore()
          .collection('group_messages')
          .where('timestamp', '<', thirtyDaysAgo)
          .get();

      const batch = admin.firestore().batch();
      groupMessagesSnapshot.docs.forEach((doc) => {
        batch.delete(doc.ref);
      });

      await batch.commit();

      console.log(`🧹 Puliti ${groupMessagesSnapshot.size} messaggi vecchi`);

      return null;
    });



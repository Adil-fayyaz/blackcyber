import express from 'express';
import { db } from '../index.js';
import { validateAndroidId, validateName } from '../utils/validation.js';

const router = express.Router();

/**
 * POST /api/auth/register
 * Registra un nuovo utente con Android ID e nome
 */
router.post('/register', async (req, res) => {
  try {
    const { android_id, name } = req.body;

    // Validazione input
    if (!validateAndroidId(android_id)) {
      return res.status(400).json({ error: 'Android ID non valido' });
    }

    if (!validateName(name)) {
      return res.status(400).json({ 
        error: 'Nome non valido (min 2, max 50 caratteri)' 
      });
    }

    // Controlla se Android ID già esiste
    const existingUser = await db.collection('users')
      .where('androidId', '==', android_id)
      .limit(1)
      .get();

    if (!existingUser.empty) {
      const userData = existingUser.docs[0].data();
      return res.status(409).json({ 
        error: 'Dispositivo già registrato',
        user: {
          id: existingUser.docs[0].id,
          name: userData.name,
          isApproved: userData.isApproved,
        }
      });
    }

    // Crea nuovo utente
    const userRef = await db.collection('users').add({
      androidId: android_id,
      name: name.trim(),
      isApproved: false, // Richiede approvazione manuale
      createdAt: Date.now(),
      lastLogin: Date.now(),
    });

    const userDoc = await userRef.get();
    const user = { id: userRef.id, ...userDoc.data() };

    console.log(`✅ Nuovo utente registrato: ${name} (${android_id.substring(0, 8)}...)`);

    res.status(201).json({
      success: true,
      message: 'Utente registrato. In attesa di approvazione.',
      user: {
        id: user.id,
        name: user.name,
        androidId: user.androidId,
        isApproved: user.isApproved,
      }
    });

  } catch (error) {
    console.error('Errore registrazione:', error);
    res.status(500).json({ error: 'Errore durante la registrazione' });
  }
});

/**
 * POST /api/auth/login
 * Login automatico tramite Android ID
 */
router.post('/login', async (req, res) => {
  try {
    const { android_id } = req.body;

    // Validazione
    if (!validateAndroidId(android_id)) {
      return res.status(400).json({ error: 'Android ID non valido' });
    }

    // Cerca utente
    const userSnapshot = await db.collection('users')
      .where('androidId', '==', android_id)
      .limit(1)
      .get();

    if (userSnapshot.empty) {
      return res.status(404).json({ 
        error: 'Dispositivo non registrato',
        needsRegistration: true 
      });
    }

    // Aggiorna ultimo login
    const userDoc = userSnapshot.docs[0];
    await userDoc.ref.update({ lastLogin: Date.now() });

    const user = { id: userDoc.id, ...userDoc.data() };

    // Controlla approvazione
    if (!user.isApproved) {
      return res.status(403).json({ 
        error: 'Utente in attesa di approvazione',
        user: {
          id: user.id,
          name: user.name,
          isApproved: false,
        }
      });
    }

    console.log(`✅ Login: ${user.name} (${android_id.substring(0, 8)}...)`);

    res.json({
      success: true,
      message: 'Login effettuato',
      user: {
        id: user.id,
        name: user.name,
        androidId: user.androidId,
        isApproved: user.isApproved,
      }
    });

  } catch (error) {
    console.error('Errore login:', error);
    res.status(500).json({ error: 'Errore durante il login' });
  }
});

/**
 * GET /api/auth/status/:androidId
 * Verifica stato utente
 */
router.get('/status/:androidId', async (req, res) => {
  try {
    const { androidId } = req.params;

    const userSnapshot = await db.collection('users')
      .where('androidId', '==', androidId)
      .limit(1)
      .get();

    if (userSnapshot.empty) {
      return res.json({ 
        exists: false,
        needsRegistration: true 
      });
    }

    const user = { id: userSnapshot.docs[0].id, ...userSnapshot.docs[0].data() };

    res.json({
      exists: true,
      user: {
        id: user.id,
        name: user.name,
        isApproved: user.isApproved,
      }
    });

  } catch (error) {
    console.error('Errore verifica stato:', error);
    res.status(500).json({ error: 'Errore verifica stato' });
  }
});

export default router;





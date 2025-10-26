import express from 'express';
import { db } from '../index.js';
import { requireAuth, requireAdmin } from '../middleware/auth.js';

const router = express.Router();

/**
 * GET /api/users/approved
 * Lista utenti approvati (per chat)
 */
router.get('/approved', async (req, res) => {
  try {
    const usersSnapshot = await db.collection('users')
      .where('isApproved', '==', true)
      .orderBy('name')
      .get();

    const users = usersSnapshot.docs.map(doc => ({
      id: doc.id,
      name: doc.data().name,
      createdAt: doc.data().createdAt,
    }));

    res.json({ users });

  } catch (error) {
    console.error('Errore recupero utenti:', error);
    res.status(500).json({ error: 'Errore recupero utenti' });
  }
});

/**
 * GET /api/users/pending
 * Lista utenti in attesa di approvazione (ADMIN)
 */
router.get('/pending', requireAdmin, async (req, res) => {
  try {
    const usersSnapshot = await db.collection('users')
      .where('isApproved', '==', false)
      .orderBy('createdAt', 'desc')
      .get();

    const users = usersSnapshot.docs.map(doc => ({
      id: doc.id,
      name: doc.data().name,
      androidId: doc.data().androidId,
      createdAt: doc.data().createdAt,
    }));

    res.json({ users });

  } catch (error) {
    console.error('Errore recupero utenti pending:', error);
    res.status(500).json({ error: 'Errore recupero utenti pending' });
  }
});

/**
 * POST /api/users/:userId/approve
 * Approva un utente (ADMIN)
 */
router.post('/:userId/approve', requireAdmin, async (req, res) => {
  try {
    const { userId } = req.params;

    const userRef = db.collection('users').doc(userId);
    const userDoc = await userRef.get();

    if (!userDoc.exists) {
      return res.status(404).json({ error: 'Utente non trovato' });
    }

    await userRef.update({
      isApproved: true,
      approvedAt: Date.now(),
      approvedBy: req.adminId || 'manual',
    });

    const userData = userDoc.data();
    console.log(`✅ Utente approvato: ${userData.name}`);

    res.json({ 
      success: true,
      message: `Utente ${userData.name} approvato`,
    });

  } catch (error) {
    console.error('Errore approvazione utente:', error);
    res.status(500).json({ error: 'Errore approvazione utente' });
  }
});

/**
 * DELETE /api/users/:userId
 * Elimina utente (ADMIN)
 */
router.delete('/:userId', requireAdmin, async (req, res) => {
  try {
    const { userId } = req.params;

    const userRef = db.collection('users').doc(userId);
    const userDoc = await userRef.get();

    if (!userDoc.exists) {
      return res.status(404).json({ error: 'Utente non trovato' });
    }

    await userRef.delete();

    console.log(`🗑️ Utente eliminato: ${userDoc.data().name}`);

    res.json({ 
      success: true,
      message: 'Utente eliminato',
    });

  } catch (error) {
    console.error('Errore eliminazione utente:', error);
    res.status(500).json({ error: 'Errore eliminazione utente' });
  }
});

/**
 * GET /api/users/stats
 * Statistiche utenti (ADMIN)
 */
router.get('/stats', requireAdmin, async (req, res) => {
  try {
    const allUsers = await db.collection('users').get();
    const approvedUsers = await db.collection('users')
      .where('isApproved', '==', true)
      .get();

    const stats = {
      total: allUsers.size,
      approved: approvedUsers.size,
      pending: allUsers.size - approvedUsers.size,
    };

    res.json({ stats });

  } catch (error) {
    console.error('Errore statistiche:', error);
    res.status(500).json({ error: 'Errore recupero statistiche' });
  }
});

export default router;





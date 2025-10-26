import express from 'express';
import { db } from '../index.js';
import { requireAuth } from '../middleware/auth.js';

const router = express.Router();

/**
 * GET /api/chat/group/messages
 * Recupera ultimi messaggi chat di gruppo
 */
router.get('/group/messages', async (req, res) => {
  try {
    const limit = parseInt(req.query.limit) || 100;

    const messagesSnapshot = await db.collection('group_messages')
      .orderBy('timestamp', 'desc')
      .limit(limit)
      .get();

    const messages = messagesSnapshot.docs.map(doc => ({
      id: doc.id,
      ...doc.data(),
    })).reverse(); // Ordine cronologico

    res.json({ messages });

  } catch (error) {
    console.error('Errore recupero messaggi gruppo:', error);
    res.status(500).json({ error: 'Errore recupero messaggi' });
  }
});

/**
 * GET /api/chat/private/:chatId/messages
 * Recupera messaggi chat privata
 */
router.get('/private/:chatId/messages', async (req, res) => {
  try {
    const { chatId } = req.params;
    const limit = parseInt(req.query.limit) || 100;

    const messagesSnapshot = await db
      .collection('private_chats')
      .doc(chatId)
      .collection('messages')
      .orderBy('timestamp', 'desc')
      .limit(limit)
      .get();

    const messages = messagesSnapshot.docs.map(doc => ({
      id: doc.id,
      ...doc.data(),
    })).reverse();

    res.json({ messages });

  } catch (error) {
    console.error('Errore recupero messaggi privati:', error);
    res.status(500).json({ error: 'Errore recupero messaggi' });
  }
});

/**
 * POST /api/chat/group/message
 * Invia messaggio in chat di gruppo
 */
router.post('/group/message', async (req, res) => {
  try {
    const { senderId, senderName, text } = req.body;

    if (!senderId || !senderName || !text) {
      return res.status(400).json({ error: 'Dati mancanti' });
    }

    if (text.trim().length === 0 || text.length > 1000) {
      return res.status(400).json({ error: 'Messaggio non valido (max 1000 caratteri)' });
    }

    // Verifica che l'utente sia approvato
    const userDoc = await db.collection('users').doc(senderId).get();
    if (!userDoc.exists || !userDoc.data().isApproved) {
      return res.status(403).json({ error: 'Utente non autorizzato' });
    }

    const message = {
      senderId,
      senderName,
      text: text.trim(),
      timestamp: Date.now(),
    };

    const messageRef = await db.collection('group_messages').add(message);

    res.status(201).json({ 
      success: true,
      messageId: messageRef.id,
      message,
    });

  } catch (error) {
    console.error('Errore invio messaggio gruppo:', error);
    res.status(500).json({ error: 'Errore invio messaggio' });
  }
});

/**
 * POST /api/chat/private/:chatId/message
 * Invia messaggio in chat privata
 */
router.post('/private/:chatId/message', async (req, res) => {
  try {
    const { chatId } = req.params;
    const { senderId, senderName, text } = req.body;

    if (!senderId || !senderName || !text) {
      return res.status(400).json({ error: 'Dati mancanti' });
    }

    if (text.trim().length === 0 || text.length > 1000) {
      return res.status(400).json({ error: 'Messaggio non valido' });
    }

    // Verifica che l'utente sia approvato
    const userDoc = await db.collection('users').doc(senderId).get();
    if (!userDoc.exists || !userDoc.data().isApproved) {
      return res.status(403).json({ error: 'Utente non autorizzato' });
    }

    const message = {
      senderId,
      senderName,
      text: text.trim(),
      timestamp: Date.now(),
      chatId,
    };

    const messageRef = await db
      .collection('private_chats')
      .doc(chatId)
      .collection('messages')
      .add(message);

    res.status(201).json({ 
      success: true,
      messageId: messageRef.id,
      message,
    });

  } catch (error) {
    console.error('Errore invio messaggio privato:', error);
    res.status(500).json({ error: 'Errore invio messaggio' });
  }
});

export default router;





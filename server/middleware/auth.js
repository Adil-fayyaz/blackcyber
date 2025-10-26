import { db } from '../index.js';

/**
 * Middleware per verificare che l'utente sia autenticato
 */
export async function requireAuth(req, res, next) {
  try {
    const androidId = req.headers['x-android-id'];

    if (!androidId) {
      return res.status(401).json({ error: 'Android ID mancante' });
    }

    // Verifica che l'utente esista ed sia approvato
    const userSnapshot = await db.collection('users')
      .where('androidId', '==', androidId)
      .where('isApproved', '==', true)
      .limit(1)
      .get();

    if (userSnapshot.empty) {
      return res.status(403).json({ error: 'Utente non autorizzato' });
    }

    // Aggiungi dati utente alla request
    req.user = {
      id: userSnapshot.docs[0].id,
      ...userSnapshot.docs[0].data(),
    };

    next();

  } catch (error) {
    console.error('Errore auth middleware:', error);
    res.status(500).json({ error: 'Errore autenticazione' });
  }
}

/**
 * Middleware per verificare che l'utente sia admin
 */
export function requireAdmin(req, res, next) {
  const adminToken = req.headers['x-admin-token'];
  const validToken = process.env.SECRET_TOKEN;

  if (!adminToken || adminToken !== validToken) {
    return res.status(403).json({ error: 'Accesso admin negato' });
  }

  req.adminId = 'admin';
  next();
}





/**
 * Valida Android ID
 */
export function validateAndroidId(androidId) {
  if (!androidId || typeof androidId !== 'string') {
    return false;
  }

  // Android ID è tipicamente una stringa hex di 16 caratteri
  // ma può variare, quindi accettiamo stringhe da 8 a 64 caratteri alfanumerici
  const regex = /^[a-zA-Z0-9]{8,64}$/;
  return regex.test(androidId);
}

/**
 * Valida nome utente
 */
export function validateName(name) {
  if (!name || typeof name !== 'string') {
    return false;
  }

  const trimmed = name.trim();
  
  // Nome: min 2, max 50 caratteri, solo lettere, numeri, spazi
  if (trimmed.length < 2 || trimmed.length > 50) {
    return false;
  }

  const regex = /^[a-zA-Z0-9\s_\-àèéìòùÀÈÉÌÒÙ]+$/;
  return regex.test(trimmed);
}

/**
 * Valida messaggio
 */
export function validateMessage(text) {
  if (!text || typeof text !== 'string') {
    return false;
  }

  const trimmed = text.trim();
  return trimmed.length > 0 && trimmed.length <= 1000;
}





INSERT INTO eventos_entrada
  (idempotency_key, canal, externo_id, contacto_clave, payload)
VALUES ($1,$2,$3,$4,$5::jsonb)
ON CONFLICT (idempotency_key) DO NOTHING
RETURNING idempotency_key;

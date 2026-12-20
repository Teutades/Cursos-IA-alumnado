sudo -u postgres psql -d n8n <<'SQL'
CREATE TABLE IF NOT EXISTS eventos (
  idempotency_key TEXT PRIMARY KEY,
  canal TEXT NOT NULL,
  crm_id TEXT,
  recibido_en TIMESTAMPTZ NOT NULL DEFAULT now()
);
SQL

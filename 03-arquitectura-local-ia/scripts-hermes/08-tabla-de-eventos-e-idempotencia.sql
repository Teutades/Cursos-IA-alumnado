sudo -u postgres psql -d eventos <<'SQL'
CREATE TABLE IF NOT EXISTS eventos_entrada (
  idempotency_key text PRIMARY KEY,
  canal text NOT NULL,
  externo_id text NOT NULL,
  contacto_clave text,
  payload jsonb NOT NULL,
  estado text NOT NULL DEFAULT 'recibido',
  crm_id text,
  error text,
  recibido_en timestamptz NOT NULL DEFAULT now(),
  procesado_en timestamptz
);
CREATE INDEX IF NOT EXISTS idx_eventos_estado
  ON eventos_entrada(estado, recibido_en);
CREATE TABLE IF NOT EXISTS envios (
  idempotency_key text PRIMARY KEY,
  canal text NOT NULL, destino text NOT NULL,
  plantilla text, estado text NOT NULL DEFAULT 'pendiente',
  proveedor_id text, intentos int NOT NULL DEFAULT 0,
  creado_en timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT,INSERT,UPDATE ON eventos_entrada,envios TO eventos;
SQL

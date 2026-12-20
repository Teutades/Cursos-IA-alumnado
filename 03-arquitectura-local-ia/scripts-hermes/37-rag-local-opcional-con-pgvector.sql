sudo -u postgres psql -d eventos <<'SQL'
CREATE TABLE IF NOT EXISTS documentos (
  id bigserial PRIMARY KEY,
  fuente text NOT NULL, titulo text,
  fragmento text NOT NULL,
  embedding vector(768),
  actualizado_en timestamptz DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_documentos_vec
  ON documentos USING hnsw (embedding vector_cosine_ops);
SQL
ollama pull nomic-embed-text
